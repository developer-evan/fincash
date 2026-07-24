import 'package:flutter/material.dart';

/// Nova-inspired flat dark palette — single source of truth for all colors.
abstract final class AppColors {
  // ── Brand ──
  static const Color primary = Color(0xFFA3E635);
  static const Color primaryMuted = Color(0xFF3D4F1F);

  // ── Surfaces ──
  static const Color background = Color(0xFF0B0E11);
  static const Color surface = Color(0xFF161B22);
  static const Color surfaceVariant = Color(0xFF1E2329);

  // ── Text ──
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFF94A3B8);
  static const Color textOnPrimary = Color(0xFF0B0E11);

  // ── Semantic ──
  static const Color income = Color(0xFFA3E635);
  static const Color expense = Color(0xFFF87171);
  static const Color warning = Color(0xFFFBBF24);

  static const Color incomeSurface = Color(0xFF1A2412);
  static const Color expenseSurface = Color(0xFF241818);

  // ── Structure ──
  static const Color border = Color(0xFF2A2F36);
  static const Color divider = Color(0xFF1E2329);
  static const Color inactive = Color(0xFF2A2F36);

  // ── Overlay (flat scrim only — no blur/shadow) ──
  static const Color scrim = Color(0xCC0B0E11);
}
