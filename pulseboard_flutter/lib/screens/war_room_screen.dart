// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pulseboard_client/pulseboard_client.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../state/pulseboard_controller.dart';
import '../theme/pulseboard_theme.dart';
import '../widgets/pulse_widgets.dart';

enum _TaskFilter { all, open, mine, done }

enum _MobilePane { actions, timeline }

/// Executive Command Dashboard featuring a dark obsidian-to-emerald hero header,
/// overlapping 4-card KPI bento row, pulsing backup handoff banner, stale-lock
/// recovery, QR code join modal, and live Action Queue / Audit Timeline grid.
class WarRoomScreen extends StatefulWidget {
  const WarRoomScreen({super.key, required this.controller});

  final PulseBoardController controller;

  @override
  State<WarRoomScreen> createState() => _WarRoomScreenState();
}

class _WarRoomScreenState extends State<WarRoomScreen> {
  final TextEditingController _taskController = TextEditingController();
  _TaskFilter _filter = _TaskFilter.all;
  _MobilePane _mobilePane = _MobilePane.actions;

  @override
  void dispose() {
    _taskController.dispose();
    super.dispose();
  }

  void _showNotice(String message, {bool isError = false, Color? bg}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor:
              bg ?? (isError ? PulseColors.sev1Text : PulseColors.heroStart),
          duration: const Duration(seconds: 3),
        ),
      );
  }

  String _joinUrlFor(String roomCode) {
    final base = Uri.base;
    if (base.hasScheme && base.host.isNotEmpty) {
      return base
          .replace(
            queryParameters: <String, String>{'room': roomCode},
            fragment: '',
          )
          .toString();
    }
    return 'http://localhost:8082/?room=$roomCode';
  }

  Future<void> _copyRoomCode(String code) async {
    await Clipboard.setData(ClipboardData(text: code));
    _showNotice('Copied $code to clipboard');
  }

  Future<void> _showQrJoinModal(IncidentRoom room) async {
    final joinUrl = _joinUrlFor(room.code);
    await showDialog<void>(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: PulseColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
          side: const BorderSide(color: PulseColors.border),
        ),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 380),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    const PulseBoardMark(compact: true),
                    const Spacer(),
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.close_rounded, size: 20),
                      style: IconButton.styleFrom(
                        backgroundColor: PulseColors.surfaceSubtle,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                const Text(
                  'Scan to join war-room',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.4,
                    color: PulseColors.ink,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  room.code,
                  style: monoStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: PulseColors.heroEnd,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 18),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: PulseColors.border),
                    boxShadow: PulseColors.subtleShadow,
                  ),
                  child: QrImageView(
                    data: joinUrl,
                    size: 196,
                    backgroundColor: Colors.white,
                    eyeStyle: const QrEyeStyle(
                      eyeShape: QrEyeShape.square,
                      color: PulseColors.heroStart,
                    ),
                    dataModuleStyle: const QrDataModuleStyle(
                      dataModuleShape: QrDataModuleShape.square,
                      color: PulseColors.heroEnd,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: PulseColors.surfaceMuted,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: PulseColors.border),
                  ),
                  child: Text(
                    joinUrl,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: monoStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: PulseColors.inkSecondary,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () async {
                          await Clipboard.setData(
                            ClipboardData(text: room.code),
                          );
                          if (context.mounted) {
                            _showNotice('Copied ${room.code}');
                          }
                        },
                        style: OutlinedButton.styleFrom(
                          foregroundColor: PulseColors.ink,
                          side: const BorderSide(
                            color: PulseColors.borderStrong,
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(11),
                          ),
                        ),
                        icon: const Icon(Icons.tag_rounded, size: 16),
                        label: const Text(
                          'Copy Code',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: () async {
                          await Clipboard.setData(ClipboardData(text: joinUrl));
                          if (context.mounted) {
                            Navigator.of(context).pop();
                            _showNotice('Copied join link to clipboard');
                          }
                        },
                        style: FilledButton.styleFrom(
                          backgroundColor: PulseColors.heroEnd,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(11),
                          ),
                        ),
                        icon: const Icon(Icons.link_rounded, size: 16),
                        label: const Text(
                          'Copy Link',
                          style: TextStyle(fontWeight: FontWeight.w700),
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
    );
  }

  Future<void> _onSeveritySelected(SeverityLevel level) async {
    final err = await widget.controller.updateSeverity(level);
    if (err != null) _showNotice(err, isError: true);
  }

  Future<void> _onPresenceSelected(PresenceStatus status) async {
    final err = await widget.controller.updatePresence(status);
    if (err != null) _showNotice(err, isError: true);
  }

  Future<void> _onAddTask() async {
    final raw = _taskController.text;
    if (raw.trim().isEmpty) return;
    final err = await widget.controller.addTask(raw);
    if (err != null) {
      _showNotice(err, isError: true);
      return;
    }
    _taskController.clear();
  }

  Future<void> _onClaimTask(ActionTask task) async {
    final taskId = task.id;
    if (taskId == null) return;
    try {
      final result = await widget.controller.claimTask(taskId);
      if (result == null) return;
      if (!result.acquired) {
        _showNotice(
          result.conflictMessage ?? 'Task was already claimed.',
          bg: PulseColors.sev2Text,
        );
      }
    } on IncidentException catch (e) {
      _showNotice(e.message, isError: true);
    } catch (_) {
      _showNotice('Could not claim task. Please retry.', isError: true);
    }
  }

  Future<void> _onReleaseTask(ActionTask task) async {
    final taskId = task.id;
    if (taskId == null) return;
    final err = await widget.controller.releaseTask(taskId);
    if (err != null) _showNotice(err, isError: true);
  }

  Future<void> _onCompleteTask(ActionTask task) async {
    final taskId = task.id;
    if (taskId == null) return;
    final err = await widget.controller.completeTask(taskId);
    if (err != null) _showNotice(err, isError: true);
  }

  Future<void> _onRequestBackup(ActionTask task) async {
    final taskId = task.id;
    if (taskId == null) return;
    final err = await widget.controller.requestBackup(taskId);
    if (err != null) {
      _showNotice(err, isError: true);
      return;
    }
    _showNotice('Backup alert sent to responders', bg: PulseColors.sev1Text);
  }

  Future<void> _onTakeOverTask(ActionTask task) async {
    final taskId = task.id;
    if (taskId == null) return;
    final err = await widget.controller.takeOverTask(taskId);
    if (err != null) {
      _showNotice(err, isError: true);
      return;
    }
    _showNotice(
      'You took over "${task.title}"',
      bg: PulseColors.clearText,
    );
  }

  Future<void> _onReclaimStaleTask(ActionTask task) async {
    final taskId = task.id;
    if (taskId == null) return;
    final err = await widget.controller.reclaimStaleTask(taskId);
    if (err != null) {
      _showNotice(err, isError: true);
      return;
    }
    _showNotice(
      'Reclaimed stale lock on "${task.title}"',
      bg: PulseColors.sev3Text,
    );
  }

  Future<void> _confirmAllClear() async {
    final c = widget.controller;
    final activeRoom = c.room;
    if (activeRoom == null) return;
    final remaining = c.tasks
        .where((t) => t.status != TaskStatus.completed)
        .length;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: PulseColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: PulseColors.border),
        ),
        title: const Row(
          children: [
            Icon(Icons.verified_rounded, color: PulseColors.clear, size: 24),
            SizedBox(width: 10),
            Text(
              'Declare All Clear?',
              style: TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 19,
                color: PulseColors.ink,
              ),
            ),
          ],
        ),
        content: Text(
          remaining > 0
              ? 'This closes ${activeRoom.code} for all ${c.responders.length} responder(s) and opens the Post-Mortem Summary immediately. $remaining task(s) remain open or in progress.'
              : 'All tasks are completed. This closes ${activeRoom.code} for all ${c.responders.length} responder(s) and generates the Post-Mortem Summary.',
          style: const TextStyle(
            fontSize: 14,
            height: 1.5,
            color: PulseColors.inkSecondary,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text(
              'Keep Open',
              style: TextStyle(
                color: PulseColors.inkSecondary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          FilledButton.icon(
            onPressed: () => Navigator.of(context).pop(true),
            style: FilledButton.styleFrom(
              backgroundColor: PulseColors.clear,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            icon: const Icon(Icons.check_rounded, size: 18),
            label: const Text(
              'Confirm All Clear',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      final err = await c.triggerAllClear();
      if (err != null) _showNotice(err, isError: true);
    }
  }

  List<ActionTask> _filteredTasks(List<ActionTask> all, int? myId) {
    return switch (_filter) {
      _TaskFilter.all => all,
      _TaskFilter.open =>
        all.where((t) => t.status == TaskStatus.open).toList(),
      _TaskFilter.mine =>
        all
            .where(
              (t) => t.claimedById == myId && t.status == TaskStatus.claimed,
            )
            .toList(),
      _TaskFilter.done =>
        all.where((t) => t.status == TaskStatus.completed).toList(),
    };
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final room = c.room;
    final me = c.currentResponder;
    if (room == null || me == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final width = MediaQuery.sizeOf(context).width;
    final isWide = width >= 960;
    final isMedium = width >= 620 && width < 960;
    final visibleTasks = _filteredTasks(c.tasks, me.id);
    final backupAlerts = c.backupAlertsForOthers;
    final heroGlow = room.severity == SeverityLevel.sev1
        ? PulseColors.sev1
        : (room.severity == SeverityLevel.sev2
              ? PulseColors.sev2
              : PulseColors.clearBright);

    return Scaffold(
      backgroundColor: PulseColors.canvas,
      body: LayoutBuilder(
        builder: (context, viewportConstraints) {
          final isDesktopFit = isWide && viewportConstraints.maxHeight >= 720;

          final content = Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (c.connectionState == StreamConnectionState.reconnecting)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 7,
                  ),
                  color: PulseColors.sev3Bg,
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 12,
                        height: 12,
                        child: CircularProgressIndicator(
                          strokeWidth: 1.8,
                          color: PulseColors.sev3Text,
                        ),
                      ),
                      SizedBox(width: 8),
                      Text(
                        'Reconnecting to live Serverpod stream…',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: PulseColors.sev3Text,
                        ),
                      ),
                    ],
                  ),
                ),

              // Dark hero header + overlapping 4-card KPI bento row
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Positioned(
                    top: 0,
                    left: 0,
                    right: 0,
                    bottom: isWide ? 62 : 110,
                    child: HeroBannerBackdrop(accentGlowColor: heroGlow),
                  ),
                  SafeArea(
                    bottom: false,
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: isWide ? 28 : 16,
                      ),
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 1280),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              const SizedBox(height: 14),
                              _WarRoomTopBar(
                                room: room,
                                connectionState: c.connectionState,
                                isResolving: c.isResolving,
                                isWide: isWide,
                                onLeave: c.leaveRoom,
                                onCopyCode: () => _copyRoomCode(room.code),
                                onOpenQr: () => _showQrJoinModal(room),
                                onAllClear: _confirmAllClear,
                              ),
                              SizedBox(height: isWide ? 22 : 18),
                              if (isWide)
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                      child: _HeroTitleBlock(room: room),
                                    ),
                                    const SizedBox(width: 20),
                                    _HeroSeverityToggle(
                                      current: room.severity,
                                      busy: c.isUpdatingSeverity,
                                      onSelected: _onSeveritySelected,
                                    ),
                                  ],
                                )
                              else
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    _HeroTitleBlock(room: room),
                                    const SizedBox(height: 14),
                                    _HeroSeverityToggle(
                                      current: room.severity,
                                      busy: c.isUpdatingSeverity,
                                      onSelected: _onSeveritySelected,
                                    ),
                                  ],
                                ),
                              SizedBox(height: isWide ? 24 : 20),
                              _KpiBentoRow(
                                controller: c,
                                room: room,
                                currentResponder: me,
                                responders: c.responders,
                                completedTasks: c.completedTaskCount,
                                totalTasks: c.tasks.length,
                                isUpdatingPresence: c.isUpdatingPresence,
                                isWide: isWide,
                                isMedium: isMedium,
                                onPresenceSelected: _onPresenceSelected,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              // Pulsing crimson Backup Alert Banner (shown on other responders' devices)
              if (backupAlerts.isNotEmpty)
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    isWide ? 28 : 16,
                    14,
                    isWide ? 28 : 16,
                    0,
                  ),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 1280),
                      child: Column(
                        children: [
                          for (final alertTask in backupAlerts) ...[
                            _BackupAlertBanner(
                              task: alertTask,
                              busy:
                                  alertTask.id != null &&
                                  c.pendingTaskIds.contains(alertTask.id),
                              onTakeOver: () => _onTakeOverTask(alertTask),
                            ),
                            if (alertTask != backupAlerts.last)
                              const SizedBox(height: 8),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),

              // Mobile pane switch
              if (!isWide)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: PulseColors.surface,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: PulseColors.border),
                      boxShadow: PulseColors.subtleShadow,
                    ),
                    child: Row(
                      children: [
                        _PaneSwitchTab(
                          label: 'Action Queue (${c.tasks.length})',
                          selected: _mobilePane == _MobilePane.actions,
                          onTap: () =>
                              setState(() => _mobilePane = _MobilePane.actions),
                        ),
                        _PaneSwitchTab(
                          label: 'Timeline (${c.timeline.length})',
                          selected: _mobilePane == _MobilePane.timeline,
                          onTap: () => setState(
                            () => _mobilePane = _MobilePane.timeline,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

              // Main 60/40 Dashboard Grid
              if (isDesktopFit)
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(28, 18, 28, 24),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 1280),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Expanded(
                              flex: 3,
                              child: _ActionQueueBentoCard(
                                controller: c,
                                tasks: visibleTasks,
                                totalCount: c.tasks.length,
                                completedCount: c.completedTaskCount,
                                openCount: c.openTaskCount,
                                myId: me.id,
                                filter: _filter,
                                pendingTaskIds: c.pendingTaskIds,
                                isAddingTask: c.isAddingTask,
                                taskController: _taskController,
                                scrollableBody: true,
                                onFilterChanged: (f) =>
                                    setState(() => _filter = f),
                                onAddTask: _onAddTask,
                                onClaim: _onClaimTask,
                                onRelease: _onReleaseTask,
                                onComplete: _onCompleteTask,
                                onRequestBackup: _onRequestBackup,
                                onTakeOver: _onTakeOverTask,
                                onReclaimStale: _onReclaimStaleTask,
                              ),
                            ),
                            const SizedBox(width: 20),
                            Expanded(
                              flex: 2,
                              child: _AuditTimelineBentoCard(
                                events: c.timeline,
                                scrollableBody: true,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                )
              else
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    isWide ? 28 : 16,
                    16,
                    isWide ? 28 : 16,
                    28,
                  ),
                  child: isWide
                      ? Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 3,
                              child: _ActionQueueBentoCard(
                                controller: c,
                                tasks: visibleTasks,
                                totalCount: c.tasks.length,
                                completedCount: c.completedTaskCount,
                                openCount: c.openTaskCount,
                                myId: me.id,
                                filter: _filter,
                                pendingTaskIds: c.pendingTaskIds,
                                isAddingTask: c.isAddingTask,
                                taskController: _taskController,
                                scrollableBody: false,
                                onFilterChanged: (f) =>
                                    setState(() => _filter = f),
                                onAddTask: _onAddTask,
                                onClaim: _onClaimTask,
                                onRelease: _onReleaseTask,
                                onComplete: _onCompleteTask,
                                onRequestBackup: _onRequestBackup,
                                onTakeOver: _onTakeOverTask,
                                onReclaimStale: _onReclaimStaleTask,
                              ),
                            ),
                            const SizedBox(width: 20),
                            Expanded(
                              flex: 2,
                              child: _AuditTimelineBentoCard(
                                events: c.timeline,
                                scrollableBody: false,
                              ),
                            ),
                          ],
                        )
                      : AnimatedSwitcher(
                          duration: const Duration(milliseconds: 200),
                          child: _mobilePane == _MobilePane.actions
                              ? _ActionQueueBentoCard(
                                  key: const ValueKey('actions'),
                                  controller: c,
                                  tasks: visibleTasks,
                                  totalCount: c.tasks.length,
                                  completedCount: c.completedTaskCount,
                                  openCount: c.openTaskCount,
                                  myId: me.id,
                                  filter: _filter,
                                  pendingTaskIds: c.pendingTaskIds,
                                  isAddingTask: c.isAddingTask,
                                  taskController: _taskController,
                                  scrollableBody: false,
                                  onFilterChanged: (f) =>
                                      setState(() => _filter = f),
                                  onAddTask: _onAddTask,
                                  onClaim: _onClaimTask,
                                  onRelease: _onReleaseTask,
                                  onComplete: _onCompleteTask,
                                  onRequestBackup: _onRequestBackup,
                                  onTakeOver: _onTakeOverTask,
                                  onReclaimStale: _onReclaimStaleTask,
                                )
                              : _AuditTimelineBentoCard(
                                  key: const ValueKey('timeline'),
                                  events: c.timeline,
                                  scrollableBody: false,
                                ),
                        ),
                ),
            ],
          );

          return isDesktopFit ? content : SingleChildScrollView(child: content);
        },
      ),
    );
  }
}

