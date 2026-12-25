// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pulseboard_client/pulseboard_client.dart';

/// Semantic design tokens for PulseBoard's Dark Hero + Floating White Bento UI.
class PulseColors {
  PulseColors._();

  // Dark Hero Obsidian-to-Emerald gradient stops.
  static const Color heroStart = Color(0xFF030D0B);
  static const Color heroMid = Color(0xFF07241D);
  static const Color heroEnd = Color(0xFF0C3B2F);
  static const Color heroSurface = Color(0x14FFFFFF); // 8% white glass
  static const Color heroBorder = Color(0x24FFFFFF); // 14% white hairline
  static const Color heroInkMuted = Color(0xB3ECFDF5); // crisp translucent mint

  // Light page canvas + floating white bento surfaces.
  static const Color canvas = Color(0xFFF4F6F8);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceSubtle = Color(0xFFF1F4F6);
  static const Color surfaceMuted = Color(0xFFF8FAFB);
  static const Color border = Color(0xFFE5E9EC);
  static const Color borderStrong = Color(0xFFCBD5E1);

  static const Color ink = Color(0xFF0F172A);
  static const Color inkSecondary = Color(0xFF475569);
  static const Color inkMuted = Color(0xFF64748B);

  // Severity — disciplined, high-contrast status accents.
  static const Color sev3 = Color(0xFF64748B);
  static const Color sev3Accent = Color(0xFFF59E0B);
  static const Color sev3Text = Color(0xFFB45309);
  static const Color sev3Bg = Color(0xFFFFFBEB);
  static const Color sev3Border = Color(0xFFFDE68A);

  static const Color sev2 = Color(0xFFEA580C);
  static const Color sev2Text = Color(0xFFC2410C);
  static const Color sev2Bg = Color(0xFFFFF7ED);
  static const Color sev2Border = Color(0xFFFDBA74);

  static const Color sev1 = Color(0xFFDC2626);
  static const Color sev1Text = Color(0xFFB91C1C);
  static const Color sev1Bg = Color(0xFFFEF2F2);
  static const Color sev1Border = Color(0xFFFCA5A5);

  // All Clear / Completed — emerald.
  static const Color clearBright = Color(0xFF10B981);
  static const Color clear = Color(0xFF059669);
  static const Color clearText = Color(0xFF047857);
  static const Color clearBg = Color(0xFFECFDF5);
  static const Color clearBorder = Color(0xFF6EE7B7);

  // Presence / Ownership accents.
  static const Color investigating = Color(0xFF2563EB);
  static const Color investigatingBg = Color(0xFFEFF6FF);
  static const Color investigatingBorder = Color(0xFFBFDBFE);

  static const Color deploying = Color(0xFFF59E0B);
  static const Color deployingBg = Color(0xFFFFFBEB);
  static const Color deployingBorder = Color(0xFFFDE68A);

  static const LinearGradient heroGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: <Color>[heroStart, heroMid, heroEnd],
    stops: <double>[0.0, 0.55, 1.0],
  );

  static List<BoxShadow> get bentoShadow => <BoxShadow>[
    BoxShadow(
      color: heroStart.withValues(alpha: 0.06),
      blurRadius: 24,
      offset: const Offset(0, 10),
    ),
    BoxShadow(
      color: heroStart.withValues(alpha: 0.03),
      blurRadius: 6,
      offset: const Offset(0, 2),
    ),
  ];

  static List<BoxShadow> get subtleShadow => <BoxShadow>[
    BoxShadow(
      color: heroStart.withValues(alpha: 0.04),
      blurRadius: 14,
      offset: const Offset(0, 4),
    ),
  ];
}

/// Visual palette bundle for a given [SeverityLevel].
class SeverityPalette {
  const SeverityPalette({
    required this.label,
    required this.shortDescription,
    required this.solid,
    required this.accent,
    required this.text,
    required this.background,
    required this.border,
    required this.segmentsFilled,
  });

  final String label;
  final String shortDescription;
  final Color solid;
  final Color accent;
  final Color text;
  final Color background;
  final Color border;
  final int segmentsFilled;
}

SeverityPalette severityPaletteFor(SeverityLevel level) => switch (level) {
  SeverityLevel.sev3 => const SeverityPalette(
    label: 'SEV-3',
    shortDescription: 'Minor impact',
    solid: PulseColors.sev3,
    accent: PulseColors.sev3Accent,
    text: PulseColors.sev3Text,
    background: PulseColors.sev3Bg,
    border: PulseColors.sev3Border,
    segmentsFilled: 1,
  ),
  SeverityLevel.sev2 => const SeverityPalette(
    label: 'SEV-2',
    shortDescription: 'Degraded service',
    solid: PulseColors.sev2,
    accent: PulseColors.sev2,
    text: PulseColors.sev2Text,
    background: PulseColors.sev2Bg,
    border: PulseColors.sev2Border,
    segmentsFilled: 2,
  ),
  SeverityLevel.sev1 => const SeverityPalette(
    label: 'SEV-1',
    shortDescription: 'Critical outage',
    solid: PulseColors.sev1,
    accent: PulseColors.sev1,
    text: PulseColors.sev1Text,
    background: PulseColors.sev1Bg,
    border: PulseColors.sev1Border,
    segmentsFilled: 3,
  ),
};

/// Visual palette bundle for a given [PresenceStatus].
class PresencePalette {
  const PresencePalette({
    required this.label,
    required this.dot,
    required this.background,
    required this.border,
    required this.text,
  });

  final String label;
  final Color dot;
  final Color background;
  final Color border;
  final Color text;
}

