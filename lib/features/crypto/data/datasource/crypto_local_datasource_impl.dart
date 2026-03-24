import 'package:hive/hive.dart';

import '../models/crypto_model.dart';
import 'crypto_local_datasource.dart';

class CryptoLocalDataSourceImpl implements CryptoLocalDataSource {
  final Box box;

  CryptoLocalDataSourceImpl(this.box);

  @override
  Future<void> cachePrice(CryptoModel model) async {
    await box.put('btc_price', model.price);
  }

  @override
  Future<CryptoModel?> getCachedPrice() async {
    final price = box.get('btc_price');

    if (price == null) return null;

    return CryptoModel(name: 'Bitcoin', price: price);
  }
}
