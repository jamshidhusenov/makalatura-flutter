import 'package:get_it/get_it.dart';
import 'package:makalatura/core/services/secure_storage_service.dart';
import 'package:makalatura/core/network/connectivity_service.dart';
import 'package:makalatura/core/network/http_client.dart';
import 'package:makalatura/core/services/token_service.dart';
import 'package:makalatura/features/account/data/remote/data_sources/account_remote_data_source.dart';
import 'package:makalatura/features/account/data/repositories/account_repository_impl.dart';
import 'package:makalatura/features/account/domain/use_cases/account_use_case.dart';
import 'package:makalatura/features/darkStoreManager/manager_home/data/remote/data_sources/manager_remote_data_source.dart';
import 'package:makalatura/features/darkStoreManager/manager_home/data/repositories/manager_repository_impl.dart';
import 'package:makalatura/features/darkStoreManager/manager_home/domain/use_cases/manager_use_case.dart';
import 'package:makalatura/features/login/data/data_sources/user_remote_data_source.dart';
import 'package:makalatura/features/login/data/repositories/user_repository_impl.dart';
import 'package:makalatura/features/login/domain/use_cases/login_user_use_case.dart';
import 'package:makalatura/features/otk/data/data_sources/otk_remote_data_source.dart';
import 'package:makalatura/features/otk/data/repositories/otk_repository_impl.dart';
import 'package:makalatura/features/otk/domain/use_cases/otk_use_case.dart';
import 'package:makalatura/features/picker_rs/home/data/remote/data_sources/rs_picker_remote_data_source.dart';
import 'package:makalatura/features/picker_rs/home/data/repositories/rs_picker_repository_impl.dart';
import 'package:makalatura/features/picker_rs/home/domain/use_cases/orders_use_case.dart';
import 'package:makalatura/features/picker_rs/order/data/remote/data_sources/rs_picker_item_remote_data_source.dart';
import 'package:makalatura/features/picker_rs/order/data/repositories/rs_picker_item_repository_impl.dart';
import 'package:makalatura/features/picker_rs/order/domain/use_cases/order_products_use_case.dart';
import 'package:makalatura/features/receiving/receiving_home/data/remote/data_sources/receiving_remote_data_source.dart';
import 'package:makalatura/features/receiving/receiving_home/data/repositories/receiving_repository_impl.dart';
import 'package:makalatura/features/receiving/receiving_home/domain/use_cases/receiving_use_case.dart';
import 'package:makalatura/features/receiving/receiving_purchase/data/remote/data_sources/receiving_purchase_remote_data_source.dart';
import 'package:makalatura/features/receiving/receiving_purchase/data/repositories/receiving_purchase_repository_impl.dart';
import 'package:makalatura/features/receiving/receiving_purchase/domain/use_cases/receiving_purchase_use_case.dart';
import 'package:makalatura/features/rs_receiving_allocation/data/remote/data_sources/rs_allocation_remote_data_source.dart';
import 'package:makalatura/features/rs_receiving_allocation/data/repositories/rs_allocation_repository_impl.dart';
import 'package:makalatura/features/rs_receiving_allocation/domain/use_cases/rs_allocation_use_case.dart';
import 'package:makalatura/features/storage_allocation/store_allocation_home/data/remote/data_sources/store_allocation_remote_data_source.dart';
import 'package:makalatura/features/storage_allocation/store_allocation_home/data/repositories/store_allocation_repository_impl.dart';
import 'package:makalatura/features/storage_allocation/store_allocation_home/domain/use_cases/store_allocation_use_case.dart';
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

  // Registering NetworkService
  locator.registerLazySingleton<ReceivingRemoteDataSource>(
    () => ReceivingRemoteDataSource(),
  );

  // Registering RepositoryImpl
  locator.registerLazySingleton<ReceivingRepositoryImpl>(
    () => ReceivingRepositoryImpl(
      receivingRemoteDataSource: locator<ReceivingRemoteDataSource>(),
    ),
  );

  // Registering ApiUseCase
  locator.registerLazySingleton<ReceivingUseCase>(
    () => ReceivingUseCase(repository: locator<ReceivingRepositoryImpl>()),
  );

  // Receiving purchases
  // Registering NetworkService
  locator.registerLazySingleton<ReceivingPurchaseRemoteDataSource>(
    () => ReceivingPurchaseRemoteDataSource(),
  );

  // Registering RepositoryImpl
  locator.registerLazySingleton<ReceivingPurchaseRepositoryImpl>(
    () => ReceivingPurchaseRepositoryImpl(
      receivingPurchaseRemoteDataSource:
          locator<ReceivingPurchaseRemoteDataSource>(),
    ),
  );

  // Registering ApiUseCase
  locator.registerLazySingleton<ReceivingPurchaseUseCase>(
    () => ReceivingPurchaseUseCase(locator<ReceivingPurchaseRepositoryImpl>()),
  );

  /// Store Manager
  // Registering remote NetworkService
  locator.registerLazySingleton<StoreManagerRemoteDataSource>(
    () => StoreManagerRemoteDataSource(
      tokenService: locator<ITokenService>(),
      client: locator<IHttpClient>(),
    ),
  );

  // Registering RepositoryImpl
  locator.registerLazySingleton<StoreManagerRepositoryImpl>(
    () => StoreManagerRepositoryImpl(
      remoteDataSource: locator<StoreManagerRemoteDataSource>(),
    ),
  );

  // Registering ApiUseCase
  locator.registerLazySingleton<StoreManagerUseCase>(
    () => StoreManagerUseCase(locator<StoreManagerRepositoryImpl>()),
  );

  /// Store Allocation
  // Registering remote NetworkService
  locator.registerLazySingleton<StoreAllocationRemoteDataSource>(
    () => StoreAllocationRemoteDataSource(),
  );

  // Registering RepositoryImpl
  locator.registerLazySingleton<StoreAllocationRepositoryImpl>(
    () => StoreAllocationRepositoryImpl(
      storeAllocationRemoteDataSource:
          locator<StoreAllocationRemoteDataSource>(),
    ),
  );

  // Registering ApiUseCase
  locator.registerLazySingleton<StoreAllocationUseCase>(
    () => StoreAllocationUseCase(locator<StoreAllocationRepositoryImpl>()),
  );

  /// Rs Allocation
  // Registering remote NetworkService
  locator.registerLazySingleton<RsAllocationRemoteDataSource>(
    () => RsAllocationRemoteDataSource(),
  );

  // Registering RepositoryImpl
  locator.registerLazySingleton<RsAllocationRepositoryImpl>(
    () => RsAllocationRepositoryImpl(
      rsAllocationRemoteDataSource: locator<RsAllocationRemoteDataSource>(),
    ),
  );

  // Registering ApiUseCase
  locator.registerLazySingleton<RsAllocationUseCase>(
    () => RsAllocationUseCase(locator<RsAllocationRepositoryImpl>()),
  );

  /// Rs Picker
  // Registering remote NetworkService
  locator.registerLazySingleton<RsPickerRemoteDataSource>(
    () => RsPickerRemoteDataSource(),
  );

  // Registering RepositoryImpl
  locator.registerLazySingleton<RsPickerRepositoryImpl>(
    () => RsPickerRepositoryImpl(
      rsPickerRemoteDataSource: locator<RsPickerRemoteDataSource>(),
    ),
  );

  // Registering ApiUseCase
  locator.registerLazySingleton<RsPickerUseCase>(
    () => RsPickerUseCase(locator<RsPickerRepositoryImpl>()),
  );

  /// Rs Picker Item
  // Registering remote NetworkService
  locator.registerLazySingleton<RsPickerItemRemoteDataSource>(
    () => RsPickerItemRemoteDataSource(),
  );

  // Registering RepositoryImpl
  locator.registerLazySingleton<RsPickerItemRepositoryImpl>(
    () => RsPickerItemRepositoryImpl(
      rsPickerItemRemoteDataSource: locator<RsPickerItemRemoteDataSource>(),
    ),
  );

  // Registering ApiUseCase
  locator.registerLazySingleton<RsPickerItemUseCase>(
    () => RsPickerItemUseCase(locator<RsPickerItemRepositoryImpl>()),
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

  // Account Feature

  locator.registerLazySingleton<AccountRemoteDataSource>(
    () => AccountRemoteDataSourceImpl(
      tokenService: locator<ITokenService>(),
      client: locator<IHttpClient>(),
    ),
  );

  locator.registerLazySingleton<AccountRepositoryImpl>(
    () => AccountRepositoryImpl(
      remoteDataSource: locator<AccountRemoteDataSource>(),
    ),
  );

  locator.registerLazySingleton<AccountUseCase>(
    () => AccountUseCase(repository: locator<AccountRepositoryImpl>()),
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