class _BackupAlertBanner extends StatelessWidget {
  const _BackupAlertBanner({
    required this.task,
    required this.busy,
    required this.onTakeOver,
  });

  final ActionTask task;
  final bool busy;
  final VoidCallback onTakeOver;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: PulseColors.sev1Bg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: PulseColors.sev1Border, width: 1.4),
        boxShadow: [
          BoxShadow(
            color: PulseColors.sev1.withValues(alpha: 0.12),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          const PulsingDot(color: PulseColors.sev1, size: 7),
          const SizedBox(width: 10),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: const TextStyle(
                  fontSize: 13.5,
                  color: PulseColors.sev1Text,
                ),
                children: [
                  TextSpan(
                    text: '${task.claimedByName ?? 'A responder'} ',
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                  const TextSpan(text: 'needs eyes on: '),
                  TextSpan(
                    text: task.title,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 12),
          FilledButton.icon(
            onPressed: busy ? null : onTakeOver,
            style: FilledButton.styleFrom(
              backgroundColor: PulseColors.sev1,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            icon: busy
                ? const SizedBox(
                    width: 14,
                    height: 14,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : const Icon(Icons.swap_horiz_rounded, size: 17),
            label: const Text(
              'Take Over',
              style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w800),
            ),
          ),
        ],
      ),
    );
  }
}

