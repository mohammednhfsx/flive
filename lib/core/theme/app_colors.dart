import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // ===== PRIMARY COLORS =====
  static const Color primaryGreen = Color.fromARGB(255, 147, 218, 60);
  static const Color primaryGreenDark = Color(0xFF388E3C);

  // ===== ACCENT COLORS =====
  static const Color accentRed = Color(0xFFE53935);

  // ===== STATUS COLORS =====
  static const Color liveRed    = Color(0xFFD9304A);
  static const Color winGreen   = Color(0xFF43A047);
  static const Color drawYellow = Color(0xFFFFA726);
  static const Color lossRed    = Color(0xFFE53935); // = accentRed

  // ===== LIGHT MODE =====
  static const Color lightBackground    = Color(0xffF6F6F6);
  static const Color lightSurface       = Color(0xFFF5F5F5);
  static const Color lightCard          = Color(0xFFFAFAFA);
  static const Color lightTextPrimary   = Color(0xFF1C1A28);
  static const Color lightTextSecondary = Color(0xFF9893A6);
  static const Color lightDivider       = Color(0xFFECE9F3);

  // ===== DARK MODE =====
  static const Color darkBackground    = Color(0xFF121212);
  static const Color darkSurface       = Color(0xFF1E1E1E);
  static const Color darkCard          = Color(0xFF2A2A2A);
  static const Color darkTextPrimary   = Color(0xFFF5F5F5);
  static const Color darkTextSecondary = Color(0xFF9E9E9E);
  static const Color darkDivider       = Color(0xFF3D3850);

  // ===== HOME SCREEN - LIGHT MODE =====
  static const Color homeLight_Purple            = Color(0xFF7B3FE4);
  static const Color homeLight_PurpleLight       = Color(0xFFF4F2F9);
  static const Color homeLight_PurpleText        = Color(0xFF6B6680);
  static const Color homeLight_TextPrimary       = Color(0xFF1C1A28);
  static const Color homeLight_TextSecondary     = Color(0xFF9893A6);
  static const Color homeLight_Border            = Color(0xFFECE9F3);
  static const Color homeLight_LiveRed           = Color(0xFFD9304A);
  static const Color homeLight_LiveRedBg         = Color(0xFFFCEBEB);
  static const Color homeLight_CardGradientStart = Color(0xFF3A6FA8);
  static const Color homeLight_CardGradientMid   = Color(0xFF5B4A8F);
  static const Color homeLight_CardGradientEnd   = Color(0xFFA8384A);

  // ===== HOME SCREEN - DARK MODE =====
  static const Color homeDark_Purple            = Color(0xFF9D5FFF);
  static const Color homeDark_PurpleLight       = Color(0xFF2A2240);
  static const Color homeDark_PurpleText        = Color(0xFFB8B0C8);
  static const Color homeDark_TextPrimary       = Color(0xFFF5F2FF);
  static const Color homeDark_TextSecondary     = Color(0xFF9893A6);
  static const Color homeDark_Border            = Color(0xFF3D3850);
  static const Color homeDark_LiveRed           = Color(0xFFE84C63);
  static const Color homeDark_LiveRedBg         = Color(0xFF4A2630);
  static const Color homeDark_CardGradientStart = Color(0xFF4A7FD9);
  static const Color homeDark_CardGradientMid   = Color(0xFF7B6AAE);
  static const Color homeDark_CardGradientEnd   = Color(0xFFD85C6D);
}