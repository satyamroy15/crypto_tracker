import 'package:dio/dio.dart';

import '../models/crypto_model.dart';
import 'crypto_remote_datasource.dart';

class CryptoRemoteDataSourceImpl implements CryptoRemoteDataSource {
  final Dio dio;

  CryptoRemoteDataSourceImpl(this.dio);

  @override
  Future<CryptoModel> getPrice() async {
    final response = await dio.get(
      'simple/price',
      queryParameters: {'ids': 'bitcoin', 'vs_currencies': 'usd'},
    );

    return CryptoModel.fromJson(response.data);
  }
}
