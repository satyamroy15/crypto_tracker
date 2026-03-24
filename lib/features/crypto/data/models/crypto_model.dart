import '../../domain/entity/crypto.dart';

class CryptoModel extends Crypto {
  CryptoModel({required super.name, required super.price});

  factory CryptoModel.fromJson(Map<String, dynamic> json) {
    return CryptoModel(
      name: 'Bitcoin',
      price: (json['bitcoin']['usd']).toDouble(),
    );
  }
}
