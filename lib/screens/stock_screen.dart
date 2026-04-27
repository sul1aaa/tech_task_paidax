import 'package:flutter/material.dart';
import 'package:tech_task/widgets/stock_gift_card.dart';
import '../models/stock_model.dart';
import '../services/stock_service.dart';
import '../widgets/stock_topbar.dart';
import '../widgets/stock_header.dart';
import '../widgets/stock_chart.dart';
import '../widgets/stock_info_table.dart';
import '../widgets/stock_analyst.dart';
import '../widgets/stock_dividend.dart';

class StockScreen extends StatefulWidget {
  final String ticker;

  const StockScreen({super.key, required this.ticker});

  @override
  State<StockScreen> createState() => _StockScreenState();
}

class _StockScreenState extends State<StockScreen> {
  final StockService _stockService = StockService();
  late Future<StockModel> _stockFuture;

  @override
  void initState() {
    super.initState();
    _stockFuture = _stockService.fetchStock(widget.ticker);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<StockModel>(
      future: _stockFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Scaffold(
            appBar: AppBar(backgroundColor: Colors.white),
            body: const Center(child: CircularProgressIndicator()),
          );
        }

        if (snapshot.hasError) {
          return Scaffold(
            body: Center(child: Text('Error: ${snapshot.error}')),
          );
        }

        final stock = snapshot.data!;

        return Scaffold(
          backgroundColor: Colors.white,
          appBar: StockTopBar(ticker: stock.ticker),
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                StockHeader(stock: stock),
                const SizedBox(height: 24),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: StockChart(chartData: stock.chartData),
                ),
                const SizedBox(height: 24),
                StockInfoTable(stock: stock),
                const SizedBox(height: 24),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'About company',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 17,
                          fontWeight: FontWeight.w500,
                          height: 16 / 17,
                          letterSpacing: 0,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${stock.about.substring(0, 80)}...',
                        style: const TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          height: 16 / 12,
                          letterSpacing: 0.5,
                          color: Colors.grey,
                        ),
                      ),
                      const Text(
                        'more',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          height: 16 / 12,
                          letterSpacing: 0.5,
                          color: Colors.blue,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                StockAnalyst(analysts: stock.analysts),
                const SizedBox(height: 24),
                StockDividend(dividend: stock.dividend),
                const SizedBox(height: 24),
                const StockGiftCard(),
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: SizedBox(
                    width: double.infinity,
                    height: 40,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xff1437F5),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Купить',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 38),
              ],
            ),
          ),
        );
      },
    );
  }
}
