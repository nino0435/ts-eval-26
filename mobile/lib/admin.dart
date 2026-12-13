import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

/// Site yönetim panelinin hesap bölümü (site/app.js "tüm hesaplar"). Kasa/limit ve üye ekleme sitede kalır.
class AdminScreen extends StatefulWidget {
  const AdminScreen({super.key});

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

typedef _Account = ({String uid, String email, String name, String kind, bool member, bool admin, bool active});

const _kinds = [('all', 'Tümü'), ('manual', 'Elle açılan'), ('email', 'E-posta'), ('google', 'Google'), ('apple', 'Apple')];

HttpsCallable _fn(String name) => FirebaseFunctions.instanceFor(region: 'europe-west1').httpsCallable(name);

String _shown(String email) => email.replaceFirst('@ganyan.uye', '');

/// WhatsApp ülke koduyla yalnız rakam ister: 0532… ve 532… Türkiye numarası sayılır.
String _waPhone(String raw) {
  final d = raw.replaceAll(RegExp(r'\D'), '');
  if (d.length == 11 && d.startsWith('0')) return '9$d';
  return d.length == 10 && d.startsWith('5') ? '90$d' : d;
}

class _AdminScreenState extends State<AdminScreen> {
  List<_Account> _accounts = [];
  bool _busy = true;
  String _error = '';
  String _query = '';
  String _filter = 'all';

  @override
  void initState() {
    super.initState();
    _run(() async {});
  }

  /// İşlemi yapar, ardından listeyi baştan okur.
  Future<void> _run(Future<void> Function() action) async {
    setState(() {
      _busy = true;
      _error = '';
    });
    try {
      await action();
      final result = await _fn('listAccounts').call<Map<Object?, Object?>>();
      final docs = await FirebaseFirestore.instance.collection('members').get();
      final members = {for (final d in docs.docs) d.id: d.data()};
      _accounts = [
        for (final raw in (result.data['accounts'] as List).cast<Map<Object?, Object?>>()) _account(raw, members),
      ];
    } on FirebaseFunctionsException catch (e) {
      _error = e.message ?? 'İşlem yapılamadı.';
    } catch (_) {
      _error = 'İşlem yapılamadı. Bağlantınızı kontrol edin.';
    }
    if (mounted) setState(() => _busy = false);
  }

  _Account _account(Map<Object?, Object?> raw, Map<String, Map<String, dynamic>> members) {
    final uid = raw['uid'] as String;
    final email = raw['email'] as String;
    final member = members[uid];
    final providers = (raw['providers'] as List).cast<String>();
    final name = (member?['name'] ?? raw['name']) as String? ?? '';
    return (
      uid: uid,
      email: email,
      name: name.isNotEmpty ? name : _shown(email),
      kind: member != null
          ? 'manual'
          : providers.contains('google.com')
          ? 'google'
          : providers.contains('apple.com')
          ? 'apple'
          : 'email',
      member: member != null,
      admin: member?['role'] == 'admin',
      active: member != null ? member['active'] == true : raw['disabled'] != true,
    );
  }

  Future<void> _toggle(_Account a) => _run(() async {
    if (a.member) {
      await FirebaseFirestore.instance.doc('members/${a.uid}').update({'active': !a.active});
    } else {
      await _fn('setAccountDisabled').call({'uid': a.uid, 'disabled': a.active});
    }
  });

  Future<void> _delete(_Account a) async {
    final word = (a.email.isEmpty ? a.uid : a.email).split('@').first.toLowerCase();
    final typed = (await showDialog<List<String>>(
      context: context,
      builder: (_) => _TextDialog(
        title: 'Hesabı sil',
        text:
            '${a.name} (${_shown(a.email)}) hesabı, kuponları ve kasasıyla birlikte kalıcı olarak silinir. Geri alınamaz.',
        label: 'Onaylamak için “$word” yazın',
        action: 'Kalıcı olarak sil',
      ),
    ))?.first;
    if (typed == null || !mounted) return;
    if (typed.trim().toLowerCase() != word) {
      setState(() => _error = 'Yazdığınız ad eşleşmiyor; hesap silinmedi.');
      return;
    }
    await _run(() => _fn('adminDeleteAccount').call({'uid': a.uid, 'confirm': typed}));
  }

