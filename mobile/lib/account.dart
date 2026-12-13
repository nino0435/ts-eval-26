import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:url_launcher/url_launcher.dart';

import 'admin.dart';
import 'l10n/app_text.dart';
import 'services/theme_settings.dart';
import 'theme/app_theme.dart';

/// Site (site/app.js) ile aynı değerler.
const termsVersion = '2026-12-13';
const _userDomain = '@ganyan.uye';
/// Elle açılan hesapların gerçek olmayan alan adları; bu adreslere posta ulaşmaz.
final _noMail = RegExp(r'\.(uye|berhan|aile)$');
const _site = 'https://ganyan-kupon.web.app';
/// google-services.json içindeki web istemcisi (client_type 3); Android idToken için ister.
const _serverClientId = '944390036543-cssd8mp5b4rufcon73jbklm0307u5ins.apps.googleusercontent.com';

/// initialize yalnız bir kez çağrılabilir.
Future<void>? _googleReady;

Future<AuthCredential> _googleCredential() async {
  await (_googleReady ??= GoogleSignIn.instance.initialize(
    serverClientId: defaultTargetPlatform == TargetPlatform.android ? _serverClientId : null,
  ));
  final account = await GoogleSignIn.instance.authenticate();
  return GoogleAuthProvider.credential(idToken: account.authentication.idToken);
}

