import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

/// Site (site/app.js) ile aynı değerler.
const termsVersion = '2026-12-13';
const _userDomain = '@ganyan.uye';
const _site = 'https://ganyan-kupon.web.app';

String toAuthEmail(String raw) {
  final s = raw.trim().toLowerCase();
  if (s.isEmpty) return '';
  return s.contains('@') ? s : '$s$_userDomain';
}

class AccountPage extends StatefulWidget {
  const AccountPage({super.key});

  @override
  State<AccountPage> createState() => _AccountPageState();
}

class _AccountPageState extends State<AccountPage> {
  final _email = TextEditingController();
  final _pass = TextEditingController();
  bool _register = false;
  bool _terms = false;
  bool _push = false;
  bool _mail = false;
  bool _busy = true;
  bool _isMember = false; // yöneticinin açtığı üyelik: onay sorulmaz, silinmez
  Map<String, dynamic>? _profile;
  bool _loaded = false; // okunamadan onay sorulmaz
  String _error = '';

  User? get _user => FirebaseAuth.instance.currentUser;
  DocumentReference<Map<String, dynamic>> get _profileRef =>
      FirebaseFirestore.instance.doc('user_profiles/${_user!.uid}');
  bool get _needsConsent => _loaded && !_isMember && _profile?['terms_version'] == null;

  @override
  void initState() {
    super.initState();
    _run(_load);
  }

  @override
  void dispose() {
    _email.dispose();
    _pass.dispose();
    super.dispose();
  }

  Future<void> _run(Future<void> Function() action) async {
    setState(() {
      _busy = true;
      _error = '';
    });
    try {
      await action();
    } on FirebaseAuthException catch (e) {
      _error = switch (e.code) {
        'email-already-in-use' => 'Bu e-posta ile zaten üyelik var. Giriş yapın.',
        'invalid-credential' || 'wrong-password' || 'user-not-found' => 'E-posta veya şifre hatalı.',
        'invalid-email' => 'Geçerli bir e-posta adresi girin.',
        'weak-password' => 'Şifre en az 8 karakter olmalı.',
        'user-disabled' => 'Bu hesap devre dışı bırakılmış.',
        'too-many-requests' => 'Çok fazla deneme yapıldı. Biraz bekleyin.',
        _ => 'İşlem yapılamadı. Bağlantınızı kontrol edin.',
      };
    } on FirebaseFunctionsException catch (e) {
      _error = e.message ?? 'Hesap silinemedi. Tekrar deneyin.';
    } catch (_) {
      _error = 'İşlem yapılamadı. Bağlantınızı kontrol edin.';
    }
    if (mounted) setState(() => _busy = false);
  }

  Future<void> _load() async {
    if (_user == null) return;
    final member = await FirebaseFirestore.instance.doc('members/${_user!.uid}').get();
    _isMember = member.exists;
    _profile = _isMember ? null : (await _profileRef.get()).data();
    _loaded = true;
  }

  /// Kural gereği her yazımda temel alanlar bulunur; created_at yalnız ilk yazımda gönderilir.
  Future<void> _saveProfile(Map<String, dynamic> extra) async {
    final user = _user!;
    final exists = (await _profileRef.get()).exists;
    final name = user.displayName ?? user.email?.split('@').first ?? 'Üye';
    await _profileRef.set({
      'uid': user.uid,
      'display_name': name.length > 80 ? name.substring(0, 80) : name,
      'email': user.email ?? '',
      'updated_at': FieldValue.serverTimestamp(),
      if (!exists) 'created_at': FieldValue.serverTimestamp(),
      ...extra,
    }, SetOptions(merge: true));
    _profile = (await _profileRef.get()).data();
  }

  Map<String, dynamic> get _consent => {
    'terms_version': termsVersion,
    'terms_accepted_at': FieldValue.serverTimestamp(),
    'pref_push': _push,
    'pref_email': _mail,
  };

  Future<void> _submit() async {
    final email = toAuthEmail(_email.text);
    if (email.isEmpty || _pass.text.isEmpty) {
      setState(() => _error = 'E-posta ve şifre girin.');
      return;
    }
    if (_register && _pass.text.length < 8) {
      setState(() => _error = 'Şifre en az 8 karakter olmalı.');
      return;
    }
    if (_register && !_terms) {
      setState(() => _error = 'Üye olmak için koşulları kabul etmelisiniz.');
      return;
    }
    await _run(() async {
      final auth = FirebaseAuth.instance;
      if (_register) {
        await auth.createUserWithEmailAndPassword(email: email, password: _pass.text);
        await _saveProfile(_consent);
      } else {
        await auth.signInWithEmailAndPassword(email: email, password: _pass.text);
        await _load();
      }
      _pass.clear();
    });
  }

  Future<void> _signOut() => _run(() async {
    await FirebaseAuth.instance.signOut();
    _isMember = false;
    _loaded = false;
    _profile = null;
    _register = _terms = _push = _mail = false;
  });

