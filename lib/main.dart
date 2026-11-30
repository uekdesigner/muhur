import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'core/constants/app_theme.dart';
import 'core/constants/backgrounds.dart';
import 'core/crypto/crypto_service.dart';
import 'core/entitlements/billing_service.dart';
import 'core/entitlements/entitlements.dart';
import 'core/storage/app_settings.dart';
import 'core/storage/database_manager.dart';
import 'core/utils/clipboard_service.dart';
import 'core/utils/mono_clock.dart';
import 'core/utils/privacy_cover.dart';
import 'core/utils/screen_capture_service.dart';
import 'core/widgets/panel_style.dart';
import 'core/widgets/tablet_frame.dart';
import 'features/auth/auth_screens.dart';
import 'features/auth/auth_service.dart';
import 'features/autofill/autofill_app.dart';
import 'features/password_gen/generator_settings.dart';
import 'features/vault/vault_home_screen.dart';
import 'l10n/app_localizations.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  await AppSettings.instance.load();
  await GeneratorSettings.instance.load();
  await Entitlements.instance.load();
  unawaited(BillingService.instance.init());
  // Ek arka planlar Pro: Pro yoksa varsayılan arka plana dönülür.
  if (!Entitlements.instance.isPro &&
      AppSettings.instance.background.value != muhurBackgrounds.first.id) {
    await AppSettings.instance.setBackground(muhurBackgrounds.first.id);
  }
  ClipboardService.instance.init();
  await ScreenCaptureService.instance.init();
  AppSettings.instance.background.addListener(() {
    void rebuild(Element e) {
      e.markNeedsBuild();
      e.visitChildren(rebuild);
    }

    WidgetsBinding.instance.addPostFrameCallback(
      (_) => WidgetsBinding.instance.rootElement?.visitChildren(rebuild),
    );
  });
  runApp(const MuhurApp());
}

/// Otomatik doldurma ekranı: Android'deki AutofillActivity bu girişi ayrı
/// bir süreçte çalıştırır (bkz. features/autofill).
@pragma('vm:entry-point')
Future<void> autofillMain() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppSettings.instance.load();
  await Entitlements.instance.load();
  await ScreenCaptureService.instance.init();
  runApp(const AutofillApp());
}

class MuhurApp extends StatelessWidget {
  const MuhurApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: AppSettings.instance.background,
      builder: (context, _, _) => ValueListenableBuilder<Locale?>(
        valueListenable: AppSettings.instance.locale,
        builder: (context, loc, _) => MaterialApp(
          locale: loc,
          onGenerateTitle: (c) {
            final t = AppLocalizations.of(c)!;
            AuthService.bioCancelLabel = t.cancel;
            return t.appName;
          },
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (c, child) =>
              PanelScope(child: privacyBuilder(c, TabletFrame(child: child))),
          theme: buildMuhurTheme(),
          home: const AppRoot(),
        ),
      ),
    );
  }
}

class AppRoot extends StatefulWidget {
  const AppRoot({super.key});
  @override
  State<AppRoot> createState() => _AppRootState();
}

class _AppRootState extends State<AppRoot> with WidgetsBindingObserver {
  final AuthService _auth = AuthService(CryptoService(), DatabaseManager());
  bool? _exists;
  bool _unlocked = false;
  DateTime? _backgroundedAt;
  Future<int?>? _bgMono;
  Timer? _lockTimer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    AppSettings.instance.load();
    _auth.vaultExists().then((v) => setState(() => _exists = v));
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _lockTimer?.cancel();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.inactive:
        privacyCover.value = true;
      case AppLifecycleState.hidden:
      case AppLifecycleState.paused:
        privacyCover.value = true;
        _backgroundedAt ??= DateTime.now();
        _bgMono ??= MonoClock.elapsedMs();
        _scheduleLock();
      case AppLifecycleState.resumed:
        _onResumed();
      case AppLifecycleState.detached:
        break;
    }
  }

  /// Arka plana geçişten sonra kasanın kilitleneceği an: otomatik kilit süresi
  /// ile kopyalama süresinden (varsa) hangisi daha geçse o.
  DateTime _lockDeadline(DateTime since) {
    var deadline = since.add(
      Duration(seconds: AppSettings.instance.autoLockSeconds),
    );
    final copyUntil = ClipboardService.instance.activeUntil;
    if (copyUntil != null && copyUntil.isAfter(deadline)) {
      deadline = copyUntil;
    }
    return deadline;
  }

  void _scheduleLock() {
    _lockTimer?.cancel();
    if (!_unlocked) return;
    final now = DateTime.now();
    var delay = _lockDeadline(_backgroundedAt ?? now).difference(now);
    if (delay.isNegative) delay = Duration.zero;
    _lockTimer = Timer(delay, () {
      if (_auth.systemDialogActive) return;
      _lockNow();
    });
  }

  Future<void> _onResumed() async {
    _lockTimer?.cancel();
    final since = _backgroundedAt;
    final monoStart = _bgMono;
    _backgroundedAt = null;
    _bgMono = null;
    if (_unlocked && since != null && !_auth.systemDialogActive) {
      final lockAfter = _lockDeadline(since).difference(since);
      var elapsed = DateTime.now().difference(since);
      // Saat geri alınsa bile monotonik süre küçülmez: büyük olanı kullan.
      final m0 = await monoStart;
      final m1 = await MonoClock.elapsedMs();
      if (m0 != null && m1 != null) {
        final mono = Duration(milliseconds: m1 - m0);
        if (mono > elapsed) elapsed = mono;
      }
      if (elapsed >= lockAfter) {
        await _lockNow();
      }
    }
    privacyCover.value = false;
  }

  Future<void> _lockNow() async {
    if (!_unlocked) return;
    Navigator.of(context).popUntil((r) => r.isFirst);
    await _auth.lock();
    if (mounted) setState(() => _unlocked = false);
  }

  @override
  Widget build(BuildContext context) {
    if (_exists == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    if (_unlocked) {
      return VaultHomeScreen(auth: _auth, onLock: _lockNow);
    }
    if (!_exists!) {
      return SetupScreen(
        auth: _auth,
        onDone: () => setState(() {
          _exists = true;
          _unlocked = true;
        }),
      );
    }
    return UnlockScreen(
      auth: _auth,
      onDone: () => setState(() => _unlocked = true),
    );
  }
}
