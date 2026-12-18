import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/enums/category.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/common_widgets.dart';
import '../data/auth_repository.dart';
import '../../../core/widgets/responsive.dart';

/// Shared login screen for Learners and Admins (FR-1.1 / FR-11.2).
class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  bool _loading = false;

  Future<void> _signIn(
    Future<void> Function(AuthRepository repo) signIn,
  ) async {
    setState(() => _loading = true);
    try {
      await signIn(ref.read(authRepositoryProvider));
    } on GoogleSignInException catch (e) {
      if (e.code != GoogleSignInExceptionCode.canceled && mounted) {
        showSnack(context, context.l10n.signInFailed);
      }
    } on FirebaseAuthException catch (e) {
      // A closed web popup or Apple sheet is a cancel, not a failure.
      const cancelled = {
        'popup-closed-by-user',
        'cancelled-popup-request',
        'canceled',
        'web-context-canceled',
      };
      if (!cancelled.contains(e.code) && mounted) {
        showSnack(context, context.l10n.signInFailed);
      }
    } catch (_) {
      if (mounted) showSnack(context, context.l10n.signInFailed);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    return Scaffold(
      body: ResponsiveBody(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const Spacer(),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  alignment: WrapAlignment.center,
                  children: [
                    for (final c in LearningCategory.values)
                      CircleAvatar(
                        radius: 26,
                        backgroundColor: c.color,
                        child: Icon(c.icon, color: c.onColor),
                      ),
                  ],
                ),
                const SizedBox(height: 32),
                Text(
                  l10n.appTitle,
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  l10n.loginSubtitle,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyLarge,
                ),
                const Spacer(),
                if (AuthRepository.appleSignInAvailable) ...[
                  // Apple's HIG: black button with the Apple logo.
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.black,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: _loading
                          ? null
                          : () => _signIn((repo) => repo.signInWithApple()),
                      icon: const Icon(Icons.apple),
                      label: Text(l10n.signInWithApple),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: _loading
                        ? null
                        : () => _signIn((repo) => repo.signInWithGoogle()),
                    icon: _loading
                        ? const SizedBox.square(
                            dimension: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.login),
                    label: Text(l10n.signInWithGoogle),
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Shown while the session and the user profile are being resolved.
///
/// The router parks here whenever the profile document is not available yet.
/// If Firestore is unreachable (or the read fails) that state never resolves
/// on its own, so the screen must never be an endless spinner: after
/// [_timeout] – or as soon as a provider reports an error – it offers a retry
/// and a way out via sign-out.
class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  static const _timeout = Duration(seconds: 12);

  Timer? _timer;
  bool _timedOut = false;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    _timer?.cancel();
    _timedOut = false;
    _timer = Timer(_timeout, () {
      if (mounted) setState(() => _timedOut = true);
    });
  }

  void _retry() {
    ref.invalidate(currentUserProvider);
    ref.invalidate(authStateProvider);
    setState(_startTimer);
  }

  Future<void> _signOut() async {
    try {
      await ref.read(authRepositoryProvider).signOut();
    } catch (_) {
      // Signing out locally is enough to leave this screen.
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final failed =
        ref.watch(authStateProvider).hasError ||
        ref.watch(currentUserProvider).hasError;

    if (!failed && !_timedOut) {
      return const Scaffold(
        body: ResponsiveBody(child: Center(child: CircularProgressIndicator())),
      );
    }

    return Scaffold(
      body: ResponsiveBody(
        child: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.wifi_off_outlined, size: 48),
                  const SizedBox(height: 12),
                  Text(
                    failed ? l10n.errorGeneric : l10n.loadingTooLong,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.checkConnection,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 20),
                  FilledButton.icon(
                    onPressed: _retry,
                    icon: const Icon(Icons.refresh),
                    label: Text(l10n.retry),
                  ),
                  TextButton(onPressed: _signOut, child: Text(l10n.logout)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
