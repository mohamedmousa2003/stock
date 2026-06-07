import '../../../../core/utils/app_image_svg.dart';

class PredictModel {
  final int id;
  final String symbol;
  final String image;
  final String subString;
  final List<double>? price;

  PredictModel({
    required this.symbol,
    required this.subString,
    required this.price,
    required this.image,
    required this.id,
  });
}

List<PredictModel> predict = [
  PredictModel(
    image: AppImageSvg.appleSvg,
    symbol: "AAPL",
    subString: "Apple Inc.",
    price: [182, 186, 191, 197, 203],
    id: 0,
  ),

  PredictModel(
    image: AppImageSvg.microsoftSvg,
    symbol: "MSFT",
    subString: "Microsoft Corp.",
    price: [412, 418, 425, 431, 438],
    id: 1,
  ),

  PredictModel(
    image: AppImageSvg.amazonSvg,
    symbol: "AMZN",
    subString: "Amazon Inc.",
    price: [168, 172, 176, 181, 185],
    id: 2,
  ),

  PredictModel(
    image: AppImageSvg.googleSvg,
    symbol: "GOOG",
    subString: "Alphabet Inc.",
    price: [151, 154, 158, 162, 167],
    id: 3,
  ),

  PredictModel(
    image: AppImageSvg.meta,
    symbol: "META",
    subString: "Meta Platforms Inc.",
    price: [472, 488, 501, 516, 532],
    id: 4,
  ),

  PredictModel(
    image: AppImageSvg.nvidia,
    symbol: "NVDA",
    subString: "NVIDIA Corp.",
    price: [820, 870, 920, 1010, 1095],
    id: 5,
  ),

  PredictModel(
    image: AppImageSvg.teslaSvg,
    symbol: "TSLA",
    subString: "Tesla Inc.",
    price: [172, 181, 176, 189, 201],
    id: 6,
  ),

  PredictModel(
    image: AppImageSvg.jpmorgan,
    symbol: "JPM",
    subString: "JPMorgan Chase",
    price: [181, 184, 188, 191, 196],
    id: 7,
  ),

  PredictModel(
    image: AppImageSvg.bank,
    symbol: "BAC",
    subString: "Bank of America",
    price: [33, 34, 35, 36, 37],
    id: 8,
  ),

  PredictModel(
    image: AppImageSvg.wells,
    symbol: "WFC",
    subString: "Wells Fargo",
    price: [52, 54, 55, 57, 58],
    id: 9,
  ),

  PredictModel(
    image: AppImageSvg.gs,
    symbol: "GS",
    subString: "Goldman Sachs",
    price: [381, 388, 394, 402, 415],
    id: 10,
  ),

  PredictModel(
    image: AppImageSvg.morganStanley,
    symbol: "MS",
    subString: "Morgan Stanley",
    price: [86, 89, 91, 94, 97],
    id: 11,
  ),

  PredictModel(
    image: AppImageSvg.cocaSvg,
    symbol: "KO",
    subString: "Coca Cola",
    price: [58, 59, 60, 61, 63],
    id: 12,
  ),

  PredictModel(
    image: AppImageSvg.pepsi,
    symbol: "PEP",
    subString: "PepsiCo",
    price: [168, 170, 172, 171, 175],
    id: 13,
  ),

  PredictModel(
    image: AppImageSvg.mcdonald,
    symbol: "MCD",
    subString: "McDonald's",
    price: [282, 286, 291, 296, 302],
    id: 14,
  ),

  PredictModel(
    image: AppImageSvg.costcoBrand,
    symbol: "COST",
    subString: "Costco Wholesale",
    price: [712, 728, 741, 755, 770],
    id: 15,
  ),

  PredictModel(
    image: AppImageSvg.walmart,
    symbol: "WMT",
    subString: "Walmart",
    price: [61, 63, 64, 66, 68],
    id: 16,
  ),

  PredictModel(
    image: AppImageSvg.merck,
    symbol: "MRK",
    subString: "Merck & Co.",
    price: [118, 116, 114, 117, 120],
    id: 23,
  ),

  PredictModel(
    image: AppImageSvg.advancedMicroDevices,
    symbol: "AMD",
    subString: "Advanced Micro Devices",
    price: [148, 152, 159, 166, 173],
    id: 24,
  ),

  PredictModel(
    image: AppImageSvg.palantir,
    symbol: "PLTR",
    subString: "Palantir Technologies",
    price: [22, 24, 27, 31, 36],
    id: 25,
  ),

  PredictModel(
    image: AppImageSvg.snowflake,
    symbol: "SNOW",
    subString: "Snowflake Inc.",
    price: [158, 162, 168, 174, 181],
    id: 26,
  ),

  PredictModel(
    image: AppImageSvg.crowdStrike,
    symbol: "CRWD",
    subString: "CrowdStrike",
    price: [286, 294, 308, 322, 337],
    id: 27,
  ),

  PredictModel(
    image: AppImageSvg.netflix,
    symbol: "NFLX",
    subString: "Netflix Inc.",
    price: [548, 561, 579, 593, 610],
    id: 28,
  ),

  PredictModel(
    image: AppImageSvg.disneyCompany,
    symbol: "DIS",
    subString: "Disney",
    price: [96, 98, 101, 104, 107],
    id: 29,
  ),

  PredictModel(
    image: AppImageSvg.uber,
    symbol: "UBER",
    subString: "Uber Technologies",
    price: [0, 100, 0, 100, 0],
    id: 30,
  ),

  PredictModel(
    image: AppImageSvg.paypal,
    symbol: "PYPL",
    subString: "PayPal Holdings",
    price: [58, 60, 0, 66, 69],
    id: 31,
  ),

  PredictModel(
    image: AppImageSvg.shopify,
    symbol: "SHOP",
    subString: "Shopify Inc.",
    price: [71, 75, 79, 84, 90],
    id: 32,
  ),
];
