class AnalystRating {
  final int buy;
  final int hold;
  final int sell;
  final int total;

  AnalystRating({
    required this.buy,
    required this.hold,
    required this.sell,
    required this.total,
  });
}

class Dividend {
  final String nextPayment;
  final String buyDeadline;

  Dividend({required this.nextPayment, required this.buyDeadline});
}

class StockModel {
  final String ticker;
  final String name;
  final double price;
  final double change;
  final double changePct;
  final bool shariah;
  final bool marketOpen;
  final String category;
  final String fundFamily;
  final String netAssets;
  final String ytdReturn;
  final String yieldVal;
  final String legalType;
  final String about;
  final AnalystRating analysts;
  final Dividend dividend;
  final List<double> chartData;

  StockModel({
    required this.ticker,
    required this.name,
    required this.price,
    required this.change,
    required this.changePct,
    required this.shariah,
    required this.marketOpen,
    required this.category,
    required this.fundFamily,
    required this.netAssets,
    required this.ytdReturn,
    required this.yieldVal,
    required this.legalType,
    required this.about,
    required this.analysts,
    required this.dividend,
    required this.chartData,
  });
}
