import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stock_project/features/pages/view/stock/time_series_daily_screen.dart';

import '../../../../config/di/di.dart';
import '../../../../core/helpers/app_snackbar.dart';
import '../../../../core/utils/app_string.dart';
import '../../../../core/utils/app_text_style.dart';
import '../../../favourite/pages/view_model/favourites/favourites_cubit.dart';
import '../../../favourite/pages/view_model/favourites/favourites_state.dart';
import '../../../home/pages/model/predict_model.dart';
import '../../../news/pages/data/news_article_model.dart';
import '../../../payment/screens/stock_payment_screen.dart';
import '../../view_model/stock_cubit.dart';
import '../../view_model/time_series_daily/time_series_daily_cubit.dart';

class StockDetailsScreenPro extends StatefulWidget {
  final String symbol;
  final PredictModel model;
  final NewsArticleModel? article;

  const StockDetailsScreenPro({
    required this.symbol,
    super.key,
    required this.model,
    this.article
  });

  @override
  State<StockDetailsScreenPro> createState() => _StockDetailsScreenProState();
}

class _StockDetailsScreenProState extends State<StockDetailsScreenPro> {
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) =>
          getIt<StockCubit>()
            ..getLastFiveAdjusted(widget.symbol),
        ),
        BlocProvider.value(value: getIt<FavouritesCubit>()),
      ],
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: Text(widget.symbol),
          actions: [
            BlocBuilder<FavouritesCubit, FavouritesState>(
              builder: (context, state) {
                final cubit = context.read<FavouritesCubit>();
                final isFav = cubit.isFavourite(widget.model.id);

                return IconButton(
                  onPressed: () {
                    if (isFav) {
                      cubit.remove(widget.model.id);
                      AppSnackbar.success(
                          context, AppStrings.removeFromFavourite);
                    } else {
                      cubit.addInFav(widget.model);
                      AppSnackbar.success(context, AppStrings.addFromFavourite);
                    }
                  },
                  icon: Icon(
                    isFav ? Icons.favorite : Icons.favorite_border,
                    color: isFav ? Colors.red : Colors.grey,
                  ),
                );
              },
            ),

          ],
        ),
        bottomNavigationBar: BlocBuilder<StockCubit, StockState>(
          builder: (context, state) {
            if (state is! StockSuccess) return const SizedBox();

            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  gradient: const LinearGradient(
                    colors: [Color(0xff16A34A), Color(0xff22C55E)],
                  ),
                ),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  onPressed: () => _showBuySheet(context),
                  child: Text(
                    AppStrings.investNow,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
        body: SingleChildScrollView(
          child: BlocBuilder<StockCubit, StockState>(
            builder: (context, state) {
              if (state is StockLoading || state is StockInitial) {
                return const Center(child: Padding(
                  padding: EdgeInsets.only(top: 50.0),
                  child: CircularProgressIndicator(),
                ));
              } else if (state is StockError) {
                return Center(child: Text(state.message));
              } else if (state is StockSuccess) {

                /// ================= API DATA =================
                final rawPrices = state.data.last5Prices;

                /// تنظيف البيانات
                final apiPrices = rawPrices
                    ?.where((e) => e != null && e > 0)
                    .map((e) => e.toDouble())
                    .toList();

                /// لو الـ API فاضي استخدم البيانات اللي في الـ model
                final List<double> prices;

                if (apiPrices != null && apiPrices.isNotEmpty) {
                  prices = apiPrices;
                } else {
                  prices = widget.model.price ?? [];
                }

                print("API Prices: $apiPrices");
                print("Model Prices: ${widget.model.price}");
                print("Final Prices: $prices");

                final years = ["2021", "2022", "2023", "2024", "2025"];

                return Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [

                      /// ================= CHART CARD =================
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(24),
                          gradient: LinearGradient(
                            colors: [Colors.white, Colors.grey.shade50],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.06),
                              blurRadius: 30,
                              offset: const Offset(0, 15),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [

                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [

                                    Text(
                                      "Market Trend",
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.grey.shade600,
                                      ),
                                    ),

                                    const SizedBox(height: 4),

                                    Text(
                                      prices.isNotEmpty
                                          ? "\$${prices.last.toStringAsFixed(
                                          2)}"
                                          : "\$0.00",
                                      style: const TextStyle(
                                        fontSize: 22,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.green,
                                      ),
                                    ),
                                  ],
                                ),

                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.green.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                  child: const Text(
                                    "LIVE",
                                    style: TextStyle(
                                      color: Colors.green,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 16),

                            SizedBox(
                              height: 200,
                              child: LineChart(
                                LineChartData(
                                  gridData: FlGridData(show: false),
                                  borderData: FlBorderData(show: false),
                                  titlesData: FlTitlesData(show: false),

                                  lineBarsData: [

                                    LineChartBarData(
                                      spots: List.generate(
                                        prices.length,
                                            (index) =>
                                            FlSpot(
                                              index.toDouble(),
                                              prices[index],
                                            ),
                                      ),

                                      isCurved: true,

                                      gradient: const LinearGradient(
                                        colors: [
                                          Color(0xff16A34A),
                                          Color(0xff22C55E),
                                        ],
                                      ),

                                      barWidth: 3,

                                      dotData: FlDotData(show: false),

                                      belowBarData: BarAreaData(
                                        show: true,

                                        gradient: LinearGradient(
                                          colors: [
                                            Colors.green.withOpacity(0.2),
                                            Colors.green.withOpacity(0.0),
                                          ],
                                          begin: Alignment.topCenter,
                                          end: Alignment.bottomCenter,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 25),

                      Text(
                        AppStrings.lastFivePrice,
                        style: AppTextStyles.medium18.copyWith(
                          fontSize: 20.sp,
                        ),
                      ),

                      const SizedBox(height: 10),

                      /// ================= HORIZONTAL LIST =================
                      SizedBox(
                        height: 140.h,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,

                          itemCount: prices.length,

                          separatorBuilder: (_, __) =>
                              SizedBox(width: 12.w),

                          itemBuilder: (context, index) {
                            final price = prices[index];

                            final prevPrice =
                            index == 0
                                ? price
                                : prices[index - 1];

                            final isUp = price >= prevPrice;

                            return Container(
                              width: 150.w,
                              padding: const EdgeInsets.all(14),

                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(22),
                                color: Colors.white,

                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.04),
                                    blurRadius: 10,
                                    offset: const Offset(0, 5),
                                  ),
                                ],
                              ),

                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,

                                mainAxisAlignment:
                                MainAxisAlignment.center,

                                children: [

                                  Text(
                                    years[index],
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  const Spacer(),

                                  Text(
                                    "\$${price.toStringAsFixed(2)}",

                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: isUp
                                          ? Colors.green
                                          : Colors.red,
                                    ),
                                  ),

                                  const SizedBox(height: 6),

                                  LinearProgressIndicator(
                                    value: isUp ? 0.8 : 0.4,

                                    backgroundColor:
                                    Colors.grey.shade100,

                                    color: isUp
                                        ? Colors.green
                                        : Colors.red,

                                    minHeight: 4,
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),

                      const SizedBox(height: 25),

                      /// ================= DAILY TIME SERIES =================
                      BlocProvider(
                        create: (_) =>
                        getIt<TimeSeriesDailyCubit>()
                          ..getTimeSeriesDaily(
                            widget.symbol,
                            "CHAKUD5S8V26Y089",
                            "TIME_SERIES_DAILY",
                          ),

                        child: const TimeSeriesDailyScreen(),
                      ),
                    ],
                  ),
                );
              }
              return const SizedBox();
            },
          ),
        ),
      ),
    );
  }

  void _showBuySheet(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    final quantityController = TextEditingController();
    final orderStockNameController = TextEditingController(text: widget.symbol);
    final orderStockPrice = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            top: 20,
            bottom: MediaQuery
                .of(context)
                .viewInsets
                .bottom + 20,
          ),
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Invest in ${widget.symbol}",
                  style: AppTextStyles.regular20.copyWith(
                      fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),
                TextFormField(
                  controller: orderStockNameController,
                  enabled: false,
                  decoration: InputDecoration(
                    labelText: "Name",
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.r)),
                  ),
                ),
                SizedBox(height: 10.h),
                TextFormField(
                  controller: orderStockPrice,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "Price",
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  validator: (value) =>
                  (value == null || double.tryParse(value) == null)
                      ? "Invalid price"
                      : null,
                ),
                SizedBox(height: 10.h),
                TextFormField(
                  controller: quantityController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "Quantity",
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  validator: (value) =>
                  (value == null || int.tryParse(value) == null)
                      ? "Invalid quantity"
                      : null,
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      if (!formKey.currentState!.validate()) return;
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              StockPaymentScreen(
                                orderStockName: orderStockNameController.text,
                                orderStockPrice: double.parse(
                                    orderStockPrice.text),
                                orderQuantity: int.parse(
                                    quantityController.text),
                              ),
                        ),
                      );
                    },
                    child: Text("Confirm", style: AppTextStyles.regular24),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}