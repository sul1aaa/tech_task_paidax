import 'package:flutter/material.dart';

class StockGiftCard extends StatelessWidget {
  const StockGiftCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.fromLTRB(6, 21, 6, 12),
      decoration: BoxDecoration(
        color: const Color(0xffEDF4FF),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xffBFD7FF), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Flexible(
                child: Text(
                  'Одна акция — и ваш подарок запомнится навсегда.',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    height: 1.5,
                    letterSpacing: -0.1,
                    color: Colors.black,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Image.asset('assets/images/Container.png', width: 40, height: 40),
              SizedBox(width: 15),
            ],
          ),
          const SizedBox(height: 10),
          const Text(
            'Дарите то, что остается ценным — акции для родных и близких.',
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 10,
              fontWeight: FontWeight.w400,
              color: Color(0xff6B7280),
              height: 1.5,
              letterSpacing: -0.1,
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 28,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xff1A73E8),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Подарить',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
