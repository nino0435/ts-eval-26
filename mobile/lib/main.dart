import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'account.dart';
import 'services/ad_unlock_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp();
    // Yalnız yerel deneme: --dart-define=EMU=true
    if (const bool.fromEnvironment('EMU')) {
      await FirebaseAuth.instance.useAuthEmulator('localhost', 9099);
      FirebaseFirestore.instance.useFirestoreEmulator('localhost', 8080);
      FirebaseFunctions.instanceFor(region: 'europe-west1').useFunctionsEmulator('localhost', 5001);
    }
  } catch (_) {
    // Native google-services.json / GoogleService-Info.plist eklendiğinde otomatik bağlanır.
  }
  runApp(const KenterApp());
}

class KenterApp extends StatelessWidget {
  const KenterApp({super.key});

  @override
  Widget build(BuildContext context) {
    const bg = Color(0xFFF2F1EC);
    const accent = Color(0xFF0F7A47);
    const ink = Color(0xFF161D18);

    return MaterialApp(
      title: 'KENTER',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: bg,
        colorScheme: ColorScheme.fromSeed(
          seedColor: accent,
          primary: accent,
          surface: Colors.white,
          onSurface: ink,
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: const BorderSide(color: Color(0xFFDEDBD2)),
          ),
        ),
      ),
      home: const KenterShell(),
    );
  }
}

class KenterShell extends StatefulWidget {
  const KenterShell({super.key});

  @override
  State<KenterShell> createState() => _KenterShellState();
}

class _KenterShellState extends State<KenterShell> {
  int _tab = 0;
  bool _loading = true;
  bool _isPro = false;
  Map<String, dynamic>? _feed;
  final _ads = AdMobUnlockService();
  Set<String> _unlockedIds = {};

  @override
  void initState() {
    super.initState();
    _ads.initialize();
    _loadFeed();
  }

  Future<void> _loadFeed() async {
    setState(() => _loading = true);
    try {
      _isPro = false;
      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        final mSnap = await FirebaseFirestore.instance.doc('members/${user.uid}').get();
        final eSnap = await FirebaseFirestore.instance.doc('entitlements/${user.uid}').get();
        _isPro = (mSnap.exists && mSnap.data()?['active'] == true) || (eSnap.data()?['pro'] == true);
      }
      final docId = _isPro ? 'latest' : 'free_latest';
      final snap = await FirebaseFirestore.instance.doc('feeds/$docId').get();
      final raw = snap.data()?['payload_json'] as String?;
      if (raw != null) {
        _feed = jsonDecode(raw) as Map<String, dynamic>;
      }
      await _loadUnlocks();
    } catch (_) {
      // Çevrimdışı veya yapılandırma bekleniyor
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _loadUnlocks() async {
    final user = FirebaseAuth.instance.currentUser;
    final date = _feed?['date'] as String?;
    if (user == null || date == null) {
      _unlockedIds = {};
      return;
    }
    final snap = await FirebaseFirestore.instance
        .collection('users/${user.uid}/unlocks')
        .where('date', isEqualTo: date)
        .get();
    _unlockedIds = {for (final d in snap.docs) d.id};
  }

  void _snack(String text) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  void _onRaceTap(Map<String, dynamic> race, bool unlocked) {
    if (unlocked) {
      _showAnalysis(race);
    } else {
      _unlockRace(race);
    }
  }

  /// Ödüllü reklam izletir; kilidi sunucu (AdMob SSV) yazar, burada yalnız sonucu bekleriz.
  Future<void> _unlockRace(Map<String, dynamic> race) async {
    final user = FirebaseAuth.instance.currentUser;
    final raceId = race['id'] as String?;
    final date = _feed?['date'] as String?;
    if (user == null || raceId == null || date == null) {
      _snack('Kilit açmak için giriş yapmanız gerekiyor.');
      return;
    }
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('${race['city'] ?? ''} ${race['no'] ?? ''}. Koşu'),
        content: const Text('Kısa bir reklam izleyerek bu koşunun KENTER analizini açabilirsiniz. Günlük 3 koşu hakkınız var.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Vazgeç')),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Reklam izle')),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    final earned = await _ads.showRewardedUnlock(uid: user.uid, raceId: raceId, date: date);
    if (!earned) {
      _snack('Reklam tamamlanmadı; kilit açılmadı.');
      return;
    }
    for (var i = 0; i < 10 && mounted; i++) {
      final doc = await FirebaseFirestore.instance.doc('users/${user.uid}/unlocks/$raceId').get();
      if (doc.exists) {
        setState(() => _unlockedIds = {..._unlockedIds, raceId});
        await _showAnalysis(race);
        return;
      }
      await Future<void>.delayed(const Duration(seconds: 2));
    }
    _snack('Kilit henüz açılmadı. Günlük hakkınız dolmuş olabilir; birkaç dakika sonra Bülteni yenileyin.');
  }