class _WarRoomTopBar extends StatelessWidget {
  const _WarRoomTopBar({
    required this.room,
    required this.connectionState,
    required this.isResolving,
    required this.isWide,
    required this.onLeave,
    required this.onCopyCode,
    required this.onOpenQr,
    required this.onAllClear,
  });

  final IncidentRoom room;
  final StreamConnectionState connectionState;
  final bool isResolving;
  final bool isWide;
  final VoidCallback onLeave;
  final VoidCallback onCopyCode;
  final VoidCallback onOpenQr;
  final VoidCallback onAllClear;

  @override
  Widget build(BuildContext context) {
    final isLive = connectionState == StreamConnectionState.live;
    final liveColor = isLive
        ? PulseColors.clearBright
        : (connectionState == StreamConnectionState.reconnecting
              ? PulseColors.sev3Accent
              : PulseColors.inkMuted);
    final liveLabel = isLive
        ? 'Live'
        : (connectionState == StreamConnectionState.reconnecting
              ? 'Syncing'
              : 'Connecting');

    final codeCluster = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        HeroGlassPill(
          onTap: onCopyCode,
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 7),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              PulsingDot(color: liveColor, size: 5.5, active: isLive),
              const SizedBox(width: 7),
              Text(
                room.code,
                style: monoStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  letterSpacing: 0.8,
                ),
              ),
              const SizedBox(width: 6),
              Icon(
                Icons.copy_rounded,
                size: 13,
                color: Colors.white.withValues(alpha: 0.7),
              ),
              if (isWide) ...[
                const SizedBox(width: 10),
                Container(
                  width: 1,
                  height: 12,
                  color: Colors.white.withValues(alpha: 0.2),
                ),
                const SizedBox(width: 10),
                Text(
                  liveLabel,
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: liveColor,
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(width: 8),
        Tooltip(
          message: 'Share QR join link',
          child: HeroGlassPill(
            onTap: onOpenQr,
            padding: const EdgeInsets.all(8),
            child: const Icon(
              Icons.qr_code_2_rounded,
              size: 17,
              color: Colors.white,
            ),
          ),
        ),
      ],
    );