  Future<void> _password(_Account a) async {
    final contact = FirebaseFirestore.instance.doc('member_contacts/${a.uid}');
    var saved = '';
    try {
      saved = (await contact.get()).data()?['phone'] as String? ?? '';
    } catch (_) {}
    if (!mounted) return;
    final input = await showDialog<List<String>>(
      context: context,
      builder: (_) => _TextDialog(
        phone: saved,
        title: 'Yeni şifre ver',
        text: '${a.name} için yeni şifre. Kendisine siz iletin.',
        label: 'Yeni şifre (en az 8 karakter)',
        action: 'Kaydet',
      ),
    );
    if (input == null || !mounted) return;
    final password = input[0];
    final phone = _waPhone(input[1]);
    if (input[1].trim().isNotEmpty && !RegExp(r'^[0-9]{10,15}$').hasMatch(phone)) {
      setState(() => _error = 'Telefon numarası eksik ya da hatalı.');
      return;
    }
    var done = false;
    await _run(() async {
      if (phone != saved) await (phone.isEmpty ? contact.delete() : contact.set({'phone': phone}));
      await _fn('setMemberPassword').call({'uid': a.uid, 'password': password});
      done = true;
    });
    if (!done || !mounted) return;
    // Sistem bir şey göndermez; yönetici hazır metni kendisi iletir.
    final message =
        'KENTER giriş bilgileriniz\nAdres: ${_shown(a.email)}\nŞifre: $password\n'
        'Giriş: https://ganyan-kupon.web.app\nGirdikten sonra profilinizden şifrenizi değiştirin.';
    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Şifre kaydedildi'),
        content: SelectableText(message),
        actions: [
          TextButton(
            onPressed: () => Clipboard.setData(ClipboardData(text: message)),
            child: const Text('Kopyala'),
          ),
          FilledButton(
            onPressed: () => launchUrl(
              Uri.parse('https://wa.me/$phone?text=${Uri.encodeComponent(message)}'),
              mode: LaunchMode.externalApplication,
            ),
            child: const Text('WhatsApp ile gönder'),
          ),
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Kapat')),
        ],
      ),
    );
  }

  Widget _card(_Account a) {
    final self = a.uid == FirebaseAuth.instance.currentUser?.uid;
    final label = a.admin ? 'Yönetici' : _kinds.firstWhere((k) => k.$1 == a.kind).$2;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(a.name, style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(_shown(a.email)),
            Text('$label · ${a.active ? 'Aktif' : 'Pasif'}${self ? ' · Siz' : ''}'),
            if (!self)
              Wrap(
                spacing: 8,
                children: [
                  if (a.member) OutlinedButton(onPressed: _busy ? null : () => _password(a), child: const Text('Şifre ver')),
                  OutlinedButton(
                    onPressed: _busy ? null : () => _toggle(a),
                    child: Text(a.active ? 'Pasif yap' : 'Etkinleştir'),
                  ),
                  OutlinedButton(
                    onPressed: _busy ? null : () => _delete(a),
                    style: OutlinedButton.styleFrom(foregroundColor: Theme.of(context).colorScheme.error),
                    child: const Text('Sil'),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final q = _query.trim().toLowerCase();
    final rows = [
      for (final a in _accounts)
        if ((_filter == 'all' || a.kind == _filter) && (q.isEmpty || '${a.name} ${a.email}'.toLowerCase().contains(q))) a,
    ];
    return Scaffold(
      appBar: AppBar(title: Text('Hesaplar (${_accounts.length})')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              if (_busy) const LinearProgressIndicator(),
              TextField(
                autocorrect: false,
                decoration: const InputDecoration(labelText: 'Ad ya da e-posta ara', border: OutlineInputBorder()),
                onChanged: (v) => setState(() => _query = v),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: [
                  for (final (key, label) in _kinds)
                    ChoiceChip(
                      label: Text(label),
                      selected: _filter == key,
                      onSelected: (_) => setState(() => _filter = key),
                    ),
                ],
              ),
              if (_error.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Text(_error, style: TextStyle(color: Theme.of(context).colorScheme.error)),
                ),
              for (final a in rows) _card(a),
              if (!_busy && rows.isEmpty)
                const Padding(padding: EdgeInsets.all(16), child: Text('Eşleşen hesap yok.')),
            ],
          ),
        ),
      ),
    );
  }
}

/// Onay penceresi; [yazılan metin, telefon] döndürür. Telefon alanı yalnız [phone] verilirse görünür.
class _TextDialog extends StatefulWidget {
  const _TextDialog({required this.title, required this.text, required this.label, required this.action, this.phone});

  final String title, text, label, action;
  final String? phone;

  @override
  State<_TextDialog> createState() => _TextDialogState();
}

class _TextDialogState extends State<_TextDialog> {
  final _input = TextEditingController();
  late final _phone = TextEditingController(text: widget.phone);

  @override
  void dispose() {
    _phone.dispose();
    _input.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.title),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(widget.text),
          const SizedBox(height: 12),
          if (widget.phone != null) ...[
            TextField(
              controller: _phone,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(labelText: 'Telefon (isteğe bağlı)', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 12),
          ],
          TextField(
            controller: _input,
            autocorrect: false,
            decoration: InputDecoration(labelText: widget.label, border: const OutlineInputBorder()),
          ),
        ],
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Vazgeç')),
        FilledButton(onPressed: () => Navigator.pop(context, [_input.text, _phone.text]), child: Text(widget.action)),
      ],
    );
  }
}
