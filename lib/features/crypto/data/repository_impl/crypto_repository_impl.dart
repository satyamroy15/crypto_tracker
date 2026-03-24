import '../../domain/entity/crypto.dart';
import '../../domain/repository/crypto_repository.dart';
import '../datasource/crypto_local_datasource.dart';
import '../datasource/crypto_remote_datasource.dart';

class CryptoRepositoryImpl implements CryptoRepository {
  final CryptoRemoteDataSource remote;
  final CryptoLocalDataSource local;

  CryptoRepositoryImpl(this.remote, this.local);

  @override
  Future<Crypto> getCryptoPrice() async {
    try {
      final remoteData = await remote.getPrice();
      await local.cachePrice(remoteData);
      print("DEBUG :: Fetching REMOTE data");
      return remoteData;
    } catch (e) {
      final localData = await local.getCachedPrice();
      print("DEBUG :: Fetching LOCAL data");

      if (localData != null) return localData;
      print("DEBUG :: CAUGHT EXCEPTION $e");

      throw Exception("No data");
    }
  }
}
