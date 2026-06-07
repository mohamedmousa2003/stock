part of 'stock_cubit.dart';

@immutable
sealed class StockState {}

final class StockInitial extends StockState {}

final class StockLoading extends StockState {}

final class StockSuccess extends StockState {
  final ResponseLastFivePrices data;

  StockSuccess(this.data);
}

final class StockError extends StockState {
  final String message;

  StockError(this.message);
}


sealed class PredictState {}
final class PredictStateInitial extends PredictState {}
final class PredictStateLoading extends PredictState {}
final class PredictStateSuccess extends PredictState {
  final ResponsePredictModel data;
  PredictStateSuccess(this.data);
}
final class PredictStateError extends PredictState {
  final String message;
  PredictStateError(this.message);
}
