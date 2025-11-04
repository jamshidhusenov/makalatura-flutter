import 'package:get_it/get_it.dart';
import 'package:makalatura/core/services/secure_storage_service.dart';
import 'package:makalatura/core/network/connectivity_service.dart';
import 'package:makalatura/core/network/http_client.dart';
import 'package:makalatura/core/services/token_service.dart';
import 'package:makalatura/features/login/data/data_sources/user_remote_data_source.dart';
import 'package:makalatura/features/login/data/repositories/user_repository_impl.dart';
import 'package:makalatura/features/login/domain/use_cases/login_user_use_case.dart';
import 'package:makalatura/features/otk/data/data_sources/otk_remote_data_source.dart';
import 'package:makalatura/features/otk/data/repositories/otk_repository_impl.dart';
import 'package:makalatura/features/otk/domain/use_cases/otk_use_case.dart';
// import 'package:makalatura/core/network/network_info.dart';
import 'package:makalatura/features/sales/sales_home/data/remote/data_sources/sales_remote_data_source.dart';
import 'package:makalatura/features/sales/sales_home/data/repositories/sales_repository_impl.dart';
import 'package:makalatura/features/sales/sales_home/domain/repositories/sales_repository.dart';
import 'package:makalatura/features/sales/sales_home/domain/usecases/sales_usecase.dart';

final GetIt locator = GetIt.instance;

Future<void> setupLocator() async {
  // locator.registerLazySingleton(
  //     () => ConnectivityCubit(networkInfo: locator<NetworkInfo>()));

  locator.registerLazySingleton<IHttpClient>(() => HttpClient());
  // Initialize secure storage service first
  final secureStorageService = SecureStorageService();
  await secureStorageService.init();

  // Register the secure storage service
  locator.registerLazySingleton<SecureStorageService>(
    () => secureStorageService,
  );

  // We no longer register FlutterSecureStorage directly to avoid Windows build issues

  // Register ConnectivityService for network monitoring
  locator.registerLazySingleton<ConnectivityService>(
    () => ConnectivityService(),
  );

  // Register TokenService for both the interface and concrete implementation
  final tokenService = TokenService(client: HttpClient());
  locator.registerLazySingleton<ITokenService>(() => tokenService);
  locator.registerLazySingleton<TokenService>(() => tokenService);

  // locator.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl());

  // Login

  // Remote Data Source
  locator.registerLazySingleton<UserRemoteDataSource>(
    () => UserRemoteDataSource(),
  );
  // Repository
  locator.registerLazySingleton<UserRepositoryImpl>(
    () => UserRepositoryImpl(locator<UserRemoteDataSource>()),
  );
  // Use Case
  locator.registerLazySingleton<LoginUserUseCase>(
    () => LoginUserUseCase(locator<UserRepositoryImpl>()),
  );


  // Sales Feature
  locator.registerLazySingleton<SalesRemoteDataSource>(
    () => SalesRemoteDataSource(
      client: locator<IHttpClient>(),
      tokenService: locator<TokenService>(),
    ),
  );

  locator.registerLazySingleton<SalesRepository>(
    () =>
        SalesRepositoryImpl(remoteDataSource: locator<SalesRemoteDataSource>()),
  );

  locator.registerLazySingleton<SalesUseCase>(
    () => SalesUseCase(repository: locator<SalesRepository>()),
  );

  

  locator.registerLazySingleton<OtkUseCase>(
    () => OtkUseCase(locator<OtkRepositoryImpl>()),
  );

  locator.registerLazySingleton<OtkRepositoryImpl>(
    () => OtkRepositoryImpl(locator<OtkRemoteDataSource>()),
  );

  locator.registerLazySingleton<OtkRemoteDataSource>(
    () => OtkRemoteDataSource(
      tokenService: locator<ITokenService>(),
      client: locator<IHttpClient>(),
    ),
  );
}
