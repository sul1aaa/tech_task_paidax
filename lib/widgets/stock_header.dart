import 'package:flutter/material.dart';
import '../models/stock_model.dart';

class StockHeader extends StatelessWidget {
  final StockModel stock;

  const StockHeader({super.key, required this.stock});

  @override
  Widget build(BuildContext context) {
    final isPositive = stock.change >= 0;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              SizedBox(
                width: 64,
                height: 64,
                child: Center(
                  child: Image.asset('assets/images/Container.png'),
                ),
              ),
              const SizedBox(width: 12),
              Text(
                stock.name,
                style: const TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  height: 27.5 / 22,
                  letterSpacing: -0.81,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            '\$${stock.price.toStringAsFixed(2)}',
            style: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 32,
              fontWeight: FontWeight.w800,
              height: 40 / 32,
              letterSpacing: -0.63,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Text(
                '${isPositive ? '+' : ''}\$${stock.change.toStringAsFixed(2)} (${stock.changePct.toStringAsFixed(2)}%) ',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.15,
                  height: 20 / 14,
                  color: isPositive ? Color(0xff10B981) : Colors.red,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'Today',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  height: 16 / 12,
                  color: Color(0xff99A1AF),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              if (stock.shariah)
                _Badge(
                  label: 'SHARIAH COMPLIANT',
                  icon: 'Icon',
                  color: Color(0xff10B981),
                ),
              const SizedBox(width: 16),
              if (stock.marketOpen)
                _Badge(
                  label: 'MARKET OPEN',
                  icon: 'Icon2',
                  color: Color(0xff1754CF),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final String label;
  final String icon;
  final Color color;

  const _Badge({required this.label, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        border: Border.all(color: color.withAlpha(20)),
        borderRadius: BorderRadius.circular(20),
        color: color.withAlpha(10),
      ),
      child: Row(
        children: [
          Image.asset(
            'assets/images/$icon.png',
            width: 14,
            height: 14,
            color: color,
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 10,
              letterSpacing: 0.62,
              height: 15 / 10,
              color: color,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
