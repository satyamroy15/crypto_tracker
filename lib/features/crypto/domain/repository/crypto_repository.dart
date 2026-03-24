import '../entity/crypto.dart';

abstract class CryptoRepository {
  Future<Crypto> getCryptoPrice();
}
