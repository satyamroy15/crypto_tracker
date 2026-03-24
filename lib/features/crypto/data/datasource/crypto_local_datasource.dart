import '../models/crypto_model.dart';

abstract class CryptoLocalDataSource {
  Future<void> cachePrice(CryptoModel model);
  Future<CryptoModel?> getCachedPrice();
}
