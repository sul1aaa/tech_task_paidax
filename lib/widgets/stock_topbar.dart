import 'package:flutter/material.dart';

class StockTopBar extends StatelessWidget implements PreferredSizeWidget {
  final String ticker;

  const StockTopBar({super.key, required this.ticker});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: GestureDetector(
        onTap: () {},
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: SizedBox(
            height: 24,
            width: 24,
            child: Image.asset('assets/images/Back.png', fit: BoxFit.contain),
          ),
        ),
      ),
      title: Text(
        ticker,
        style: const TextStyle(
          color: Colors.black,
          fontWeight: FontWeight.w600,
          fontFamily: 'Inter',
          fontSize: 18,
        ),
      ),
      centerTitle: false,
      actions: [
        GestureDetector(
          onTap: () {},
          child: Padding(
            padding: const EdgeInsets.all(6),
            child: Image.asset(
              'assets/images/Vector.png',
              width: 24,
              height: 24,
            ),
          ),
        ),
        GestureDetector(
          onTap: () {},
          child: Padding(
            padding: const EdgeInsets.all(6),
            child: Image.asset(
              'assets/images/notification.png',
              width: 24,
              height: 24,
            ),
          ),
        ),
        const SizedBox(width: 18),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
