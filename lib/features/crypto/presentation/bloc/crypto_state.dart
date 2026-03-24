import 'package:equatable/equatable.dart';

abstract class CryptoState extends Equatable {
  @override
  List<Object?> get props => [];
}

class CryptoInitial extends CryptoState {}

class CryptoLoading extends CryptoState {}

class CryptoLoaded extends CryptoState {
  final double price;

  CryptoLoaded(this.price);

  @override
  List<Object?> get props => [price];
}

class CryptoError extends CryptoState {}