    final allClearButton = SizedBox(
      height: isWide ? 40 : 36,
      child: FilledButton.icon(
        onPressed: isResolving ? null : onAllClear,
        style: FilledButton.styleFrom(
          backgroundColor: PulseColors.clearBright,
          foregroundColor: PulseColors.heroStart,
          padding: EdgeInsets.symmetric(horizontal: isWide ? 16 : 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999),
          ),
        ),
        icon: isResolving
            ? const SizedBox(
                width: 15,
                height: 15,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: PulseColors.heroStart,
                ),
              )
            : const Icon(Icons.verified_rounded, size: 17),
        label: const Text(
          'All Clear',
          style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800),
        ),
      ),
    );

    if (isWide) {
      return Row(
        children: [
          Row(
            children: [
              HeroGlassPill(
                onTap: onLeave,
                padding: const EdgeInsets.all(7),
                child: Icon(
                  Icons.arrow_back_rounded,
                  size: 17,
                  color: Colors.white.withValues(alpha: 0.9),
                ),
              ),
              const SizedBox(width: 12),
              const PulseBoardMark(compact: true, onDark: true),
            ],
          ),
          const Spacer(),
          codeCluster,
          const Spacer(),
          allClearButton,
        ],
      );
    }

    return Column(
      children: [
        Row(
          children: [
            HeroGlassPill(
              onTap: onLeave,
              padding: const EdgeInsets.all(6),
              child: Icon(
                Icons.arrow_back_rounded,
                size: 17,
                color: Colors.white.withValues(alpha: 0.9),
              ),
            ),
            const SizedBox(width: 8),
            const PulseBoardMark(compact: true, onDark: true),
            const Spacer(),
            allClearButton,
          ],
        ),
        const SizedBox(height: 10),
        Align(alignment: Alignment.centerLeft, child: codeCluster),
      ],
    );
  }
}

class _HeroTitleBlock extends StatelessWidget {
  const _HeroTitleBlock({required this.room});
  final IncidentRoom room;

  @override
  Widget build(BuildContext context) {
    final isSev1 = room.severity == SeverityLevel.sev1;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'ACTIVE WAR-ROOM',
              style: monoStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
                color: isSev1
                    ? const Color(0xFFFCA5A5)
                    : PulseColors.clearBright,
                letterSpacing: 1.2,
              ),
            ),
            if (isSev1) ...[
              const SizedBox(width: 8),
              const PulsingDot(color: PulseColors.sev1, size: 5.5),
            ],
          ],
        ),
        const SizedBox(height: 6),
        Text(
          room.title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 28,
            height: 1.15,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.7,
            color: Colors.white,
          ),
        ),
      ],
    );
  }
}

