import 'package:equatable/equatable.dart';

import '../../../../home/pages/model/predict_model.dart';

abstract class FavouritesState extends Equatable {
  @override
  List<Object?> get props => [];
}

class FavouritesInitial extends FavouritesState {}

class FavouritesLoading extends FavouritesState {}

class FavouritesLoaded extends FavouritesState {
  final List<PredictModel> favouriteIds;

  FavouritesLoaded(this.favouriteIds);

  @override
  List<Object?> get props => [favouriteIds];
}

class FavouritesError extends FavouritesState {
  final String message;

  FavouritesError(this.message);

  @override
  List<Object?> get props => [message];
}
