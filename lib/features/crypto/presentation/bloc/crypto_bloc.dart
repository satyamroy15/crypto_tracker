import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_crypto_price.dart';
import 'crypto_event.dart';
import 'crypto_state.dart';

class CryptoBloc extends Bloc<CryptoEvent, CryptoState> {
  final GetCryptoPrice getCryptoPrice;

  CryptoBloc(this.getCryptoPrice) : super(CryptoInitial()) {
    on<GetCryptoEvent>((event, emit) async {
      emit(CryptoLoading());

      try {
        final crypto = await getCryptoPrice();
        emit(CryptoLoaded(crypto.price));
      } catch (_) {
        emit(CryptoError());
      }
    });
  }
}