class _HeroSeverityToggle extends StatelessWidget {
  const _HeroSeverityToggle({
    required this.current,
    required this.busy,
    required this.onSelected,
  });

  final SeverityLevel current;
  final bool busy;
  final ValueChanged<SeverityLevel> onSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: Colors.white.withValues(alpha: 0.16)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final level in const [
            SeverityLevel.sev3,
            SeverityLevel.sev2,
            SeverityLevel.sev1,
          ])
            _HeroSeverityPill(
              level: level,
              selected: current == level,
              busy: busy,
              onTap: () => onSelected(level),
            ),
        ],
      ),
    );
  }
}

class _HeroSeverityPill extends StatelessWidget {
  const _HeroSeverityPill({
    required this.level,
    required this.selected,
    required this.busy,
    required this.onTap,
  });

  final SeverityLevel level;
  final bool selected;
  final bool busy;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = severityPaletteFor(level);
    final activeBg = level == SeverityLevel.sev3
        ? PulseColors.sev3Accent
        : p.solid;
    final activeText = level == SeverityLevel.sev3
        ? PulseColors.heroStart
        : Colors.white;

    return GestureDetector(
      onTap: busy || selected ? null : onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? activeBg : Colors.transparent,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (selected && level == SeverityLevel.sev1) ...[
              const PulsingDot(color: Colors.white, size: 4.5),
              const SizedBox(width: 5),
            ],
            Text(
              p.label,
              style: monoStyle(
                fontSize: 12,
                fontWeight: FontWeight.w800,
                color: selected
                    ? activeText
                    : Colors.white.withValues(alpha: 0.78),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _KpiBentoRow extends StatelessWidget {
  const _KpiBentoRow({
    required this.controller,
    required this.room,
    required this.currentResponder,
    required this.responders,
    required this.completedTasks,
    required this.totalTasks,
    required this.isUpdatingPresence,
    required this.isWide,
    required this.isMedium,
    required this.onPresenceSelected,
  });

  final PulseBoardController controller;
  final IncidentRoom room;
  final Responder currentResponder;
  final List<Responder> responders;
  final int completedTasks;
  final int totalTasks;
  final bool isUpdatingPresence;
  final bool isWide;
  final bool isMedium;
  final ValueChanged<PresenceStatus> onPresenceSelected;

  @override
  Widget build(BuildContext context) {
    final cards = <Widget>[
      _ActiveSeverityKpiCard(severity: room.severity),
      _TasksResolvedKpiCard(completed: completedTasks, total: totalTasks),
      _RespondersLiveKpiCard(
        controller: controller,
        responders: responders,
        myId: currentResponder.id,
      ),
      _YourStatusKpiCard(
        current: currentResponder.presence,
        busy: isUpdatingPresence,
        onSelected: onPresenceSelected,
      ),
    ];

    if (isWide) {
      return IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < cards.length; i++) ...[
              Expanded(child: cards[i]),
              if (i < cards.length - 1) const SizedBox(width: 14),
            ],
          ],
        ),
      );
    }

    if (isMedium) {
      return Column(
        children: [
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: cards[0]),
                const SizedBox(width: 12),
                Expanded(child: cards[1]),
              ],
            ),
          ),
          const SizedBox(height: 12),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: cards[2]),
                const SizedBox(width: 12),
                Expanded(child: cards[3]),
              ],
            ),
          ),
        ],
      );
    }

    return Column(
      children: [
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: cards[0]),
              const SizedBox(width: 10),
              Expanded(child: cards[1]),
            ],
          ),
        ),
        const SizedBox(height: 10),
        cards[2],
        const SizedBox(height: 10),
        cards[3],
      ],
    );
  }
}

class _ActiveSeverityKpiCard extends StatelessWidget {
  const _ActiveSeverityKpiCard({required this.severity});
  final SeverityLevel severity;

