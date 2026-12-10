import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:nivo/core/firebase/firestore_service.dart';
import 'package:nivo/core/helpers/secure_storage_helper.dart';
import 'package:nivo/core/helpers/shared_pref_helper.dart';
import 'package:nivo/core/networking/dio_factory.dart';
import 'package:nivo/features/authentication/data/repositories/auth_repository.dart';
import 'package:nivo/features/authentication/data/repositories/auth_repository_impl.dart';
import 'package:nivo/features/authentication/data/services/firebase_auth_service.dart';
import 'package:nivo/features/authentication/manager/cubit/auth_cubit.dart';
import 'package:nivo/features/focus_sessions/data/datasources/focus_sessions_firestore_data_source.dart';
import 'package:nivo/features/focus_sessions/data/repos/focus_sessions_repo.dart';
import 'package:nivo/features/growth/data/datasources/growth_firestore_data_source.dart';
import 'package:nivo/features/growth/data/repos/growth_repo.dart';
import 'package:nivo/features/home/data/datasources/home_firestore_data_source.dart';
import 'package:nivo/features/home/data/datasources/home_remote_data_source.dart';
import 'package:nivo/features/home/data/repos/home_repo.dart';
import 'package:nivo/features/library/data/datasources/library_firestore_data_source.dart';
import 'package:nivo/features/library/data/repos/library_repo.dart';
import 'package:nivo/features/planner/data/datasources/planner_firestore_data_source.dart';
import 'package:nivo/features/planner/data/repos/planner_repo.dart';
import 'package:nivo/features/profile_settings/data/datasources/profile_firestore_data_source.dart';
import 'package:nivo/features/profile_settings/data/repos/profile_repo.dart';
import 'package:nivo/features/recommendations/data/datasources/recommendations_firestore_data_source.dart';
import 'package:nivo/features/recommendations/data/repos/recommendations_repo.dart';
import 'package:shared_preferences/shared_preferences.dart';

final getIt = GetIt.instance;

Future<void> initServiceLocator() async {
  final sharedPrefs = await SharedPrefHelper.init();

  getIt.registerLazySingleton<SharedPreferences>(() => sharedPrefs);

  getIt.registerLazySingleton<FlutterSecureStorage>(
    () => const FlutterSecureStorage(),
  );
  getIt.registerLazySingleton<SecureStorageHelper>(
    () => SecureStorageHelper(getIt<FlutterSecureStorage>()),
  );

  getIt.registerLazySingleton<Connectivity>(() => Connectivity());

  // Networking & Firebase Services
  getIt.registerLazySingleton<Dio>(() => DioFactory.getDio());
  getIt.registerLazySingleton<FirestoreService>(() => FirestoreService());

  // Authentication
  getIt.registerLazySingleton<FirebaseAuthService>(
    () => const FirebaseAuthService(),
  );
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      getIt<FirebaseAuthService>(),
      getIt<SecureStorageHelper>(),
      getIt<FirestoreService>(),
    ),
  );
  getIt.registerFactory<AuthCubit>(
    () => AuthCubit(getIt<AuthRepository>()),
  );

  // Home & Daily Check-in (FastAPI + Firestore)
  getIt.registerLazySingleton<HomeRemoteDataSource>(
    () => HomeRemoteDataSource(getIt<Dio>()),
  );
  getIt.registerLazySingleton<HomeFirestoreDataSource>(
    () => HomeFirestoreDataSource(getIt<FirestoreService>()),
  );
  getIt.registerLazySingleton<HomeRepo>(
    () => HomeRepo(
      getIt<HomeRemoteDataSource>(),
      getIt<HomeFirestoreDataSource>(),
    ),
  );

  // Profile & Settings (Cloud Firestore backup)
  getIt.registerLazySingleton<ProfileFirestoreDataSource>(
    () => ProfileFirestoreDataSource(getIt<FirestoreService>()),
  );
  getIt.registerLazySingleton<ProfileRepo>(
    () => ProfileRepo(getIt<ProfileFirestoreDataSource>()),
  );

  // Focus Sessions (Cloud Firestore)
  getIt.registerLazySingleton<FocusSessionsFirestoreDataSource>(
    () => FocusSessionsFirestoreDataSource(getIt<FirestoreService>()),
  );
  getIt.registerLazySingleton<FocusSessionsRepo>(
    () => FocusSessionsRepo(getIt<FocusSessionsFirestoreDataSource>()),
  );

  // Planner (Cloud Firestore)
  getIt.registerLazySingleton<PlannerFirestoreDataSource>(
    () => PlannerFirestoreDataSource(getIt<FirestoreService>()),
  );
  getIt.registerLazySingleton<PlannerRepo>(
    () => PlannerRepo(getIt<PlannerFirestoreDataSource>()),
  );

  // Growth (Cloud Firestore)
  getIt.registerLazySingleton<GrowthFirestoreDataSource>(
    () => GrowthFirestoreDataSource(getIt<FirestoreService>()),
  );
  getIt.registerLazySingleton<GrowthRepo>(
    () => GrowthRepo(getIt<GrowthFirestoreDataSource>()),
  );

  // Library (Cloud Firestore)
  getIt.registerLazySingleton<LibraryFirestoreDataSource>(
    () => LibraryFirestoreDataSource(getIt<FirestoreService>()),
  );
  getIt.registerLazySingleton<LibraryRepo>(
    () => LibraryRepo(getIt<LibraryFirestoreDataSource>()),
  );

  // Recommendations (Cloud Firestore preferences)
  getIt.registerLazySingleton<RecommendationsFirestoreDataSource>(
    () => RecommendationsFirestoreDataSource(getIt<FirestoreService>()),
  );
  getIt.registerLazySingleton<RecommendationsRepo>(
    () => RecommendationsRepo(getIt<RecommendationsFirestoreDataSource>()),
  );
}
