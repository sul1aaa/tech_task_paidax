import 'package:flutter/material.dart';
import '../models/stock_model.dart';

class StockInfoTable extends StatelessWidget {
  final StockModel stock;

  const StockInfoTable({super.key, required this.stock});

  @override
  Widget build(BuildContext context) {
    final rows = [
      {'label': 'Category', 'value': stock.category},
      {'label': 'Fund Family', 'value': stock.fundFamily},
      {'label': 'Net Assets', 'value': stock.netAssets},
      {'label': 'YTD Daily Total Return', 'value': stock.ytdReturn},
      {'label': 'Yield', 'value': stock.yieldVal},
      {'label': 'Legal Type', 'value': stock.legalType},
    ];

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        color: const Color(0xffFCFCFC),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(26),
            offset: const Offset(0, 2),
            blurRadius: 4,
            spreadRadius: 0,
          ),
        ],
      ),
      child: Column(
        children: [
          ...List.generate(rows.length, (idx) {
            return Column(
              children: [
                SizedBox(
                  width: double.infinity,
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(12, 16, 12, 0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              rows[idx]['label']!,
                              style: const TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 10,
                                fontWeight: FontWeight.w500,
                                height: 13.5 / 10,
                                letterSpacing: 0.5,
                                color: Color(0xff7E7E7E),
                              ),
                            ),
                            Text(
                              rows[idx]['value']!,
                              textAlign: TextAlign.right,
                              style: const TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                                height: 13.5 / 10,
                                letterSpacing: 0.5,
                                color: Color(0xff4C4C4C),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Divider(
                        height: 1,
                        thickness: 1,
                        color: Colors.grey.shade100,
                        indent: 12,
                        endIndent: 12,
                      ),
                    ],
                  ),
                ),
              ],
            );
          }),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
