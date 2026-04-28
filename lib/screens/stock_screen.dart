// lib/screens/stock_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tech_task/blocs/bloc/stock_bloc.dart';
import 'package:tech_task/blocs/bloc/stock_event.dart';
import 'package:tech_task/blocs/bloc/stock_state.dart';
import 'package:tech_task/widgets/stock_gift_card.dart';
import '../models/stock_model.dart';
import '../services/stock_service.dart';
import '../widgets/stock_topbar.dart';
import '../widgets/stock_header.dart';
import '../widgets/stock_chart.dart';
import '../widgets/stock_info_table.dart';
import '../widgets/stock_analyst.dart';
import '../widgets/stock_dividend.dart';

class StockScreen extends StatelessWidget {
  final String ticker;

  const StockScreen({super.key, required this.ticker});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => StockBloc(StockService())..add(LoadStock(ticker)),
      child: const _StockView(),
    );
  }
}

class _StockView extends StatelessWidget {
  const _StockView();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StockBloc, StockState>(
      builder: (context, state) {
        if (state is StockInitial || state is StockLoading) {
          return Scaffold(
            appBar: AppBar(backgroundColor: Colors.white),
            body: const Center(child: CircularProgressIndicator()),
          );
        }

        if (state is StockError) {
          return Scaffold(body: Center(child: Text('Error: ${state.message}')));
        }

        final stock = (state as StockLoaded).stock;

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
                _AboutSection(stock: stock),
                const SizedBox(height: 24),
                StockAnalyst(analysts: stock.analysts),
                const SizedBox(height: 24),
                StockDividend(dividend: stock.dividend),
                const SizedBox(height: 24),
                const StockGiftCard(),
                const SizedBox(height: 16),
                _BuyButton(),
                const SizedBox(height: 38),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _AboutSection extends StatelessWidget {
  final StockModel stock;

  const _AboutSection({required this.stock});

  @override
  Widget build(BuildContext context) {
    return Padding(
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
    );
  }
}

class _BuyButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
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
    );
  }
}
