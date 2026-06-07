import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../config/di/di.dart';
import '../../../../core/utils/app_colors.dart';
import '../cubit/news_detail_cubit.dart';
import '../cubit/news_detail_state.dart';
import '../widget/empty_view.dart';
import '../widget/error_view.dart';
import '../widget/loading_view.dart';
import '../widget/news_card.dart';

class NewsDetailsScreen extends StatelessWidget {
  final String symbol;

  const NewsDetailsScreen({super.key, required this.symbol});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          getIt<NewsCubit>()
            ..getTimeSeriesDaily(symbol, "KEY", "NEWS_SENTIMENT"),
      child: Scaffold(
        backgroundColor: AppColors.baseWhite,
        appBar: AppBar(
          backgroundColor: AppColors.baseWhite,
          title: Text(symbol),
        ),
        body: BlocBuilder<NewsCubit, NewsState>(
          builder: (context, state) {
            if (state is NewsLoading) return const LoadingView();
            if (state is NewsError) return ErrorView(message: state.message);
            if (state is NewsLoaded) {
              if (state.feed.isEmpty) return const EmptyView();

              return ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: state.feed.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (_, i) => NewsCard(news: state.feed[i]),
              );
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }
}