  Future<void> _showAnalysis(Map<String, dynamic> race) async {
    var runners = ((race['runners'] as List?) ?? const []).cast<Map<String, dynamic>>();
    final raceId = race['id'] as String?;
    if (raceId != null) {
      try {
        final snap = await FirebaseFirestore.instance.doc('race_analysis/$raceId').get();
        final raw = snap.data()?['payload_json'] as String?;
        if (raw != null) {
          final payload = jsonDecode(raw) as Map<String, dynamic>;
          runners = ((payload['runners'] as List?) ?? const []).cast<Map<String, dynamic>>();
        }
      } catch (_) {
        // Analiz belgesi okunamadıysa koşunun kendi verisi gösterilir.
      }
    }
    if (!mounted) return;
    final visible = runners.where((h) => h['out'] != true).toList();
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.7,
        builder: (ctx, controller) => ListView(
          controller: controller,
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              '${race['post'] ?? ''} · ${race['city'] ?? ''} ${race['no'] ?? ''}. Koşu',
              style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
            ),
            const SizedBox(height: 8),
            if (visible.isEmpty) const Text('Bu koşu için analiz verisi yok.'),
            for (final h in visible)
              ListTile(
                dense: true,
                title: Text('${h['n'] ?? ''} ${h['name'] ?? ''}'.trim()),
                subtitle: Text(_runnerLine(h)),
              ),
          ],
        ),
      ),
    );
  }

  String _runnerLine(Map<String, dynamic> h) {
    final parts = <String>[];
    final p = h['p'] as num?;
    final agf = h['agf'] as num?;
    final g = h['g'] as num?;
    if (p != null) parts.add('Model %${(p * 100).round()}');
    if (agf != null) parts.add('AGF %${agf.round()}');
    if (g != null) parts.add('Ganyan ${g.toStringAsFixed(2).replaceAll('.', ',')}');
    return parts.join(' · ');
  }

  Future<void> _openAccount() async {
    await Navigator.push(context, MaterialPageRoute<void>(builder: (_) => const AccountPage()));
    await _loadFeed();
  }

  @override
  Widget build(BuildContext context) {
    final races = (_feed?['races'] as List?)?.cast<Map<String, dynamic>>() ?? const [];
    return Scaffold(
      appBar: AppBar(
        title: const Text('KENTER', style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 1.2)),
        backgroundColor: const Color(0xFFF2F1EC),
        actions: [
          IconButton(
            icon: const Icon(Icons.account_circle_outlined),
            tooltip: 'Hesap',
            onPressed: _openAccount,
          ),
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Chip(
              label: Text(_isPro ? 'KENTER Pro' : 'Ücretsiz'),
              backgroundColor: _isPro ? const Color(0x1F0F7A47) : const Color(0xFFECEAE2),
            ),
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _tab == 0
              ? _BulletinTab(
                  races: races,
                  isPro: _isPro,
                  unlockedIds: _unlockedIds,
                  onRefresh: _loadFeed,
                  onRaceTap: _onRaceTap,
                )
              : Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(
                      _isPro
                          ? 'KENTER Pro aktif — tüm modüller açık.'
                          : 'Bu özellik KENTER Pro abonelerine açıktır. Bülten sekmesinden günlük 3 koşuyu ödüllü reklamla açabilirsiniz.',
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.flag_outlined), label: 'Bülten'),
          NavigationDestination(icon: Icon(Icons.confirmation_num_outlined), label: 'Hazır Kupon'),
          NavigationDestination(icon: Icon(Icons.add_box_outlined), label: 'Kupon Yap'),
          NavigationDestination(icon: Icon(Icons.bar_chart_outlined), label: 'Karnem'),
        ],
      ),
    );
  }
}

class _BulletinTab extends StatelessWidget {
  final List<Map<String, dynamic>> races;
  final bool isPro;
  final Set<String> unlockedIds;
  final Future<void> Function() onRefresh;
  final void Function(Map<String, dynamic> race, bool unlocked) onRaceTap;

  const _BulletinTab({
    required this.races,
    required this.isPro,
    required this.unlockedIds,
    required this.onRefresh,
    required this.onRaceTap,
  });

  @override
  Widget build(BuildContext context) {
    if (races.isEmpty) {
      return Center(
        child: TextButton(onPressed: onRefresh, child: const Text('Bülteni Yenile')),
      );
    }
    return RefreshIndicator(
      onRefresh: onRefresh,
      child: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: races.length,
        itemBuilder: (context, idx) {
          final r = races[idx];
          final id = r['id'] as String?;
          final unlocked = isPro || r['is_sample'] == true || (id != null && unlockedIds.contains(id));
          return Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              onTap: () => onRaceTap(r, unlocked),
              title: Text('${r['post'] ?? '--:--'} · ${r['city']} ${r['no']}. Koşu', style: const TextStyle(fontWeight: FontWeight.w700)),
              subtitle: Text(unlocked ? 'KENTER Analizi açık' : 'KENTER Analizi kilitli · Reklam ile açılabilir'),
              trailing: Icon(unlocked ? Icons.lock_open : Icons.lock_outline),
            ),
          );
        },
      ),
    );
  }
}