AppleAuthProvider _apple() => AppleAuthProvider()
  ..addScope('email')
  ..addScope('name');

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
  bool _isAdmin = false;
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
        'email-already-in-use' => AppText.emailInUse,
        'invalid-credential' || 'wrong-password' || 'user-not-found' => AppText.wrongCredential,
        'invalid-email' => AppText.invalidEmail,
        'weak-password' => AppText.passwordMin8,
        'user-disabled' => AppText.accountDisabled,
        'account-exists-with-different-credential' => AppText.otherProviderEmail,
        'user-mismatch' => AppText.userMismatch,
        'canceled' || 'web-context-canceled' => '',
        // Apple hesabı açık olmayan telefonda 'unknown' + AuthorizationError 1000 gelir.
        'unknown' when e.message?.contains('AuthorizationError') ?? false =>
          AppText.appleFailed,
        'too-many-requests' => AppText.tooManyAttempts,
        _ => AppText.networkError,
      };
    } on GoogleSignInException catch (e) {
      _error = e.code == GoogleSignInExceptionCode.canceled ? '' : AppText.googleFailed;
    } on FirebaseFunctionsException catch (e) {
      _error = e.message ?? AppText.deleteFailed;
    } catch (_) {
      _error = AppText.networkError;
    }
    if (mounted) setState(() => _busy = false);
  }

  Future<void> _load() async {
    if (_user == null) return;
    final member = await FirebaseFirestore.instance.doc('members/${_user!.uid}').get();
    _isMember = member.exists;
    _isAdmin = member.data()?['role'] == 'admin' && member.data()?['active'] == true;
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
      setState(() => _error = AppText.emailPasswordRequired);
      return;
    }
    if (_register && _pass.text.length < 8) {
      setState(() => _error = AppText.passwordMin8);
      return;
    }
    if (_register && !_terms) {
      setState(() => _error = AppText.mustAcceptTerms);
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

  Future<void> _resetPassword() async {
    final raw = _email.text.trim();
    final email = toAuthEmail(raw);
    if (raw.isEmpty) {
      setState(() => _error = AppText.enterEmailFirst);
      return;
    }
    if (_noMail.hasMatch(email)) {
      setState(() => _error = AppText.noEmailAccount);
      return;
    }
    final messenger = ScaffoldMessenger.of(context);
    await _run(() async {
      final auth = FirebaseAuth.instance;
      await auth.setLanguageCode('tr');
      try {
        await auth.sendPasswordResetEmail(email: email);
      } on FirebaseAuthException catch (e) {
        if (e.code != 'user-not-found') rethrow;
      }
      messenger.showSnackBar(
        const SnackBar(
          content: Text(
            AppText.resetEmailSent,
          ),
        ),
      );
    });
  }

  /// Yeni hesapsa onay adımı _load sonrası kendiliğinden açılır.
  Future<void> _social({required bool apple}) => _run(() async {
    final auth = FirebaseAuth.instance;
    if (apple) {
      await auth.signInWithProvider(_apple());
    } else {
      await auth.signInWithCredential(await _googleCredential());
    }
    _register = _terms = _push = _mail = false;
    _pass.clear();
    await _load();
  });

  bool _signedInWith(String providerId) => _user?.providerData.any((p) => p.providerId == providerId) ?? false;

  Future<void> _signOut() => _run(() async {
    await FirebaseAuth.instance.signOut();
    _isMember = _isAdmin = false;
    _loaded = false;
    _profile = null;
    _register = _terms = _push = _mail = false;
  });

  Future<void> _changePassword() async {
    final input = await showDialog<(String, String)>(context: context, builder: (_) => const _PasswordDialog());
    if (input == null || !mounted) return;
    final (current, next) = input;
    if (current.isEmpty || next.length < 8) {
      setState(() => _error = AppText.changePasswordHint);
      return;
    }
    final messenger = ScaffoldMessenger.of(context);
    await _run(() async {
      final user = _user!;
      await user.reauthenticateWithCredential(EmailAuthProvider.credential(email: user.email!, password: current));
      await user.updatePassword(next);
      messenger.showSnackBar(const SnackBar(content: Text(AppText.passwordChanged)));
    });
  }

  Future<void> _delete() async {
    final usePassword = _signedInWith('password');
    final pass = await showDialog<String>(context: context, builder: (_) => _DeleteDialog(usePassword: usePassword));
    if (pass == null || (usePassword && pass.isEmpty)) return;
    await _run(() async {
      final user = _user!;
      // İşlev son 10 dakikada giriş ister; kimliği tazeleyip yeni jeton alıyoruz.
      if (usePassword) {
        await user.reauthenticateWithCredential(EmailAuthProvider.credential(email: user.email!, password: pass));
      } else if (_signedInWith('apple.com')) {
        final result = await user.reauthenticateWithProvider(_apple());
        final code = result.additionalUserInfo?.authorizationCode;
        try {
          // Apple anahtarı Firebase'de tanımlı değilse başarısız olur; silmeyi engellemesin.
          if (code != null) await FirebaseAuth.instance.revokeTokenWithAuthorizationCode(code);
        } catch (e) {
          debugPrint('Apple jetonu iptal edilemedi: $e');
        }
      } else {
        await user.reauthenticateWithCredential(await _googleCredential());
      }
      await user.getIdToken(true);
      await FirebaseFunctions.instanceFor(region: 'europe-west1').httpsCallable('deleteMyAccount').call();
      await FirebaseAuth.instance.signOut();
      _profile = null;
      _register = _terms = _push = _mail = false;
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text(AppText.deleted)));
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
      for (final (page, label) in [('gizlilik.html', AppText.privacyTitle), ('kosullar.html', AppText.termsTitle)])
        TextButton(
          onPressed: () => launchUrl(Uri.parse('$_site/$page'), mode: LaunchMode.externalApplication),
          child: Text(label),
        ),
    ],
  );

  List<Widget> _consentBoxes() => [
    _check(
      _terms,
      AppText.ageConsent,
      (v) => setState(() => _terms = v),
    ),
    _check(_push, AppText.pushOptInOptional, (v) => setState(() => _push = v)),
    _check(_mail, AppText.mailOptInOptional, (v) => setState(() => _mail = v)),
    _links(),
  ];

  List<Widget> _signedOut() => [
    OutlinedButton.icon(
      onPressed: _busy ? null : () => _social(apple: false),
      style: OutlinedButton.styleFrom(
        minimumSize: const Size.fromHeight(48),
        backgroundColor: AppColors.googleButtonBg,
        foregroundColor: AppColors.googleButtonInk,
        side: BorderSide(color: AppColors.googleButtonLine),
        textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
      ),
      icon: Image.asset('assets/google-g-light.png', width: 20, height: 20),
      label: const Text(AppText.continueGoogle),
    ),
    const SizedBox(height: 10),
    SignInWithAppleButton(
      onPressed: _busy ? null : () => _social(apple: true),
      text: AppText.continueApple,
      height: 48,
      borderRadius: const BorderRadius.all(Radius.circular(24)),
    ),
    const Padding(
      padding: EdgeInsets.symmetric(vertical: 12),
      child: Text(AppText.orEmailWith, textAlign: TextAlign.center),
    ),
    TextField(
      controller: _email,
      keyboardType: TextInputType.emailAddress,
      autocorrect: false,
      maxLength: 120,
      decoration: const InputDecoration(labelText: AppText.emailLabel, border: OutlineInputBorder(), counterText: ''),
    ),
    const SizedBox(height: 12),
    TextField(
      controller: _pass,
      obscureText: true,
      decoration: InputDecoration(
        labelText: _register ? AppText.passwordHint : AppText.password,
        border: const OutlineInputBorder(),
      ),
    ),
    const SizedBox(height: 8),
    if (_register) ..._consentBoxes(),
    const SizedBox(height: 8),
    FilledButton(onPressed: _busy ? null : _submit, child: Text(_register ? AppText.signUp : AppText.signIn)),
    if (!_register) TextButton(onPressed: _busy ? null : _resetPassword, child: const Text(AppText.forgotPassword)),
    TextButton(
      onPressed: _busy
          ? null
          : () => setState(() {
              _register = !_register;
              _error = '';
            }),
      child: Text(_register ? AppText.alreadyMember : AppText.signUpFree),
    ),
    if (!_register) _links(),
  ];

  List<Widget> _consentStep() => [
    const Text(AppText.beforeContinue, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
    ..._consentBoxes(),
    FilledButton(
      onPressed: _busy
          ? null
          : () {
              if (!_terms) {
                setState(() => _error = AppText.mustAcceptToContinue);
              } else {
                _run(() => _saveProfile(_consent));
              }
            },
      child: const Text(AppText.acceptAndContinue),
    ),
    TextButton(onPressed: _busy ? null : _signOut, child: const Text(AppText.cancel)),
  ];

  List<Widget> _signedIn() => [
    ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const CircleAvatar(child: Icon(Icons.person_outline)),
      title: Text(_user?.email ?? ''),
    ),
    if (!_isMember) ...[
      for (final (key, label) in [
        ('pref_push', AppText.pushOptIn),
        ('pref_email', AppText.mailOptIn),
      ])
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(label, style: const TextStyle(fontSize: 14)),
          value: _profile?[key] == true,
          onChanged: _busy ? null : (v) => _run(() => _saveProfile({key: v})),
        ),
    ],
    if (_isAdmin)
      FilledButton(
        onPressed: _busy
            ? null
            : () => Navigator.push(context, MaterialPageRoute<void>(builder: (_) => const AdminScreen())),
        child: const Text(AppText.adminPanel),
      ),
    if (_signedInWith('password'))
      TextButton(onPressed: _busy ? null : _changePassword, child: const Text(AppText.changePassword)),
    _links(),
    const SizedBox(height: 8),
    FilledButton.tonal(onPressed: _busy ? null : _signOut, child: const Text(AppText.signOut)),
    if (!_isMember)
      TextButton(
        onPressed: _busy ? null : _delete,
        style: TextButton.styleFrom(foregroundColor: Theme.of(context).colorScheme.error),
        child: const Text(AppText.deleteAccount),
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
      appBar: AppBar(title: const Text(AppText.account)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const _AppearanceSection(),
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

/// Tema seçimi. Giriş durumundan bağımsız; cihazda saklanır.
class _AppearanceSection extends StatelessWidget {
  const _AppearanceSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(AppText.appearance, style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: 8),
        ValueListenableBuilder<ThemeMode>(
          valueListenable: ThemeSettings.mode,
          builder: (context, mode, _) => SegmentedButton<ThemeMode>(
            segments: [
              ButtonSegment(value: ThemeMode.system, label: Text(AppText.themeSystem)),
              ButtonSegment(value: ThemeMode.light, label: Text(AppText.themeLight)),
              ButtonSegment(value: ThemeMode.dark, label: Text(AppText.themeDark)),
            ],
            selected: {mode},
            onSelectionChanged: (selection) => ThemeSettings.set(selection.first),
          ),
        ),
        const SizedBox(height: 24),
      ],
    );
  }
}

