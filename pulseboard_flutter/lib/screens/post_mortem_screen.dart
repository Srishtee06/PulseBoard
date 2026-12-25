import 'dart:async';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pulseboard_client/pulseboard_client.dart';

import '../state/pulseboard_controller.dart';
import '../theme/pulseboard_theme.dart';
import '../widgets/pulse_widgets.dart';

/// Resolved summary dashboard with dark obsidian-to-emerald hero header,
/// overlapping 4-card metric row, and an interactive client-side Replay Scrubber
/// over the immutable incident timeline.
class PostMortemScreen extends StatefulWidget {
  const PostMortemScreen({super.key, required this.controller});

  final PulseBoardController controller;

  @override
  State<PostMortemScreen> createState() => _PostMortemScreenState();
}

class _PostMortemScreenState extends State<PostMortemScreen> {
  int _replayIndex = 0;
  bool _initializedIndex = false;
  bool _isPlaying = false;
  Timer? _playTimer;

  @override
  void dispose() {
    _playTimer?.cancel();
    super.dispose();
  }

  void _syncInitialIndex(int length) {
    if (!_initializedIndex && length > 0) {
      _replayIndex = length - 1;
      _initializedIndex = true;
    } else if (_replayIndex >= length && length > 0) {
      _replayIndex = length - 1;
    }
  }

  void _togglePlay(int length) {
    if (length <= 1) return;
    if (_isPlaying) {
      _stopPlayback();
      return;
    }
    setState(() {
      if (_replayIndex >= length - 1) {
        _replayIndex = 0;
      }
      _isPlaying = true;
    });
    _playTimer = Timer.periodic(const Duration(milliseconds: 850), (_) {
      if (!mounted) return;
      setState(() {
        if (_replayIndex < length - 1) {
          _replayIndex++;
        } else {
          _stopPlayback();
        }
      });
    });
  }

  void _stopPlayback() {
    _playTimer?.cancel();
    _playTimer = null;
    if (_isPlaying) {
      setState(() => _isPlaying = false);
    }
  }

  _ReplayState _reconstructState(PostMortemSummary summary, int uptoIndex) {
    var severity = SeverityLevel.sev3;
    var activeClaims = 0;
    var completedCount = 0;
    var isResolved = false;

    final events = summary.timeline;
    final limit = events.isEmpty ? -1 : uptoIndex.clamp(0, events.length - 1);
    for (var i = 0; i <= limit; i++) {
      final e = events[i];
      switch (e.eventType) {
        case TimelineEventType.severityChanged:
          final val = e.newValue?.toUpperCase() ?? '';
          if (val.contains('SEV-1')) {
            severity = SeverityLevel.sev1;
          } else if (val.contains('SEV-2')) {
            severity = SeverityLevel.sev2;
          } else if (val.contains('SEV-3')) {
            severity = SeverityLevel.sev3;
          }
          break;
        case TimelineEventType.taskClaimed:
          activeClaims++;
          break;
        case TimelineEventType.taskReleased:
          if (activeClaims > 0) activeClaims--;
          break;
        case TimelineEventType.taskCompleted:
          if (activeClaims > 0) activeClaims--;
          completedCount++;
          break;
        case TimelineEventType.allClear:
          isResolved = true;
          break;
        case TimelineEventType.roomCreated:
        case TimelineEventType.responderJoined:
        case TimelineEventType.taskCreated:
        case TimelineEventType.backupRequested:
        case TimelineEventType.taskTransferred:
        case TimelineEventType.staleLockReclaimed:
        case TimelineEventType.presenceChanged:
          break;
      }
    }

    final elapsedSeconds = limit >= 0
        ? events[limit].createdAt
              .difference(summary.room.createdAt)
              .inSeconds
              .clamp(0, summary.durationSeconds)
        : 0;

    return _ReplayState(
      severity: severity,
      claimedCount: activeClaims,
      completedCount: completedCount,
      elapsedSeconds: elapsedSeconds,
      isResolved: isResolved,
    );
  }

