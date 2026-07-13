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
          // SizedBox(
          //   height: 60,
          //   child: ClipRRect(borderRadius: BorderRadius.all(Radius.circular(30)),
          //     child: Image.asset(
          //       "assets/images/a.png",
          //     ),
          //   ),
          // ),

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
                  const TextSpan(text: 'Live'),

                  TextSpan(
                    text: ' Arena',
                    style: TextStyle(color: AppColors.homeDark_Purple),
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
                  color: AppColors.darkTextSecondary,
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
