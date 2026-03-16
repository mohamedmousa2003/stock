import '../../../../core/utils/app_image_svg.dart';

class PredictModel {

  final String symbol;
  final String image;
  final String subString;
  final List<double>? price;

  PredictModel({required this.symbol, required this.subString, required this.price,required this.image});

}

List<PredictModel> predict =[
  PredictModel(image:AppImageSvg.appleSvg,symbol: "AAPL",subString: "Apple Inc.",price:  []),
  PredictModel(image: AppImageSvg.teslaSvg,symbol: "TSLA",subString:  "Tesla Inc.", price:[]),
  PredictModel(image: AppImageSvg.googleSvg,symbol: "GOOG", subString: "Alphabet Inc.", price:[]),
  PredictModel(image: AppImageSvg.microsoftSvg,symbol: "MSFT",subString: "Microsoft Corp.", price:[]),
  PredictModel(image: AppImageSvg.amazonSvg,symbol: "AMZN", subString: "Amazon Inc.", price:[]),
];