PresencePalette presencePaletteFor(PresenceStatus status) => switch (status) {
  PresenceStatus.investigating => const PresencePalette(
    label: 'Investigating',
    dot: PulseColors.investigating,
    background: PulseColors.investigatingBg,
    border: PulseColors.investigatingBorder,
    text: Color(0xFF1D4ED8),
  ),
  PresenceStatus.deployingFix => const PresencePalette(
    label: 'Deploying Fix',
    dot: PulseColors.deploying,
    background: PulseColors.deployingBg,
    border: PulseColors.deployingBorder,
    text: Color(0xFFB45309),
  ),
  PresenceStatus.allClear => const PresencePalette(
    label: 'All Clear',
    dot: PulseColors.clearBright,
    background: PulseColors.clearBg,
    border: PulseColors.clearBorder,
    text: PulseColors.clearText,
  ),
};

Color timelineDotColorFor(TimelineEventType type) => switch (type) {
  TimelineEventType.roomCreated => PulseColors.heroEnd,
  TimelineEventType.responderJoined => PulseColors.investigating,
  TimelineEventType.severityChanged => PulseColors.sev1,
  TimelineEventType.taskCreated => PulseColors.inkSecondary,
  TimelineEventType.taskClaimed => PulseColors.investigating,
  TimelineEventType.taskReleased => PulseColors.deploying,
  TimelineEventType.taskCompleted => PulseColors.clearBright,
  TimelineEventType.backupRequested => PulseColors.sev1,
  TimelineEventType.taskTransferred => PulseColors.investigating,
  TimelineEventType.staleLockReclaimed => PulseColors.sev3Accent,
  TimelineEventType.presenceChanged => PulseColors.deploying,
  TimelineEventType.allClear => PulseColors.clear,
};

String playbookLabelFor(PlaybookTemplate playbook) => switch (playbook) {
  PlaybookTemplate.databaseOutage => 'Database Outage',
  PlaybookTemplate.badDeployRollback => 'Bad Deploy / Rollback',
  PlaybookTemplate.eventOpsAvFailure => 'Event Ops / AV Failure',
};

String playbookSubtitleFor(PlaybookTemplate playbook) => switch (playbook) {
  PlaybookTemplate.databaseOutage =>
    'Pool check, slow queries, replica lag, failover prep',
  PlaybookTemplate.badDeployRollback =>
    'Canary metrics, rollback, health checks, smoke tests',
  PlaybookTemplate.eventOpsAvFailure =>
    'Backup mic, HDMI feed, local slides, stage lead notify',
};

ThemeData buildPulseBoardTheme() {
  final baseTextTheme = GoogleFonts.plusJakartaSansTextTheme();

  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: PulseColors.canvas,
    colorScheme: const ColorScheme.light(
      primary: PulseColors.heroEnd,
      onPrimary: Colors.white,
      secondary: PulseColors.clearBright,
      onSecondary: Colors.white,
      error: PulseColors.sev1,
      onError: Colors.white,
      surface: PulseColors.surface,
      onSurface: PulseColors.ink,
      outline: PulseColors.border,
    ),
    textTheme: baseTextTheme.apply(
      bodyColor: PulseColors.ink,
      displayColor: PulseColors.ink,
    ),
    dividerColor: PulseColors.border,
    cardTheme: CardThemeData(
      color: PulseColors.surface,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: PulseColors.border),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: PulseColors.surfaceMuted,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: PulseColors.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: PulseColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: PulseColors.heroEnd, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: PulseColors.sev1),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: PulseColors.sev1, width: 1.5),
      ),
      hintStyle: baseTextTheme.bodyMedium?.copyWith(
        color: PulseColors.inkMuted,
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: PulseColors.heroStart,
      contentTextStyle: baseTextTheme.bodyMedium?.copyWith(
        color: Colors.white,
        fontWeight: FontWeight.w500,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
  );
}

TextStyle monoStyle({
  double fontSize = 12,
  FontWeight fontWeight = FontWeight.w600,
  Color color = PulseColors.ink,
  double? letterSpacing,
}) {
  return GoogleFonts.jetBrainsMono(
    fontSize: fontSize,
    fontWeight: fontWeight,
    color: color,
    letterSpacing: letterSpacing,
  );
}

String formatClockTime(DateTime utcTime) {
  final local = utcTime.toLocal();
  final hh = local.hour.toString().padLeft(2, '0');
  final mm = local.minute.toString().padLeft(2, '0');
  final ss = local.second.toString().padLeft(2, '0');
  return '$hh:$mm:$ss';
}

String formatDurationCompact(int totalSeconds) {
  final safe = totalSeconds < 0 ? 0 : totalSeconds;
  final hours = safe ~/ 3600;
  final minutes = (safe % 3600) ~/ 60;
  final seconds = safe % 60;
  if (hours > 0) {
    return '${hours}h ${minutes.toString().padLeft(2, '0')}m';
  }
  return '${minutes.toString().padLeft(2, '0')}m ${seconds.toString().padLeft(2, '0')}s';
}

Color colorFromHex(String hex) {
  final cleaned = hex.replaceFirst('#', '');
  if (cleaned.length != 6) return PulseColors.investigating;
  final parsed = int.tryParse('FF$cleaned', radix: 16);
  return parsed == null ? PulseColors.investigating : Color(parsed);
}

String initialsFor(String name) {
  final parts = name
      .trim()
      .split(RegExp(r'\s+'))
      .where((p) => p.isNotEmpty)
      .toList();
  if (parts.isEmpty) return '?';
  if (parts.length == 1) {
    return parts.first
        .substring(0, parts.first.length >= 2 ? 2 : 1)
        .toUpperCase();
  }
  return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
}
