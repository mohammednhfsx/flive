import 'package:flive/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class HomeHeader extends StatelessWidget {
  final VoidCallback? onSearchTap;

  const HomeHeader({super.key, this.onSearchTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            height: 50,
            child: Image.asset(
              "assets/images/ChatGPT Image Jul 3, 2026, 04_50_17 PM.png",
            ),
          ),

          const SizedBox(width: 12),
          Expanded(
            child: RichText(
              textAlign: TextAlign.start,
              text: TextSpan(
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
                children: [
                  const TextSpan(text: 'Flive'),

                  TextSpan(
                    text: ' Score',
                    style: TextStyle(color: AppColors.primaryGreen),
                  ),
                ],
              ),
            ),
          ),
          Material(
            color: Colors.white,
            elevation: 2,
            shape: const CircleBorder(),
            child: SizedBox(
              width: 38,
              height: 38,
              child: IconButton(
                padding: EdgeInsets.zero,
                icon: const Icon(
                  Icons.search,
                  size: 20,
                  color: AppColors.primaryGreen,
                ),
                onPressed: onSearchTap,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