  Future<void> _delete() async {
    final pass = await showDialog<String>(context: context, builder: (_) => const _DeleteDialog());
    if (pass == null || pass.isEmpty) return;
    await _run(() async {
      final user = _user!;
      // İşlev son 10 dakikada giriş ister; şifreyle tazeleyip yeni jeton alıyoruz.
      await user.reauthenticateWithCredential(EmailAuthProvider.credential(email: user.email!, password: pass));
      await user.getIdToken(true);
      await FirebaseFunctions.instanceFor(region: 'europe-west1').httpsCallable('deleteMyAccount').call();
      await FirebaseAuth.instance.signOut();
      _profile = null;
      _register = _terms = _push = _mail = false;
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Hesabınız silindi.')));
      }
    });
  }

  Widget _check(bool value, String label, ValueChanged<bool> onChanged) => CheckboxListTile(
    value: value,
    onChanged: _busy ? null : (v) => onChanged(v ?? false),
    title: Text(label, style: const TextStyle(fontSize: 14)),
    controlAffinity: ListTileControlAffinity.leading,
    contentPadding: EdgeInsets.zero,
  );

  Widget _links() => Wrap(
    children: [
      for (final (page, label) in [('gizlilik.html', 'Gizlilik Metni'), ('kosullar.html', 'Kullanım Koşulları')])
        TextButton(
          onPressed: () => launchUrl(Uri.parse('$_site/$page'), mode: LaunchMode.externalApplication),
          child: Text(label),
        ),
    ],
  );

  List<Widget> _consentBoxes() => [
    _check(
      _terms,
      '18 yaşından büyüğüm; Kullanım Koşulları ve Gizlilik Metni’ni okudum, kabul ediyorum.',
      (v) => setState(() => _terms = v),
    ),
    _check(_push, 'Bildirim almak istiyorum (isteğe bağlı)', (v) => setState(() => _push = v)),
    _check(_mail, 'E-posta ile haber almak istiyorum (isteğe bağlı)', (v) => setState(() => _mail = v)),
    _links(),
  ];

  List<Widget> _signedOut() => [
    TextField(
      controller: _email,
      keyboardType: TextInputType.emailAddress,
      autocorrect: false,
      maxLength: 120,
      decoration: const InputDecoration(labelText: 'E-posta', border: OutlineInputBorder(), counterText: ''),
    ),
    const SizedBox(height: 12),
    TextField(
      controller: _pass,
      obscureText: true,
      decoration: InputDecoration(
        labelText: _register ? 'Şifre (en az 8 karakter)' : 'Şifre',
        border: const OutlineInputBorder(),
      ),
    ),
    const SizedBox(height: 8),
    if (_register) ..._consentBoxes(),
    const SizedBox(height: 8),
    FilledButton(onPressed: _busy ? null : _submit, child: Text(_register ? 'Üye Ol' : 'Giriş Yap')),
    TextButton(
      onPressed: _busy
          ? null
          : () => setState(() {
              _register = !_register;
              _error = '';
            }),
      child: Text(_register ? 'Zaten üyeyim, giriş yap' : 'Ücretsiz üye ol'),
    ),
    if (!_register) _links(),
  ];

  List<Widget> _consentStep() => [
    const Text('Devam etmeden önce', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
    ..._consentBoxes(),
    FilledButton(
      onPressed: _busy
          ? null
          : () {
              if (!_terms) {
                setState(() => _error = 'Devam etmek için koşulları kabul etmelisiniz.');
              } else {
                _run(() => _saveProfile(_consent));
              }
            },
      child: const Text('Kabul et ve devam'),
    ),
    TextButton(onPressed: _busy ? null : _signOut, child: const Text('Vazgeç')),
  ];

  List<Widget> _signedIn() => [
    ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const CircleAvatar(child: Icon(Icons.person_outline)),
      title: Text(_user?.email ?? ''),
    ),
    if (!_isMember) ...[
      for (final (key, label) in [
        ('pref_push', 'Bildirim almak istiyorum'),
        ('pref_email', 'E-posta ile haber almak istiyorum'),
      ])
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(label, style: const TextStyle(fontSize: 14)),
          value: _profile?[key] == true,
          onChanged: _busy ? null : (v) => _run(() => _saveProfile({key: v})),
        ),
    ],
    _links(),
    const SizedBox(height: 8),
    FilledButton.tonal(onPressed: _busy ? null : _signOut, child: const Text('Çıkış Yap')),
    if (!_isMember)
      TextButton(
        onPressed: _busy ? null : _delete,
        style: TextButton.styleFrom(foregroundColor: Theme.of(context).colorScheme.error),
        child: const Text('Hesabımı sil'),
      ),
  ];

  /// Onay ekranından geri dönmek onaysız oturum bırakmasın.
  Future<void> _leaveWithoutConsent() async {
    await _signOut();
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: _busy || _user == null || !_needsConsent,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _leaveWithoutConsent();
      },
      child: _page(context),
    );
  }

  Widget _page(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hesap')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          if (_busy) const LinearProgressIndicator(),
          if (_user == null) ..._signedOut() else if (!_busy && _needsConsent) ..._consentStep() else ..._signedIn(),
          if (_error.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Text(_error, style: TextStyle(color: Theme.of(context).colorScheme.error)),
            ),
        ],
      ),
    );
  }
}

class _DeleteDialog extends StatefulWidget {
  const _DeleteDialog();

  @override
  State<_DeleteDialog> createState() => _DeleteDialogState();
}

class _DeleteDialogState extends State<_DeleteDialog> {
  final _pass = TextEditingController();

  @override
  void dispose() {
    _pass.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Hesabınız silinsin mi?'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Hesabınız, kuponlarınız ve sanal kasanız kalıcı olarak silinir. '
            'Mağaza aboneliği ayrıca iptal edilmelidir.',
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _pass,
            obscureText: true,
            decoration: const InputDecoration(labelText: 'Şifreniz', border: OutlineInputBorder()),
          ),
        ],
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Vazgeç')),
        TextButton(onPressed: () => Navigator.pop(context, _pass.text), child: const Text('Kalıcı olarak sil')),
      ],
    );
  }
}