  Future<void> _copyMarkdown(BuildContext context) async {
    final md = widget.controller.buildMarkdownSummary();
    if (md.isEmpty) return;
    await Clipboard.setData(ClipboardData(text: md));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(
          content: Text('Post-mortem Markdown copied to clipboard'),
          backgroundColor: PulseColors.clearText,
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final summary = widget.controller.postMortem;
    if (summary == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final timeline = summary.timeline;
    _syncInitialIndex(timeline.length);
    final replay = _reconstructState(summary, _replayIndex);

    final width = MediaQuery.sizeOf(context).width;
    final isWide = width >= 880;
    final peakPalette = severityPaletteFor(summary.peakSeverity);
    final durationLabel = formatDurationCompact(summary.durationSeconds);

    return Scaffold(
      backgroundColor: PulseColors.canvas,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Dark emerald hero header + overlapping 4-card metric row
            Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  bottom: isWide ? 56 : 104,
                  child: const HeroBannerBackdrop(
                    accentGlowColor: PulseColors.clearBright,
                  ),
                ),
                SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: isWide ? 32 : 16),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 1080),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const SizedBox(height: 16),

                            // Top pill nav bar
                            Row(
                              children: [
                                const PulseBoardMark(
                                  compact: true,
                                  onDark: true,
                                ),
                                const Spacer(),
                                HeroGlassPill(
                                  child: Text(
                                    summary.room.code,
                                    style: monoStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.white,
                                      letterSpacing: 0.8,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                HeroGlassPill(
                                  child: Text(
                                    durationLabel,
                                    style: monoStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: PulseColors.clearBright,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: isWide ? 36 : 26),

                            Align(
                              alignment: Alignment.centerLeft,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: PulseColors.clearBright,
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: const Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.verified_rounded,
                                      size: 15,
                                      color: PulseColors.heroStart,
                                    ),
                                    SizedBox(width: 6),
                                    Text(
                                      'All Clear — Incident Resolved',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w800,
                                        color: PulseColors.heroStart,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 14),
                            Text(
                              summary.room.title,
                              style: TextStyle(
                                fontSize: isWide ? 34 : 26,
                                height: 1.15,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.9,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Closed by ${summary.room.resolvedByName ?? 'Team'}'
                              '${summary.room.resolvedAt != null ? ' at ${formatClockTime(summary.room.resolvedAt!)}' : ''}'
                              ' · ${summary.severityChangesCount} severity shift(s) recorded',
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: PulseColors.heroInkMuted,
                              ),
                            ),

                            SizedBox(height: isWide ? 30 : 22),

                            LayoutBuilder(
                              builder: (context, constraints) {
                                final cardWidth = isWide
                                    ? (constraints.maxWidth - 42) / 4
                                    : (constraints.maxWidth - 12) / 2;
                                return Wrap(
                                  spacing: isWide ? 14 : 12,
                                  runSpacing: 12,
                                  children: [
                                    _MetricBentoCard(
                                      width: cardWidth,
                                      label: 'Peak Severity',
                                      value: peakPalette.label,
                                      valueColor: peakPalette.text,
                                      trailing: Container(
                                        width: 10,
                                        height: 10,
                                        decoration: BoxDecoration(
                                          color: peakPalette.accent,
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                    ),
                                    _MetricBentoCard(
                                      width: cardWidth,
                                      label: 'Total Duration',
                                      value: durationLabel,
                                      valueColor: PulseColors.ink,
                                    ),
                                    _MetricBentoCard(
                                      width: cardWidth,
                                      label: 'Tasks Resolved',
                                      value:
                                          '${summary.completedTasks} / ${summary.totalTasks}',
                                      valueColor: PulseColors.clearText,
                                    ),
                                    _MetricBentoCard(
                                      width: cardWidth,
                                      label: 'Responders',
                                      value: '${summary.responders.length}',
                                      valueColor: PulseColors.heroEnd,
                                    ),
                                  ],
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            Padding(
              padding: EdgeInsets.fromLTRB(
                isWide ? 32 : 16,
                22,
                isWide ? 32 : 16,
                36,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1080),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Responders roll-call card
                      BentoCard(
                        padding: const EdgeInsets.all(20),
                        useElevatedShadow: false,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Responders Roll-Call (${summary.responders.length})',
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w800,
                                color: PulseColors.ink,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Wrap(
                              spacing: 10,
                              runSpacing: 10,
                              children: [
                                for (final r in summary.responders)
                                  Container(
                                    padding: const EdgeInsets.fromLTRB(
                                      6,
                                      5,
                                      12,
                                      5,
                                    ),
                                    decoration: BoxDecoration(
                                      color: PulseColors.surfaceMuted,
                                      borderRadius: BorderRadius.circular(999),
                                      border: Border.all(
                                        color: PulseColors.border,
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        ResponderAvatar(
                                          name: r.displayName,
                                          hexColor: r.avatarColorHex,
                                          size: 24,
                                        ),
                                        const SizedBox(width: 8),
                                        Text(
                                          r.displayName,
                                          style: const TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w700,
                                            color: PulseColors.ink,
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
                      const SizedBox(height: 18),

                      // Interactive Replay Timeline Card
                      BentoCard(
                        padding: const EdgeInsets.all(22),
                        useElevatedShadow: false,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Text(
                                  'Chronological Audit Timeline',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: -0.3,
                                    color: PulseColors.ink,
                                  ),
                                ),
                                const Spacer(),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 9,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: PulseColors.surfaceSubtle,
                                    borderRadius: BorderRadius.circular(999),
                                    border: Border.all(
                                      color: PulseColors.border,
                                    ),
                                  ),
                                  child: const Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.verified_user_outlined,
                                        size: 12,
                                        color: PulseColors.heroEnd,
                                      ),
                                      SizedBox(width: 4),
                                      Text(
                                        'Immutable Log',
                                        style: TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w700,
                                          color: PulseColors.inkSecondary,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),

                            // Interactive Replay Scrubber
                            if (timeline.isNotEmpty) ...[
                              _ReplayScrubberBar(
                                totalDurationSeconds: summary.durationSeconds,
                                eventCount: timeline.length,
                                currentIndex: _replayIndex,
                                isPlaying: _isPlaying,
                                replayState: replay,
                                onTogglePlay: () =>
                                    _togglePlay(timeline.length),
                                onSeek: (index) {
                                  _stopPlayback();
                                  setState(() => _replayIndex = index);
                                },
                              ),
                              const SizedBox(height: 18),
                            ],

                            for (var i = 0; i < timeline.length; i++)
                              _ChronoRow(
                                event: timeline[i],
                                isLast: i == timeline.length - 1,
                                isActive: i == _replayIndex,
                                isFuture: i > _replayIndex,
                                onTap: () {
                                  _stopPlayback();
                                  setState(() => _replayIndex = i);
                                },
                              ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 22),

                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        alignment: WrapAlignment.end,
                        children: [
                          OutlinedButton.icon(
                            onPressed: () {
                              _stopPlayback();
                              widget.controller.leaveRoom();
                            },
                            style: OutlinedButton.styleFrom(
                              foregroundColor: PulseColors.ink,
                              backgroundColor: PulseColors.surface,
                              side: const BorderSide(
                                color: PulseColors.borderStrong,
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 15,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            icon: const Icon(Icons.home_outlined, size: 18),
                            label: const Text(
                              'Back to Lobby',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          FilledButton.icon(
                            onPressed: () => _copyMarkdown(context),
                            style: FilledButton.styleFrom(
                              backgroundColor: PulseColors.heroEnd,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 22,
                                vertical: 15,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            icon: const Icon(Icons.copy_rounded, size: 17),
                            label: const Text(
                              'Copy Summary (Markdown)',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ReplayState {
  const _ReplayState({
    required this.severity,
    required this.claimedCount,
    required this.completedCount,
    required this.elapsedSeconds,
    required this.isResolved,
  });

  final SeverityLevel severity;
  final int claimedCount;
  final int completedCount;
  final int elapsedSeconds;
  final bool isResolved;
}

class _ReplayScrubberBar extends StatelessWidget {
  const _ReplayScrubberBar({
    required this.totalDurationSeconds,
    required this.eventCount,
    required this.currentIndex,
    required this.isPlaying,
    required this.replayState,
    required this.onTogglePlay,
    required this.onSeek,
  });

  final int totalDurationSeconds;
  final int eventCount;
  final int currentIndex;
  final bool isPlaying;
  final _ReplayState replayState;
  final VoidCallback onTogglePlay;
  final ValueChanged<int> onSeek;

  String _mmss(int seconds) {
    final safe = seconds < 0 ? 0 : seconds;
    final m = (safe ~/ 60).toString().padLeft(2, '0');
    final s = (safe % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final maxIdx = eventCount > 1 ? (eventCount - 1).toDouble() : 1.0;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: PulseColors.surfaceMuted,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: PulseColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              SizedBox(
                width: 36,
                height: 36,
                child: FilledButton(
                  onPressed: eventCount > 1 ? onTogglePlay : null,
                  style: FilledButton.styleFrom(
                    backgroundColor: PulseColors.heroEnd,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Icon(
                    isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                    size: 20,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              const Text(
                'Replay Timeline',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                  color: PulseColors.ink,
                ),
              ),
              const SizedBox(width: 10),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: PulseColors.surface,
                  borderRadius: BorderRadius.circular(7),
                  border: Border.all(color: PulseColors.border),
                ),
                child: Text(
                  '${_mmss(replayState.elapsedSeconds)} → ${_mmss(totalDurationSeconds)}',
                  style: monoStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: PulseColors.inkSecondary,
                  ),
                ),
              ),
              const Spacer(),
              Text(
                'Event ${currentIndex + 1} / $eventCount',
                style: monoStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: PulseColors.inkMuted,
                ),
              ),
            ],
          ),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: PulseColors.heroEnd,
              inactiveTrackColor: PulseColors.borderStrong.withValues(
                alpha: 0.6,
              ),
              thumbColor: PulseColors.clearBright,
              overlayColor: PulseColors.clearBright.withValues(alpha: 0.16),
              trackHeight: 4,
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 7),
            ),
            child: Slider(
              min: 0,
              max: maxIdx,
              divisions: eventCount > 1 ? eventCount - 1 : 1,
              value: currentIndex.toDouble().clamp(0, maxIdx),
              onChanged: eventCount > 1 ? (v) => onSeek(v.round()) : null,
            ),
          ),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              SeverityBadge(level: replayState.severity),
              _StatePill(
                label: '${replayState.claimedCount} claimed',
                bg: PulseColors.investigatingBg,
                border: PulseColors.investigatingBorder,
                text: const Color(0xFF1D4ED8),
              ),
              _StatePill(
                label: '${replayState.completedCount} done',
                bg: PulseColors.clearBg,
                border: PulseColors.clearBorder,
                text: PulseColors.clearText,
              ),
              if (replayState.isResolved)
                const _StatePill(
                  label: 'All Clear',
                  bg: PulseColors.clear,
                  border: PulseColors.clear,
                  text: Colors.white,
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatePill extends StatelessWidget {
  const _StatePill({
    required this.label,
    required this.bg,
    required this.border,
    required this.text,
  });

  final String label;
  final Color bg;
  final Color border;
  final Color text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: border),
      ),
      child: Text(
        label,
        style: monoStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: text,
        ),
      ),
    );
  }
}

class _MetricBentoCard extends StatelessWidget {
  const _MetricBentoCard({
    required this.width,
    required this.label,
    required this.value,
    required this.valueColor,
    this.trailing,
  });

  final double width;
  final String label;
  final String value;
  final Color valueColor;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: BentoCard(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: PulseColors.inkMuted,
                  ),
                ),
                const Spacer(),
                ?trailing,
              ],
            ),
            const SizedBox(height: 10),
            Text(
              value,
              style: monoStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: valueColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ChronoRow extends StatelessWidget {
  const _ChronoRow({
    required this.event,
    required this.isLast,
    required this.isActive,
    required this.isFuture,
    required this.onTap,
  });

  final TimelineEvent event;
  final bool isLast;
  final bool isActive;
  final bool isFuture;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final dotColor = timelineDotColorFor(event.eventType);

    return Opacity(
      opacity: isFuture ? 0.35 : 1.0,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                width: 72,
                child: Padding(
                  padding: const EdgeInsets.only(top: 7),
                  child: Text(
                    formatClockTime(event.createdAt),
                    style: monoStyle(
                      fontSize: 11.5,
                      fontWeight: isActive ? FontWeight.w800 : FontWeight.w600,
                      color: isActive
                          ? PulseColors.heroEnd
                          : PulseColors.inkMuted,
                    ),
                  ),
                ),
              ),
              SizedBox(
                width: 18,
                child: Column(
                  children: [
                    const SizedBox(height: 10),
                    Container(
                      width: isActive ? 11 : 9,
                      height: isActive ? 11 : 9,
                      decoration: BoxDecoration(
                        color: dotColor,
                        shape: BoxShape.circle,
                        boxShadow: isActive
                            ? [
                                BoxShadow(
                                  color: dotColor.withValues(alpha: 0.4),
                                  blurRadius: 6,
                                  spreadRadius: 1,
                                ),
                              ]
                            : null,
                      ),
                    ),
                    if (!isLast)
                      Expanded(
                        child: Container(width: 1.5, color: PulseColors.border),
                      ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Container(
                  margin: EdgeInsets.only(bottom: isLast ? 0 : 8),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: isActive ? PulseColors.clearBg : Colors.transparent,
                    borderRadius: BorderRadius.circular(10),
                    border: isActive
                        ? Border.all(color: PulseColors.clearBorder)
                        : null,
                  ),
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        event.summary,
                        style: TextStyle(
                          fontSize: 13.5,
                          height: 1.35,
                          fontWeight: isActive
                              ? FontWeight.w700
                              : FontWeight.w600,
                          color: PulseColors.ink,
                        ),
                      ),
                      if (event.previousValue != null && event.newValue != null)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: PulseColors.surface,
                            borderRadius: BorderRadius.circular(5),
                            border: Border.all(color: PulseColors.border),
                          ),
                          child: Text(
                            '${event.previousValue} → ${event.newValue}',
                            style: monoStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w600,
                              color: PulseColors.inkSecondary,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
