import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/stock_model.dart';

class StockService {
  Future<StockModel> fetchStock(String ticker) async {
    final url = Uri.parse(
      'https://69ef6af5112e1b968e2489e0.mockapi.io/api/articles',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List data = json.decode(response.body);

      // find stock by ticker
      final stockJson = data.firstWhere((item) => item['ticker'] == ticker);

      return _mapToModel(stockJson);
    } else {
      throw Exception('Failed to load stock');
    }
  }

  StockModel _mapToModel(Map<String, dynamic> json) {
    return StockModel(
      ticker: json['ticker'],
      name: json['name'],
      price: (json['price'] as num).toDouble(),
      change: (json['change'] as num).toDouble(),
      changePct: (json['changePct'] as num).toDouble(),
      shariah: json['shariah'],
      marketOpen: json['marketOpen'],
      category: json['category'],
      fundFamily: json['fundFamily'],
      netAssets: json['netAssets'],
      ytdReturn: json['ytdReturn'],
      yieldVal: json['yieldVal'],
      legalType: json['legalType'],
      about: json['about'],
      analysts: AnalystRating(
        buy: json['analystsBuy'],
        hold: json['analystsHold'],
        sell: json['analystsSell'],
        total: json['analystsTotal'],
      ),
      dividend: Dividend(
        nextPayment: json['dividendNextPayment'],
        buyDeadline: json['dividendBuyDeadline'],
      ),
      chartData: (json['chartData'] as String)
          .split(',')
          .map((e) => double.parse(e))
          .toList(),
    );
  }
}
