import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/models/match_model.dart';
import '../../routes/app_routes.dart';
import '../theme/app_colors.dart';
import '../utils/date_formatter.dart';
import 'team_logo.dart';

/// FotMob-style match card with live indicator, scores, and team logos.
///
/// NOTE on Hero: هذه البطاقة لا تستخدم Hero animation للبطاقة نفسها.
/// السبب:
/// 1) MatchDetailView لا يحتوي على Hero بنفس الـ tag ('match_${id}') أصلاً،
///    فهو لم يكن يضيف أي انتقال بصري فعلي.
/// 2) التطبيق يستخدم IndexedStack في MainView، أي أن كل الصفحات (Home,
///    Leagues, Favorites, Team, League...) تبقى مبنية في الشجرة طوال الوقت.
///    فإذا ظهرت نفس المباراة في أكثر من صفحة واحدة في أي لحظة (حتى لو
///    المستخدم يشاهد تاباً واحداً فقط)، يتكرر الـ Hero tag ويسبب:
///    "There are multiple heroes that share the same tag within a subtree".
/// إزالة الـ Hero هنا تحل المشكلة جذرياً وبشكل دائم.
class MatchCard extends StatelessWidget {
  const MatchCard({
    super.key,
    required this.match,
    this.showLeague = false,
    this.compact = false,
  });

  final MatchModel match;
  final bool showLeague;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final locale = Get.locale?.languageCode ?? 'en';

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => Get.toNamed(
          AppRoutes.matchDetail,
          arguments: match.id,
        ),
        borderRadius: BorderRadius.circular(12),
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 3),
          padding: EdgeInsets.symmetric(
            horizontal: 12,
            vertical: compact ? 8 : 12,
          ),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkCard : AppColors.lightCard,
            borderRadius: BorderRadius.circular(12),
            border: match.isLive
                ? Border.all(
                    color: AppColors.liveRed.withValues(alpha: 0.3),
                    width: 1,
                  )
                : null,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (showLeague) ...[
                Row(
                  children: [
                    LeagueLogo(logoUrl: match.leagueLogo, size: 16),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        match.leagueName,
                        style: TextStyle(
                          fontSize: 11,
                          color: isDark
                              ? AppColors.darkTextSecondary
                              : AppColors.lightTextSecondary,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
              ],
              Row(
                children: [
                  // Home team
                  Expanded(
                    flex: 5,
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            match.homeTeamName,
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: compact ? 13 : 14,
                            ),
                            textAlign: TextAlign.end,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 8),
                        // ملاحظة: بدون heroTag هنا، حتى لا يتعارض الـ Hero
                        // الخاص بشعار الفريق مع أي استخدام آخر لنفس الفريق
                        // في صفحة أخرى مبنية بالتوازي بسبب IndexedStack.
                        TeamLogo(
                          logoUrl: match.homeTeamLogo,
                          size: compact ? 28 : 32,
                        ),
                      ],
                    ),
                  ),
                  // Score / Time
                  Expanded(
                    flex: 2,
                    child: _buildCenter(context, locale),
                  ),
                  // Away team
                  Expanded(
                    flex: 5,
                    child: Row(
                      children: [
                        TeamLogo(
                          logoUrl: match.awayTeamLogo,
                          size: compact ? 28 : 32,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            match.awayTeamName,
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: compact ? 13 : 14,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCenter(BuildContext context, String locale) {
    if (match.isLive) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            match.scoreDisplay,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: AppColors.liveRed,
            ),
          ),
          const SizedBox(height: 2),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: AppColors.liveRed,
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              "${match.minute}'",
              style: const TextStyle(
                color: Colors.white,
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      );
    }

    if (match.isFinished) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            match.scoreDisplay,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          Text(
            'full_time'.tr,
            style: TextStyle(
              fontSize: 10,
              color: Theme.of(context).hintColor,
            ),
          ),
        ],
      );
    }

    return Text(
      DateFormatter.formatMatchTime(match.kickOff, locale: locale),
      style: TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: 14,
        color: Theme.of(context).hintColor,
      ),
      textAlign: TextAlign.center,
    );
  }
}

/// League-grouped match section with header.
class LeagueMatchSection extends StatelessWidget {
  const LeagueMatchSection({
    super.key,
    required this.leagueName,
    required this.leagueLogo,
    required this.matches,
    this.leagueId,
  });

  final String leagueName;
  final String leagueLogo;
  final List<MatchModel> matches;
  final String? leagueId;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          onTap: leagueId != null
              ? () => Get.toNamed(AppRoutes.league, arguments: leagueId)
              : null,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: Row(
              children: [
                LeagueLogo(logoUrl: leagueLogo, size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    leagueName,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (leagueId != null)
                  Icon(Icons.chevron_right, size: 20, color: Colors.grey.shade500),
              ],
            ),
          ),
        ),
        ...matches.map((m) => MatchCard(match: m)),
        const SizedBox(height: 4),
      ],
    );
  }
}