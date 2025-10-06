import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:makalatura/core/services/token_service.dart';
import 'package:makalatura/features/sales/sales_home/data/remote/data_sources/sales_remote_data_source.dart';
import 'package:makalatura/features/sales/sales_home/data/repositories/sales_repository_impl.dart';
import 'package:makalatura/features/sales/sales_home/domain/repositories/sales_repository.dart';
import 'package:makalatura/features/sales/sales_home/domain/usecases/sales_usecase.dart';

final sl = GetIt.instance;

Future<void> initSales() async {
  // UseCases
  sl.registerLazySingleton(() => SalesUseCase(repository: sl()));

  // Repository
  sl.registerLazySingleton<SalesRepository>(
    () => SalesRepositoryImpl(remoteDataSource: sl()),
  );

  // DataSources
  sl.registerLazySingleton(
    () => SalesRemoteDataSource(client: sl(), tokenService: sl<TokenService>()),
  );

  // External
  sl.registerLazySingleton(() => http.Client());
}
