import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:nivo/core/firebase/firestore_service.dart';
import 'package:nivo/core/helpers/secure_storage_helper.dart';
import 'package:nivo/core/helpers/shared_pref_helper.dart';
import 'package:nivo/core/utils/shared_pref_keys.dart';
import 'package:nivo/features/authentication/data/models/auth_user_model.dart';
import 'package:nivo/features/authentication/data/repositories/auth_repository.dart';
import 'package:nivo/features/authentication/data/services/firebase_auth_service.dart';

/// Repository coordinating Firebase Authentication, local session metadata,
/// and user-scoped Cloud Firestore `users/{uid}` bootstrap.
///
/// Firebase Authentication remains the source of truth for the active session.
/// Passwords are never persisted anywhere.
class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl(
    this._authService,
    this._secureStorageHelper,
    this._firestoreService,
  );

  final FirebaseAuthService _authService;
  final SecureStorageHelper _secureStorageHelper;
  final FirestoreService _firestoreService;

  @override
  Stream<AuthUserModel?> get authStateChanges {
    return _authService.authStateChanges.asyncMap((user) async {
      if (user == null) {
        await _clearLocalSession();
        return null;
      }
      final model = AuthUserModel.fromFirebaseUser(user);
      await _persistSession(user, model);
      return model;
    });
  }

  @override
  AuthUserModel? get currentUser {
    final user = _authService.currentUser;
    return user != null ? AuthUserModel.fromFirebaseUser(user) : null;
  }

  @override
  Future<AuthUserModel> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    final user = await _authService.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    final model = AuthUserModel.fromFirebaseUser(user);
    await _persistSession(user, model);
    await _ensureUserFirestoreDoc(model, isNewRegistration: false);
    return model;
  }

  @override
  Future<AuthUserModel> registerWithEmailAndPassword({
    required String fullName,
    required String email,
    required String password,
    List<String>? activeAreas,
    List<String>? priorities,
  }) async {
    final user = await _authService.createUserWithEmailAndPassword(
      fullName: fullName,
      email: email,
      password: password,
    );
    final model = AuthUserModel.fromFirebaseUser(user);
    await _persistSession(user, model);
    await _ensureUserFirestoreDoc(
      model,
      isNewRegistration: true,
      explicitName: fullName.trim(),
      activeAreas: activeAreas,
      priorities: priorities,
    );
    return model;
  }

  @override
  Future<AuthUserModel?> restoreSession() async {
    final user = _authService.currentUser;
    if (user == null) {
      await _clearLocalSession();
      return null;
    }
    final model = AuthUserModel.fromFirebaseUser(user);
    await _persistSession(user, model);
    await _ensureUserFirestoreDoc(model, isNewRegistration: false);
    return model;
  }

  @override
  Future<String?> getFreshIdToken({bool forceRefresh = false}) async {
    final token = await _authService.getIdToken(forceRefresh: forceRefresh);
    if (token != null && token.isNotEmpty) {
      await _secureStorageHelper.saveToken(token);
    }
    return token;
  }

  @override
  Future<void> signOut() async {
    await _authService.signOut();
    await _clearLocalSession();
  }

  Future<void> _ensureUserFirestoreDoc(
    AuthUserModel model, {
    required bool isNewRegistration,
    String? explicitName,
    List<String>? activeAreas,
    List<String>? priorities,
  }) async {
    try {
      final existing = await _firestoreService.getUserDoc(model.uid);
      final resolvedName = (explicitName != null && explicitName.isNotEmpty)
          ? explicitName
          : (model.displayName ?? '');

      if (existing == null || isNewRegistration) {
        final hasOnboardingAreas =
            activeAreas != null && activeAreas.isNotEmpty;
        final hasOnboardingPrios =
            priorities != null && priorities.isNotEmpty;

        await _firestoreService.setUserDoc(
          {
            'uid': model.uid,
            if (resolvedName.isNotEmpty) 'name': resolvedName,
            'email': model.email,
            if (existing == null) 'createdAt': FieldValue.serverTimestamp(),
            'lastLoginAt': FieldValue.serverTimestamp(),
            if (existing == null || !existing.containsKey('themeMode'))
              'themeMode': 'dark',
            if (existing == null || !existing.containsKey('locale'))
              'locale': 'ar',
            if (existing == null || !existing.containsKey('availableHours'))
              'availableHours': 2,
            if (hasOnboardingAreas ||
                existing == null ||
                !existing.containsKey('activeAreas'))
              'activeAreas': hasOnboardingAreas
                  ? activeAreas
                  : const ['well', 'learn'],
            if (hasOnboardingPrios ||
                existing == null ||
                !existing.containsKey('priorities'))
              'priorities':
                  hasOnboardingPrios ? priorities : const ['learn'],
            if (existing == null || !existing.containsKey('recPreferences'))
              'recPreferences': {
                'interests': const ['math', 'stats', 'os'],
                'level': null,
                'feedbackMap': <String, String>{},
              },
          },
          uidOverride: model.uid,
        );
      } else {
        final patch = <String, dynamic>{
          'email': model.email,
          'lastLoginAt': FieldValue.serverTimestamp(),
        };
        if ((existing['name'] as String?)?.trim().isNotEmpty != true &&
            resolvedName.isNotEmpty) {
          patch['name'] = resolvedName;
        }
        await _firestoreService.setUserDoc(patch, uidOverride: model.uid);
      }
    } catch (_) {
      // Do not block sign-in if offline; Profile/Features sync again once online.
    }
  }

  Future<void> _persistSession(User user, AuthUserModel model) async {
    await SharedPrefHelper.setData(
      key: SharedPrefKeys.isAuthenticated,
      value: true,
    );
    await SharedPrefHelper.setData(
      key: SharedPrefKeys.firebaseUid,
      value: model.uid,
    );
    await SharedPrefHelper.setData(
      key: SharedPrefKeys.userEmail,
      value: model.email,
    );
    if (model.displayName != null && model.displayName!.isNotEmpty) {
      await SharedPrefHelper.setData(
        key: SharedPrefKeys.userDisplayName,
        value: model.displayName!,
      );
    }
    final idToken = await user.getIdToken();
    if (idToken != null && idToken.isNotEmpty) {
      await _secureStorageHelper.saveToken(idToken);
    }
  }

  Future<void> _clearLocalSession() async {
    await SharedPrefHelper.setData(
      key: SharedPrefKeys.isAuthenticated,
      value: false,
    );
    await SharedPrefHelper.removeData(key: SharedPrefKeys.firebaseUid);
    await SharedPrefHelper.removeData(key: SharedPrefKeys.userEmail);
    await SharedPrefHelper.removeData(key: SharedPrefKeys.userDisplayName);
    await SharedPrefHelper.removeData(key: SharedPrefKeys.profileDisplayName);
    await _secureStorageHelper.deleteToken();
  }
}
