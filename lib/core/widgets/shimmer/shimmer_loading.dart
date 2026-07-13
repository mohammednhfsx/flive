import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../../theme/app_colors.dart';

class ShimmerLoading extends StatelessWidget {
  const ShimmerLoading({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Shimmer.fromColors(
      baseColor: isDark ? AppColors.darkCard : AppColors.lightDivider,
      highlightColor: isDark ? AppColors.darkDivider : Colors.white,
      period: const Duration(milliseconds: 1200),
      child: child,
    );
  }
}

class ShimmerBox extends StatelessWidget {
  const ShimmerBox({
    super.key,
    required this.width,
    required this.height,
    this.borderRadius = 8,
  });

  final double width;
  final double height;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    return ShimmerLoading(
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
    );
  }
}

class MatchCardShimmer extends StatelessWidget {
  const MatchCardShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: ShimmerLoading(
        child: Container(
          height: 72,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}

class NewsCardShimmer extends StatelessWidget {
  const NewsCardShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ShimmerLoading(
        child: Container(
          height: 200,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}

class ListShimmer extends StatelessWidget {
  const ListShimmer({super.key, this.itemCount = 5, this.itemHeight = 72});

  final int itemCount;
  final double itemHeight;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: itemCount,
      itemBuilder: (_, _) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        child: ShimmerLoading(
          child: Container(
            height: itemHeight,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
    );
  }
}

//=====================================
//HomeHeaderShimmer
//====================================
class HomeHeaderShimmer extends StatelessWidget {
  const HomeHeaderShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(10),
      child: Row(
        children: [
          // Logo
          ShimmerBox(width: 60, height: 60, borderRadius: 12),

          SizedBox(width: 12),

          // Title
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ShimmerBox(width: 120, height: 16, borderRadius: 6),
                SizedBox(height: 8),
                ShimmerBox(width: 80, height: 12, borderRadius: 6),
              ],
            ),
          ),

          SizedBox(width: 12),

          // Search Button
          ShimmerBox(width: 38, height: 38, borderRadius: 19),
        ],
      ),
    );
  }
}

class LeagueChipShimmer extends StatelessWidget {
  const LeagueChipShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40, //
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: 6,
        separatorBuilder: (_, _) => const SizedBox(width: 10),
        itemBuilder: (_, _) =>
            const ShimmerBox(width: 110, height: 42, borderRadius: 30),
      ),
    );
  }
}

class MatchCardSliderShimmer extends StatelessWidget {
  const MatchCardSliderShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 230,
      child: PageView.builder(
        controller: PageController(viewportFraction: .82),
        itemCount: 3,
        itemBuilder: (_, _) {
          return const Padding(
            padding: EdgeInsets.symmetric(horizontal: 8),
            child: MatchCardShimmer(),
          );
        },
      ),
    );
  }
}





class MatchTileShimmer extends StatelessWidget {
  const MatchTileShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 6,
      ),
      child: ShimmerLoading(
        child: Container(
          height: 82,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Row(
            children: [
              // Home Team
              Expanded(
                flex: 4,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: const [
                    ShimmerBox(
                      width: 70,
                      height: 14,
                    ),
                    SizedBox(width: 8),
                    ShimmerBox(
                      width: 36,
                      height: 36,
                      borderRadius: 18,
                    ),
                  ],
                ),
              ),

              // Center Score
              Expanded(
                flex: 3,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    ShimmerBox(
                      width: 50,
                      height: 18,
                    ),
                    SizedBox(height: 6),
                    ShimmerBox(
                      width: 30,
                      height: 10,
                    ),
                  ],
                ),
              ),

              // Away Team
              Expanded(
                flex: 4,
                child: Row(
                  children: const [
                    ShimmerBox(
                      width: 36,
                      height: 36,
                      borderRadius: 18,
                    ),
                    SizedBox(width: 8),
                    ShimmerBox(
                      width: 70,
                      height: 14,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MatchTileListShimmer extends StatelessWidget {
  const MatchTileListShimmer({
    super.key,
    this.itemCount = 8,
  });

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: itemCount,
      itemBuilder: (_, _) => const MatchTileShimmer(),
    );
  }
}