class _PasswordDialog extends StatefulWidget {
  const _PasswordDialog();

  @override
  State<_PasswordDialog> createState() => _PasswordDialogState();
}

class _PasswordDialogState extends State<_PasswordDialog> {
  final _current = TextEditingController();
  final _next = TextEditingController();

  @override
  void dispose() {
    _current.dispose();
    _next.dispose();
    super.dispose();
  }

  Widget _field(TextEditingController c, String label) => TextField(
    controller: c,
    obscureText: true,
    decoration: InputDecoration(labelText: label, border: const OutlineInputBorder()),
  );

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text(AppText.changePasswordTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _field(_current, AppText.currentPassword),
          const SizedBox(height: 12),
          _field(_next, AppText.newPasswordHint),
        ],
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text(AppText.cancel)),
        FilledButton(
          onPressed: () => Navigator.pop(context, (_current.text, _next.text)),
          child: const Text(AppText.save),
        ),
      ],
    );
  }
}

class _DeleteDialog extends StatefulWidget {
  const _DeleteDialog({required this.usePassword});

  final bool usePassword;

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
      title: const Text(AppText.deleteConfirmTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            AppText.deleteWarning + AppText.storeSubscriptionNote,
          ),
          const SizedBox(height: 12),
          if (widget.usePassword)
            TextField(
              controller: _pass,
              obscureText: true,
              decoration: const InputDecoration(labelText: AppText.yourPassword, border: OutlineInputBorder()),
            )
          else
            const Text(AppText.reconfirmHint),
        ],
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text(AppText.cancel)),
        TextButton(onPressed: () => Navigator.pop(context, _pass.text), child: const Text(AppText.deletePermanently)),
      ],
    );
  }
}
