import '../entity/crypto.dart';
import '../repository/crypto_repository.dart';

class GetCryptoPrice {
  final CryptoRepository repository;

  GetCryptoPrice(this.repository);

  Future<Crypto> call() async {
    return await repository.getCryptoPrice();
  }
}