  @override
  Widget build(BuildContext context) {
    final p = severityPaletteFor(severity);
    return BentoCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const Text(
                'Active Severity',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: PulseColors.inkMuted,
                ),
              ),
              const Spacer(),
              if (severity == SeverityLevel.sev1)
                const PulsingDot(color: PulseColors.sev1, size: 5.5),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                decoration: BoxDecoration(
                  color: p.background,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: p.border),
                ),
                child: Text(
                  p.label,
                  style: monoStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: p.text,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Text(
                    p.shortDescription,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                      color: PulseColors.inkSecondary,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              for (var i = 0; i < 3; i++) ...[
                Expanded(
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 240),
                    height: 6,
                    decoration: BoxDecoration(
                      color: i < p.segmentsFilled
                          ? p.accent
                          : PulseColors.surfaceSubtle,
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                ),
                if (i < 2) const SizedBox(width: 5),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _TasksResolvedKpiCard extends StatelessWidget {
  const _TasksResolvedKpiCard({required this.completed, required this.total});

  final int completed;
  final int total;

  @override
  Widget build(BuildContext context) {
    final progress = total == 0 ? 0.0 : completed / total;
    final percent = (progress * 100).round();

    return BentoCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'Tasks Resolved',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: PulseColors.inkMuted,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$completed / $total',
                      style: monoStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.w800,
                        color: completed == total && total > 0
                            ? PulseColors.clearText
                            : PulseColors.ink,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '$percent% complete',
                      style: const TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                        color: PulseColors.inkSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              SemicircleProgressGauge(
                progress: progress,
                color: PulseColors.clearBright,
                width: 68,
                height: 36,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RespondersLiveKpiCard extends StatelessWidget {
  const _RespondersLiveKpiCard({
    required this.controller,
    required this.responders,
    required this.myId,
  });

  final PulseBoardController controller;
  final List<Responder> responders;
  final int? myId;

  @override
  Widget build(BuildContext context) {
    final disconnectedCount = responders
        .where(controller.isResponderStale)
        .length;

    return BentoCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const Text(
                'Responders Live',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: PulseColors.inkMuted,
                ),
              ),
              const Spacer(),
              Text(
                '${responders.length}',
                style: monoStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: PulseColors.heroEnd,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (final r in responders) ...[
                  Builder(
                    builder: (context) {
                      final stale = controller.isResponderStale(r);
                      final statusText = stale
                          ? 'Disconnected (>15s)'
                          : presencePaletteFor(r.presence).label;
                      final dotColor = stale
                          ? PulseColors.sev3Accent
                          : presencePaletteFor(r.presence).dot;
                      return Tooltip(
                        message:
                            '${r.displayName}${r.id == myId ? ' (You)' : ''} · $statusText',
                        child: Padding(
                          padding: const EdgeInsets.only(right: 6),
                          child: Opacity(
                            opacity: stale ? 0.65 : 1.0,
                            child: ResponderAvatar(
                              name: r.displayName,
                              hexColor: r.avatarColorHex,
                              size: 32,
                              statusDotColor: dotColor,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            disconnectedCount > 0
                ? '$disconnectedCount disconnected · stale locks reclaimable'
                : responders.map((r) => r.displayName).join(', '),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: disconnectedCount > 0
                  ? PulseColors.sev3Text
                  : PulseColors.inkSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _YourStatusKpiCard extends StatelessWidget {
  const _YourStatusKpiCard({
    required this.current,
    required this.busy,
    required this.onSelected,
  });

  final PresenceStatus current;
  final bool busy;
  final ValueChanged<PresenceStatus> onSelected;

  @override
  Widget build(BuildContext context) {
    return BentoCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'Your Status',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: PulseColors.inkMuted,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final status in const [
                PresenceStatus.investigating,
                PresenceStatus.deployingFix,
                PresenceStatus.allClear,
              ])
                _PresencePill(
                  status: status,
                  selected: current == status,
                  busy: busy,
                  onTap: () => onSelected(status),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PresencePill extends StatelessWidget {
  const _PresencePill({
    required this.status,
    required this.selected,
    required this.busy,
    required this.onTap,
  });

  final PresenceStatus status;
  final bool selected;
  final bool busy;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = presencePaletteFor(status);
    return InkWell(
      onTap: busy || selected ? null : onTap,
      borderRadius: BorderRadius.circular(999),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
        decoration: BoxDecoration(
          color: selected ? p.background : PulseColors.surfaceMuted,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: selected ? p.border : PulseColors.border,
            width: selected ? 1.3 : 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 6.5,
              height: 6.5,
              decoration: BoxDecoration(color: p.dot, shape: BoxShape.circle),
            ),
            const SizedBox(width: 5),
            Text(
              p.label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
                color: selected ? p.text : PulseColors.inkSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PaneSwitchTab extends StatelessWidget {
  const _PaneSwitchTab({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(vertical: 9),
          decoration: BoxDecoration(
            color: selected ? PulseColors.heroEnd : Colors.transparent,
            borderRadius: BorderRadius.circular(9),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: selected ? Colors.white : PulseColors.inkSecondary,
            ),
          ),
        ),
      ),
    );
  }
}

class _ActionQueueBentoCard extends StatelessWidget {
  const _ActionQueueBentoCard({
    super.key,
    required this.controller,
    required this.tasks,
    required this.totalCount,
    required this.completedCount,
    required this.openCount,
    required this.myId,
    required this.filter,
    required this.pendingTaskIds,
    required this.isAddingTask,
    required this.taskController,
    required this.scrollableBody,
    required this.onFilterChanged,
    required this.onAddTask,
    required this.onClaim,
    required this.onRelease,
    required this.onComplete,
    required this.onRequestBackup,
    required this.onTakeOver,
    required this.onReclaimStale,
  });

  final PulseBoardController controller;
  final List<ActionTask> tasks;
  final int totalCount;
  final int completedCount;
  final int openCount;
  final int? myId;
  final _TaskFilter filter;
  final Set<int> pendingTaskIds;
  final bool isAddingTask;
  final TextEditingController taskController;
  final bool scrollableBody;
  final ValueChanged<_TaskFilter> onFilterChanged;
  final VoidCallback onAddTask;
  final ValueChanged<ActionTask> onClaim;
  final ValueChanged<ActionTask> onRelease;
  final ValueChanged<ActionTask> onComplete;
  final ValueChanged<ActionTask> onRequestBackup;
  final ValueChanged<ActionTask> onTakeOver;
  final ValueChanged<ActionTask> onReclaimStale;

  @override
  Widget build(BuildContext context) {
    final listContent = tasks.isEmpty
        ? const Padding(
            padding: EdgeInsets.all(32),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.task_alt_rounded,
                    size: 32,
                    color: PulseColors.inkMuted,
                  ),
                  SizedBox(height: 8),
                  Text(
                    'No action items match this filter.',
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      color: PulseColors.inkMuted,
                    ),
                  ),
                ],
              ),
            ),
          )
        : ListView.separated(
            shrinkWrap: !scrollableBody,
            physics: scrollableBody
                ? null
                : const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.all(16),
            itemCount: tasks.length,
            separatorBuilder: (_, _) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final task = tasks[index];
              return _ActionTaskRow(
                task: task,
                myId: myId,
                busy: task.id != null && pendingTaskIds.contains(task.id),
                isStaleLock: controller.isTaskLockStale(task),
                onClaim: () => onClaim(task),
                onRelease: () => onRelease(task),
                onComplete: () => onComplete(task),
                onRequestBackup: () => onRequestBackup(task),
                onTakeOver: () => onTakeOver(task),
                onReclaimStale: () => onReclaimStale(task),
              );
            },
          );

    return BentoCard(
      radius: 18,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Text(
                      'Action Queue',
                      style: TextStyle(
                        fontSize: 16.5,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.35,
                        color: PulseColors.ink,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: PulseColors.surfaceSubtle,
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(color: PulseColors.border),
                      ),
                      child: Text(
                        '$openCount open',
                        style: monoStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: PulseColors.inkSecondary,
                        ),
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '$completedCount / $totalCount done',
                      style: monoStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        color: completedCount == totalCount && totalCount > 0
                            ? PulseColors.clearText
                            : PulseColors.inkMuted,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final entry in const [
                      (_TaskFilter.all, 'All'),
                      (_TaskFilter.open, 'Open'),
                      (_TaskFilter.mine, 'Mine'),
                      (_TaskFilter.done, 'Done'),
                    ])
                      InkWell(
                        onTap: () => onFilterChanged(entry.$1),
                        borderRadius: BorderRadius.circular(999),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 11,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: filter == entry.$1
                                ? PulseColors.heroEnd
                                : PulseColors.surfaceMuted,
                            borderRadius: BorderRadius.circular(999),
                            border: Border.all(
                              color: filter == entry.$1
                                  ? PulseColors.heroEnd
                                  : PulseColors.border,
                            ),
                          ),
                          child: Text(
                            entry.$2,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: filter == entry.$1
                                  ? Colors.white
                                  : PulseColors.inkSecondary,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: PulseColors.border),
          if (scrollableBody) Expanded(child: listContent) else listContent,
          const Divider(height: 1, color: PulseColors.border),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: taskController,
                    enabled: !isAddingTask,
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) => onAddTask(),
                    decoration: const InputDecoration(
                      hintText: '+ Add action item…',
                      isDense: true,
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 13,
                        vertical: 12,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                SizedBox(
                  height: 42,
                  child: FilledButton.icon(
                    onPressed: isAddingTask ? null : onAddTask,
                    style: FilledButton.styleFrom(
                      backgroundColor: PulseColors.heroEnd,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(11),
                      ),
                    ),
                    icon: isAddingTask
                        ? const SizedBox(
                            width: 14,
                            height: 14,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Icon(Icons.add_rounded, size: 18),
                    label: const Text(
                      'Add',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionTaskRow extends StatelessWidget {
  const _ActionTaskRow({
    required this.task,
    required this.myId,
    required this.busy,
    required this.isStaleLock,
    required this.onClaim,
    required this.onRelease,
    required this.onComplete,
    required this.onRequestBackup,
    required this.onTakeOver,
    required this.onReclaimStale,
  });

  final ActionTask task;
  final int? myId;
  final bool busy;
  final bool isStaleLock;
  final VoidCallback onClaim;
  final VoidCallback onRelease;
  final VoidCallback onComplete;
  final VoidCallback onRequestBackup;
  final VoidCallback onTakeOver;
  final VoidCallback onReclaimStale;

  @override
  Widget build(BuildContext context) {
    final isOpen = task.status == TaskStatus.open;
    final isDone = task.status == TaskStatus.completed;
    final isMine =
        task.status == TaskStatus.claimed && task.claimedById == myId;
    final isLockedByOther =
        task.status == TaskStatus.claimed && task.claimedById != myId;
    final needsBackup =
        task.backupRequested && task.status == TaskStatus.claimed;

    final Color bg = needsBackup
        ? PulseColors.sev1Bg.withValues(alpha: 0.65)
        : (isMine
              ? PulseColors.clearBg.withValues(alpha: 0.55)
              : (isStaleLock
                    ? PulseColors.sev3Bg
                    : (isDone || isLockedByOther
                          ? PulseColors.surfaceMuted
                          : PulseColors.surface)));
    final Color border = needsBackup
        ? PulseColors.sev1Border
        : (isMine
              ? PulseColors.clearBorder
              : (isStaleLock
                    ? PulseColors.sev3Border
                    : (isDone ? PulseColors.clearBorder : PulseColors.border)));

    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(13),
        border: Border.all(
          color: border,
          width: (isMine || needsBackup || isStaleLock) ? 1.5 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 32,
                height: 32,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isDone
                      ? PulseColors.clearBg
                      : (needsBackup
                            ? PulseColors.surface
                            : (isMine
                                  ? PulseColors.surface
                                  : PulseColors.surfaceSubtle)),
                  borderRadius: BorderRadius.circular(9),
                  border: Border.all(
                    color: needsBackup
                        ? PulseColors.sev1Border
                        : (isDone || isMine
                              ? PulseColors.clearBorder
                              : (isStaleLock
                                    ? PulseColors.sev3Border
                                    : PulseColors.border)),
                  ),
                ),
                child: Icon(
                  isDone
                      ? Icons.check_rounded
                      : (needsBackup
                            ? Icons.sos_rounded
                            : (isStaleLock
                                  ? Icons.warning_amber_rounded
                                  : (isLockedByOther
                                        ? Icons.lock_rounded
                                        : (isMine
                                              ? Icons.bolt_rounded
                                              : Icons
                                                    .radio_button_unchecked_rounded)))),
                  size: 16,
                  color: isDone || isMine && !needsBackup
                      ? PulseColors.clearText
                      : (needsBackup
                            ? PulseColors.sev1
                            : (isStaleLock
                                  ? PulseColors.sev3Text
                                  : (isLockedByOther
                                        ? PulseColors.inkSecondary
                                        : PulseColors.inkMuted))),
                ),
              ),
              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      task.title,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: isDone
                            ? PulseColors.inkMuted
                            : (isLockedByOther && !needsBackup && !isStaleLock
                                  ? PulseColors.inkSecondary
                                  : PulseColors.ink),
                        decoration: isDone ? TextDecoration.lineThrough : null,
                      ),
                    ),
                    const SizedBox(height: 5),
                    if (isOpen)
                      const Text(
                        'Open · Atomic lock available',
                        style: TextStyle(
                          fontSize: 12,
                          color: PulseColors.inkMuted,
                        ),
                      )
                    else if (isMine)
                      Text(
                        needsBackup
                            ? 'Backup requested · Waiting for a teammate to take over'
                            : 'Claimed by You · Done, Release, or Request Backup',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: needsBackup
                              ? PulseColors.sev1Text
                              : PulseColors.clearText,
                        ),
                      )
                    else if (isLockedByOther && isStaleLock)
                      Text(
                        '${task.claimedByName ?? 'Responder'} appears disconnected (>15s)',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: PulseColors.sev3Text,
                        ),
                      )
                    else if (isLockedByOther)
                      Wrap(
                        spacing: 6,
                        runSpacing: 4,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: PulseColors.surface,
                              borderRadius: BorderRadius.circular(999),
                              border: Border.all(
                                color: needsBackup
                                    ? PulseColors.sev1Border
                                    : PulseColors.borderStrong,
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  needsBackup
                                      ? Icons.sos_rounded
                                      : Icons.lock_outline_rounded,
                                  size: 12,
                                  color: needsBackup
                                      ? PulseColors.sev1
                                      : PulseColors.inkSecondary,
                                ),
                                const SizedBox(width: 5),
                                Text(
                                  needsBackup
                                      ? 'Backup requested · ${task.claimedByName ?? 'Responder'}'
                                      : 'Claimed by ${task.claimedByName ?? 'Responder'}',
                                  style: TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w700,
                                    color: needsBackup
                                        ? PulseColors.sev1Text
                                        : PulseColors.inkSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      )
                    else if (isDone)
                      Text(
                        'Completed by ${task.claimedByName ?? 'Team'}'
                        '${task.completedAt != null ? ' · ${formatClockTime(task.completedAt!)}' : ''}',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: PulseColors.clearText,
                        ),
                      ),
                  ],
                ),
              ),

              const SizedBox(width: 10),

              if (busy)
                const SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: PulseColors.heroEnd,
                  ),
                )
              else if (isOpen)
                OutlinedButton(
                  onPressed: onClaim,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: PulseColors.heroEnd,
                    backgroundColor: PulseColors.surface,
                    side: const BorderSide(color: PulseColors.borderStrong),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(9),
                    ),
                  ),
                  child: const Text(
                    'Claim',
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                )
              else if (isLockedByOther && needsBackup)
                FilledButton.icon(
                  onPressed: onTakeOver,
                  style: FilledButton.styleFrom(
                    backgroundColor: PulseColors.sev1,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(9),
                    ),
                  ),
                  icon: const Icon(Icons.swap_horiz_rounded, size: 15),
                  label: const Text(
                    'Take Over',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800),
                  ),
                )
              else if (isLockedByOther && isStaleLock)
                OutlinedButton.icon(
                  onPressed: onReclaimStale,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: PulseColors.sev3Text,
                    backgroundColor: PulseColors.surface,
                    side: const BorderSide(
                      color: PulseColors.sev3Accent,
                      width: 1.3,
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 8,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(9),
                    ),
                  ),
                  icon: const Icon(Icons.lock_open_rounded, size: 14),
                  label: const Text(
                    'Stale Lock · Reclaim',
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
            ],
          ),

          // Owner actions neatly tucked underneath when Claimed by You
          if (isMine && !busy) ...[
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              alignment: WrapAlignment.end,
              children: [
                if (!needsBackup)
                  OutlinedButton.icon(
                    onPressed: onRequestBackup,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: PulseColors.sev1Text,
                      backgroundColor: PulseColors.surface,
                      side: const BorderSide(color: PulseColors.sev1Border),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 7,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    icon: const Icon(Icons.sos_rounded, size: 14),
                    label: const Text(
                      'Request Backup',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                TextButton(
                  onPressed: onRelease,
                  style: TextButton.styleFrom(
                    foregroundColor: PulseColors.inkSecondary,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 7,
                    ),
                  ),
                  child: const Text(
                    'Release',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
                  ),
                ),
                FilledButton(
                  onPressed: onComplete,
                  style: FilledButton.styleFrom(
                    backgroundColor: PulseColors.clear,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'Done',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _AuditTimelineBentoCard extends StatelessWidget {
  const _AuditTimelineBentoCard({
    super.key,
    required this.events,
    required this.scrollableBody,
  });

  final List<TimelineEvent> events;
  final bool scrollableBody;

  @override
  Widget build(BuildContext context) {
    final timelineBody = events.isEmpty
        ? const Padding(
            padding: EdgeInsets.all(28),
            child: Center(
              child: Text(
                'No audit events yet.',
                style: TextStyle(fontSize: 13, color: PulseColors.inkMuted),
              ),
            ),
          )
        : ListView.builder(
            shrinkWrap: !scrollableBody,
            physics: scrollableBody
                ? null
                : const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
            itemCount: events.length,
            itemBuilder: (context, index) {
              return _TimelineRailItem(
                event: events[index],
                isLast: index == events.length - 1,
              );
            },
          );

    return BentoCard(
      radius: 18,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 14),
            child: Row(
              children: [
                const Text(
                  'Immutable Audit Timeline',
                  style: TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.3,
                    color: PulseColors.ink,
                  ),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: PulseColors.surfaceSubtle,
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(color: PulseColors.border),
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
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                          color: PulseColors.inkSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: PulseColors.border),
          if (scrollableBody) Expanded(child: timelineBody) else timelineBody,
        ],
      ),
    );
  }
}

class _TimelineRailItem extends StatelessWidget {
  const _TimelineRailItem({required this.event, required this.isLast});

  final TimelineEvent event;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final dotColor = timelineDotColorFor(event.eventType);

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 18,
            child: Column(
              children: [
                const SizedBox(height: 5),
                Container(
                  width: 9,
                  height: 9,
                  decoration: BoxDecoration(
                    color: dotColor,
                    shape: BoxShape.circle,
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
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    event.summary,
                    style: const TextStyle(
                      fontSize: 13.2,
                      height: 1.35,
                      fontWeight: FontWeight.w600,
                      color: PulseColors.ink,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        formatClockTime(event.createdAt),
                        style: monoStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: PulseColors.inkMuted,
                        ),
                      ),
                      if (event.previousValue != null && event.newValue != null)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: PulseColors.surfaceMuted,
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
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
