class CompetitionFormatter {
  static String format({
    required String leagueName,
    String? round,
  }) {
    final name = leagueName.toLowerCase();
    final roundName = round ?? "";

    // مباريات ودية
    if (name.contains("friend")) {
      return "مباريات ودية";
    }

    // كأس العالم
    if (name.contains("world cup")) {
      return "كأس العالم - ${translateRound(roundName)}";
    }

    // دوري الأبطال
    if (name.contains("champions")) {
      return "دوري أبطال أوروبا - ${translateRound(roundName)}";
    }

    return translateRound(roundName);
  }

  static String translateRound(String round) {
    switch (round) {
      case "Group Stage":
        return "دور المجموعات";

      case "Round of 16":
        return "دور الـ16";

      case "Round of 32":
        return "دور الـ32";

      case "Quarter-finals":
        return "ربع النهائي";

      case "Semi-finals":
        return "نصف النهائي";

      case "Final":
        return "النهائي";

      case "3rd Place Final":
        return "مباراة المركز الثالث";

      default:
        return round;
    }
  }
}