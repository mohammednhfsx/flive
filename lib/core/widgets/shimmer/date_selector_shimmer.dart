import 'package:flive/core/widgets/shimmer/shimmer_loading.dart';
import 'package:flutter/material.dart';

class DateSelectorShimmer extends StatelessWidget {
  const DateSelectorShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        scrollDirection: Axis.horizontal,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemCount: 7,
        itemBuilder: (_, index) {
          return ShimmerBox(
            width: index == 3 ? 75 : 90,
            height: 40,
            borderRadius: 20,
          );
        },
      ),
    );
  }
}