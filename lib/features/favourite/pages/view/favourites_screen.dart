import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stock_project/core/utils/app_text_style.dart';

import '../../../../core/custom_widget/stock_item_widget.dart';
import '../../../../core/helpers/app_snackbar.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../home/pages/model/predict_model.dart';
import '../view_model/favourites/favourites_cubit.dart';
import '../view_model/favourites/favourites_state.dart';

class FavouritesScreen extends StatefulWidget {
  const FavouritesScreen({super.key});

  @override
  State<FavouritesScreen> createState() => _FavouritesScreenState();
}

class _FavouritesScreenState extends State<FavouritesScreen> {
  @override
  void initState() {
    context.read<FavouritesCubit>().showAllFavourites();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text("Favourites"),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8),
        child: BlocBuilder<FavouritesCubit, FavouritesState>(
          builder: (context, state) {
            List<PredictModel> predictList = [];

            if (state is FavouritesLoaded) {
              predictList = state.favouriteIds;
            } else {
              predictList = context.read<FavouritesCubit>().showAllFavourites();
            }

            if (predictList.isEmpty) {
              return Center(
                child: Text(
                  "No favorites added yet.",
                  style: AppTextStyles.regular20,
                ),
              );
            }

            return ListView.builder(
              padding: const EdgeInsets.only(top: 8, bottom: 24),
              itemCount: predictList.length,
              itemBuilder: (context, index) {
                final item = predictList[index];
                return StockItemWidget(
                  icon: Icons.favorite,

                  backgroundColor: AppColors.red.withOpacity(0.12),

                  borderColor: AppColors.greenColor.withOpacity(0.25),

                  iconColor: AppColors.red,
                  stock: item,

                  onTapIcon: () {
                    context.read<FavouritesCubit>().remove(item.id);
                    AppSnackbar.success(context, "Remove from Favourite");
                  },
                  onTap: () {},
                );
              },
            );
          },
        ),
      ),
    );
  }
}
