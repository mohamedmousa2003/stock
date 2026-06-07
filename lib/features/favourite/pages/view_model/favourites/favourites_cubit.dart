import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../home/pages/model/predict_model.dart';
import 'favourites_state.dart';

@singleton
class FavouritesCubit extends Cubit<FavouritesState> {
  // التعديل: نرسل القائمة الحالية في الـ super مباشرة
  FavouritesCubit() : super(FavouritesLoaded([]));

  final List<PredictModel> _favouriteIds = [];

  void addInFav(PredictModel model) {
    if (!_favouriteIds.any((element) => element.id == model.id)) {
      _favouriteIds.add(model);
      emit(FavouritesLoaded(List.from(_favouriteIds)));
    }
  }

  void remove(int id) {
    _favouriteIds.removeWhere((element) => element.id == id);
    emit(FavouritesLoaded(List.from(_favouriteIds)));
  }

  List<PredictModel> showAllFavourites() {
    emit(FavouritesLoaded(List.from(_favouriteIds)));
    return _favouriteIds;
  }

  bool isFavourite(int id) {
    return _favouriteIds.any((e) => e.id == id);
  }
}
