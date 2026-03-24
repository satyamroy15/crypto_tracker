import 'package:get_it/get_it.dart';
import 'package:hive/hive.dart';

import '../../features/crypto/data/datasource/crypto_local_datasource.dart';
import '../../features/crypto/data/datasource/crypto_local_datasource_impl.dart';
import '../../features/crypto/data/datasource/crypto_remote_datasource.dart';
import '../../features/crypto/data/datasource/crypto_remote_datasource_impl.dart';
import '../../features/crypto/data/repository_impl/crypto_repository_impl.dart';
import '../../features/crypto/domain/repository/crypto_repository.dart';
import '../../features/crypto/domain/usecases/get_crypto_price.dart';
import '../../features/crypto/presentation/bloc/crypto_bloc.dart';
import '../network/api_client.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Features - Crypto

  // Bloc
  sl.registerFactory(() => CryptoBloc(sl()));

  // Usecase
  sl.registerLazySingleton(() => GetCryptoPrice(sl()));

  // Repository
  sl.registerLazySingleton<CryptoRepository>(
    () => CryptoRepositoryImpl(sl(), sl()),
  );

  // DataSources
  sl.registerLazySingleton<CryptoRemoteDataSource>(
    () => CryptoRemoteDataSourceImpl(sl()),
  );

  sl.registerLazySingleton<CryptoLocalDataSource>(
    () => CryptoLocalDataSourceImpl(sl()),
  );

  // Core / External

  final box = await Hive.openBox('cryptoBox');
  sl.registerLazySingleton(() => box);

  // network
  sl.registerLazySingleton(() => ApiClient());
  sl.registerLazySingleton(() => sl<ApiClient>().dio);
}
