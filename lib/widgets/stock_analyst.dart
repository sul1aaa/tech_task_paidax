import 'package:flutter/material.dart';
import '../models/stock_model.dart';

class StockAnalyst extends StatelessWidget {
  final AnalystRating analysts;

  const StockAnalyst({super.key, required this.analysts});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 36),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'ANALYST RATING',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  height: 16 / 12,
                  letterSpacing: 1.2,
                  color: Color(0xff707174),
                ),
              ),
              Text(
                '${analysts.total} Analysts',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  height: 16 / 12,
                  color: Color(0xff1754CF),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Row(
              children: [
                Expanded(
                  flex: analysts.buy,
                  child: Container(height: 12, color: Color(0xff10B981)),
                ),
                Expanded(
                  flex: analysts.hold,
                  child: Container(height: 12, color: Color(0xffF59E0B)),
                ),
                Expanded(
                  flex: analysts.sell,
                  child: Container(height: 12, color: Color(0xffEF4444)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _LegendItem(
                color: Color(0xff10B981),
                label: '${analysts.buy}% BUY',
              ),
              Spacer(),
              _LegendItem(
                color: Color(0xffF59E0B),
                label: '${analysts.hold}% HOLD',
              ),
              Spacer(),
              _LegendItem(
                color: Color(0xffEF4444),
                label: '${analysts.sell}% SELL',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final String label;

  const _LegendItem({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: 10,
            fontWeight: FontWeight.w700,
            height: 15 / 10,
            letterSpacing: 0.12,
            color: Color(0xff707174),
          ),
        ),
      ],
    );
  }
}
