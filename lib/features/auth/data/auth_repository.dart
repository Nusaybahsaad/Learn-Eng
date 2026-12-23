import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../../core/data/data_repository.dart';
import '../../../core/data/firebase_providers.dart';
import '../../../core/data/firestore_paths.dart';
import '../domain/app_user.dart';

/// AuthManager component: Google / Apple login, session, role, delete account.
class AuthRepository {
  AuthRepository(this._auth, this._data);

  final FirebaseAuth _auth;
  final DataRepository _data;
  bool _googleInitialized = false;

  Stream<User?> authStateChanges() => _auth.authStateChanges();
  User? get currentUser => _auth.currentUser;

  Future<void> _ensureGoogleInit() async {
    if (_googleInitialized) return;
    // On Android the server client id is read from google-services.json
    // (default_web_client_id); on iOS from GoogleService-Info.plist.
    await GoogleSignIn.instance.initialize();
    _googleInitialized = true;
  }

  Future<OAuthCredential> _googleCredential() async {
    await _ensureGoogleInit();
    final account = await GoogleSignIn.instance.authenticate();
    final idToken = account.authentication.idToken;
    return GoogleAuthProvider.credential(idToken: idToken);
  }

  /// FR-1.1: Google sign-in; the profile document is created on first login.
  /// On web, `google_sign_in` v7 has no `authenticate()`, so Firebase's popup
  /// flow is used instead.
  Future<void> signInWithGoogle() async {
    final cred = kIsWeb
        ? await _auth.signInWithPopup(GoogleAuthProvider())
        : await _auth.signInWithCredential(await _googleCredential());
    final user = cred.user;
    if (user != null) await _ensureUserDocument(user);
  }

  /// Sign in with Apple is required by App Store guideline 4.8 because the
  /// app offers Google sign-in. Shown on Apple platforms only.
  static bool get appleSignInAvailable =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.iOS ||
          defaultTargetPlatform == TargetPlatform.macOS);

  static AppleAuthProvider get _appleProvider => AppleAuthProvider()
    ..addScope('email')
    ..addScope('name');

  Future<void> signInWithApple() async {
    final cred = await _auth.signInWithProvider(_appleProvider);
    final user = cred.user;
    if (user == null) return;
    // Apple returns the user's name only on the very first authorization and
    // Firebase does not always copy it to the profile, so save it here.
    final givenName = cred.additionalUserInfo?.profile?['given_name'];
    if ((user.displayName ?? '').isEmpty && givenName is String) {
      await user.updateDisplayName(givenName);
      await user.reload();
    }
    await _ensureUserDocument(_auth.currentUser ?? user);
  }

  bool _isAppleUser(User user) =>
      user.providerData.any((p) => p.providerId == 'apple.com');

  Future<void> _ensureUserDocument(User user) async {
    final ref = _data.doc(FirestorePaths.user(user.uid));
    final snap = await ref.get();
    if (!snap.exists) {
      // `role` is always "learner" on creation; Admins are promoted from the
      // Firebase console (security rules forbid self-promotion – NFR-4).
      await ref.set({
        'name': user.displayName ?? '',
        'email': user.email ?? '',
        'photoUrl': user.photoURL,
        'role': UserRole.learner.name,
        'createdAt': FieldValue.serverTimestamp(),
      });
    } else {
      await ref.update({
        'name': user.displayName ?? snap.data()?['name'] ?? '',
        'photoUrl': user.photoURL,
      });
    }
  }

  /// FR-1.5
  Future<void> signOut() async {
    if (!kIsWeb) {
      try {
        await _ensureGoogleInit();
        await GoogleSignIn.instance.signOut();
      } catch (_) {}
    }
    await _auth.signOut();
  }

  /// FR-1.6 / NFR-5: deletes every user record, recording and the account.
  Future<void> deleteAccount() async {
    final user = _auth.currentUser;
    if (user == null) return;
    final uid = user.uid;

    // Re-authenticate first so the final `user.delete()` cannot fail after
    // the data is already gone.
    final isApple = _isAppleUser(user);
    String? appleAuthCode;
    if (isApple) {
      final cred = await user.reauthenticateWithProvider(_appleProvider);
      appleAuthCode = cred.additionalUserInfo?.authorizationCode;
    } else if (kIsWeb) {
      await user.reauthenticateWithPopup(GoogleAuthProvider());
    } else {
      await user.reauthenticateWithCredential(await _googleCredential());
    }

    // Local speaking recordings (stored on the device; none on web).
    if (!kIsWeb) {
      try {
        final docs = await getApplicationDocumentsDirectory();
        final dir = Directory('${docs.path}/recordings/$uid');
        if (await dir.exists()) await dir.delete(recursive: true);
      } catch (_) {}
    }
    // Legacy recordings uploaded to Storage (ignored if Storage is disabled).
    try {
      await _data.deleteFolder(FirestorePaths.userRecordingsFolder(uid));
    } catch (_) {}
    for (final path in FirestorePaths.userSubCollections(uid)) {
      await _data.deleteCollection(path);
    }
    await _data.delete(FirestorePaths.user(uid));
    // Apple requires the Sign in with Apple token to be revoked when the
    // account is deleted (guideline 5.1.1(v)).
    if (appleAuthCode != null) {
      try {
        await _auth.revokeTokenWithAuthorizationCode(appleAuthCode);
      } catch (_) {}
    }
    await user.delete();
    if (!isApple) {
      try {
        await GoogleSignIn.instance.disconnect();
      } catch (_) {}
    }
  }
}

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => AuthRepository(
    ref.watch(firebaseAuthProvider),
    ref.watch(dataRepositoryProvider),
  ),
);

final authStateProvider = StreamProvider<User?>(
  (ref) => ref.watch(authRepositoryProvider).authStateChanges(),
);

/// Current signed-in uid (null when signed out).
final uidProvider = Provider<String?>(
  (ref) => ref.watch(authStateProvider).value?.uid,
);

/// Live profile of the current user, including role and onboarding state.
final currentUserProvider = StreamProvider<AppUser?>((ref) {
  final uid = ref.watch(uidProvider);
  if (uid == null) return Stream.value(null);
  return ref
      .watch(dataRepositoryProvider)
      .watchDoc(FirestorePaths.user(uid), AppUser.fromMap);
});

/// Same as [uidProvider] but throws when signed out – for screens behind auth.
final requireUidProvider = Provider<String>((ref) {
  final uid = ref.watch(uidProvider);
  if (uid == null) throw StateError('Not signed in');
  return uid;
});
