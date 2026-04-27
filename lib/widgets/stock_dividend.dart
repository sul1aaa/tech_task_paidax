import 'package:flutter/material.dart';
import '../models/stock_model.dart';

class StockDividend extends StatelessWidget {
  final Dividend dividend;

  const StockDividend({super.key, required this.dividend});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xffE1E9F8)),
        borderRadius: BorderRadius.circular(12),
        color: const Color(0xffF8FAFD),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'DIVIDEND CALENDAR',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 12,
                        height: 16 / 12,
                        color: Color(0xff1754CF),
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'NEXT PAYMENT',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 10,
                                height: 15 / 10,
                                color: Color(0xff99A1AF),
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.12,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              dividend.nextPayment,
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 16,
                                height: 24 / 16,
                                color: Colors.black,
                                fontWeight: FontWeight.w700,
                                letterSpacing: -0.31,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(width: 32),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'BUY DEADLINE',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 10,
                                height: 15 / 10,
                                color: Color(0xff99A1AF),
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.12,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              dividend.buyDeadline,
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 16,
                                height: 24 / 16,
                                color: Color(0xffEF4444),
                                fontWeight: FontWeight.w700,
                                letterSpacing: -0.31,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Image.asset('assets/images/cal.png', width: 64, height: 64),
            ],
          ),
          const SizedBox(height: 16),
          Divider(height: 1, thickness: 1, color: Colors.grey.shade200),
          const SizedBox(height: 8),
          Row(
            children: [
              SizedBox(
                width: 16,
                height: 16,
                child: Image.asset('assets/images/icona.png'),
              ),
              const SizedBox(width: 8),
              const Text(
                'Hold before ex-div date to qualify.',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 12,
                  height: 16 / 12,
                  color: Color(0xff6A7282),
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
