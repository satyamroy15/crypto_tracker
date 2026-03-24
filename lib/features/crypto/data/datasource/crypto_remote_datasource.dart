import '../models/crypto_model.dart';

abstract class CryptoRemoteDataSource {
  Future<CryptoModel> getPrice();
}
