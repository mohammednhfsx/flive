import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../constants/app_constants.dart';
import '../theme/app_colors.dart';

class TeamLogo extends StatelessWidget {
  const TeamLogo({
    super.key,
    required this.logoUrl,
    this.size = AppConstants.teamLogoSize,
    this.heroTag,
  });

  final String logoUrl;
  final double size;
  final String? heroTag;

  Widget _buildImage() {
    return CachedNetworkImage(
      imageUrl: logoUrl,
      width: size,
      height: size,
      fit: BoxFit.contain,
      placeholder: (_, _) => _placeholder(),
      errorWidget: (_, _, _) => _placeholder(),
    );
  }

  Widget _placeholder() {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.lightDivider,
        shape: BoxShape.circle,
      ),
      child: Icon(Icons.sports_soccer, size: size * 0.5, color: Colors.grey),
    );
  }

  @override
  Widget build(BuildContext context) {
    // مهم: لا تمرّر heroTag إذا كان هذا الـ TeamLogo
    // يُستخدم بداخل widget آخر ملفوف بـ Hero (مثل MatchCard)،
    // لأن ذلك ينتج "Hero widget cannot be the descendant of another Hero widget".
    // استخدم heroTag فقط عندما تكون TeamLogo هي العنصر الذي تريد
    // تحريكه بنفسه بين شاشتين (بدون Hero خارجي يحيط بها).
    if (heroTag != null) {
      return Hero(tag: heroTag!, child: _buildImage());
    }
    return _buildImage();
  }
}

class LeagueLogo extends StatelessWidget {
  const LeagueLogo({
    super.key,
    required this.logoUrl,
    this.size = 24,
  });

  final String logoUrl;
  final double size;

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: logoUrl,
      width: size,
      height: size,
      fit: BoxFit.contain,
      placeholder: (_, _) => Container(
        width: size,
        height: size,
        color: Colors.grey.shade300,
      ),
      errorWidget: (_, _, _) => Icon(Icons.emoji_events, size: size),
    );
  }
}

class PlayerPhoto extends StatelessWidget {
  const PlayerPhoto({
    super.key,
    required this.photoUrl,
    this.size = 48,
    this.heroTag,
  });

  final String photoUrl;
  final double size;
  final String? heroTag;

  @override
  Widget build(BuildContext context) {
    final image = ClipRRect(
      borderRadius: BorderRadius.circular(size / 2),
      child: CachedNetworkImage(
        imageUrl: photoUrl,
        width: size,
        height: size,
        fit: BoxFit.cover,
        placeholder: (_, _) => Container(
          width: size,
          height: size,
          color: Colors.grey.shade300,
        ),
        errorWidget: (_, _, _) => Container(
          width: size,
          height: size,
          color: Colors.grey.shade300,
          child: Icon(Icons.person, size: size * 0.6),
        ),
      ),
    );

    if (heroTag != null) {
      return Hero(tag: heroTag!, child: image);
    }
    return image;
  }
}