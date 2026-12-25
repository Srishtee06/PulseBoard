// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pulseboard_client/pulseboard_client.dart';

import '../state/pulseboard_controller.dart';
import '../theme/pulseboard_theme.dart';
import '../widgets/pulse_widgets.dart';

enum _LobbyMode { join, create }

/// Dark obsidian-to-emerald hero banner with 3 overlapping floating white bento cards.
///
/// Supports `?room=INC-XXXX` deep-link pre-fill and 1-click incident playbook
/// templates when starting a new war-room.
class RoomLobbyScreen extends StatefulWidget {
  const RoomLobbyScreen({super.key, required this.controller});

  final PulseBoardController controller;

  @override
  State<RoomLobbyScreen> createState() => _RoomLobbyScreenState();
}

class _RoomLobbyScreenState extends State<RoomLobbyScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _codeController = TextEditingController();
  final TextEditingController _titleController = TextEditingController();

  _LobbyMode _mode = _LobbyMode.join;
  PlaybookTemplate _selectedPlaybook = PlaybookTemplate.databaseOutage;
  bool _prefilledFromUrl = false;

  @override
  void initState() {
    super.initState();
    _readRoomQueryParam();
  }

  void _readRoomQueryParam() {
    final raw = Uri.base.queryParameters['room'];
    if (raw == null || raw.trim().isEmpty) return;
    final digits = raw.replaceAll(RegExp(r'\D'), '');
    if (digits.length == 4) {
      _codeController.text = digits;
      _mode = _LobbyMode.join;
      _prefilledFromUrl = true;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _codeController.dispose();
    _titleController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (widget.controller.isSubmittingEntry) return;
    FocusScope.of(context).unfocus();

    if (_mode == _LobbyMode.create) {
      await widget.controller.createRoom(
        displayName: _nameController.text,
        title: _titleController.text,
        playbook: _selectedPlaybook,
      );
    } else {
      await widget.controller.joinRoom(
        roomCode: _codeController.text,
        displayName: _nameController.text,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final screenWidth = MediaQuery.sizeOf(context).width;
    final isWide = screenWidth >= 860;
    final isFullDesktop = screenWidth >= 1120;
    final double heroHeight = isWide ? 360 : 310;

    return Scaffold(
      backgroundColor: PulseColors.canvas,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  height: heroHeight,
                  child: const HeroBannerBackdrop(),
                ),
                SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: isWide ? 28 : 16),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 1180),
                        child: Column(
                          children: [
                            const SizedBox(height: 18),

                            // Top pill navigation bar
                            Row(
                              children: [
                                const PulseBoardMark(
                                  compact: true,
                                  onDark: true,
                                ),
                                const Spacer(),
                                if (isWide) ...[
                                  HeroGlassPill(
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        const PulsingDot(
                                          color: PulseColors.clearBright,
                                          size: 5.5,
                                        ),
                                        const SizedBox(width: 6),
                                        Text(
                                          'Serverpod Streams Live',
                                          style: monoStyle(
                                            fontSize: 11,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                ],
                                HeroGlassPill(
                                  child: Text(
                                    'Track 01 · Here, Together',
                                    style: TextStyle(
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white.withValues(
                                        alpha: 0.9,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: isWide ? 44 : 32),

                            ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 680),
                              child: Column(
                                children: [
                                  Text(
                                    'Coordinate incidents in real time.',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: isFullDesktop
                                          ? 44
                                          : (isWide ? 36 : 29),
                                      height: 1.12,
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: isWide ? -1.2 : -0.8,
                                      color: Colors.white,
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  Text(
                                    'Share a 4-digit war-room code to sync severity, lock action items atomically, and close with an immutable post-mortem.',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: isWide ? 15 : 13.5,
                                      height: 1.48,
                                      fontWeight: FontWeight.w500,
                                      color: PulseColors.heroInkMuted,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            SizedBox(height: isWide ? 40 : 32),

                            if (isWide)
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Expanded(
                                    flex: 5,
                                    child: Padding(
                                      padding: EdgeInsets.only(top: 32),
                                      child: _SeverityPreviewCard(),
                                    ),
                                  ),
                                  SizedBox(width: isFullDesktop ? 20 : 14),
                                  Expanded(
                                    flex: 7,
                                    child: ConstrainedBox(
                                      constraints: const BoxConstraints(
                                        maxWidth: 440,
                                      ),
                                      child: _EntryFormCard(
                                        controller: c,
                                        mode: _mode,
                                        selectedPlaybook: _selectedPlaybook,
                                        prefilledFromUrl: _prefilledFromUrl,
                                        nameController: _nameController,
                                        codeController: _codeController,
                                        titleController: _titleController,
                                        onModeChanged: (next) {
                                          setState(() => _mode = next);
                                          c.clearEntryError();
                                        },
                                        onPlaybookChanged: (playbook) {
                                          setState(
                                            () => _selectedPlaybook = playbook,
                                          );
                                        },
                                        onSubmit: _submit,
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: isFullDesktop ? 20 : 14),
                                  const Expanded(
                                    flex: 5,
                                    child: Padding(
                                      padding: EdgeInsets.only(top: 32),
                                      child: _MutexLocksPreviewCard(),
                                    ),
                                  ),
                                ],
                              )
                            else
                              Column(
                                children: [
                                  ConstrainedBox(
                                    constraints: const BoxConstraints(
                                      maxWidth: 440,
                                    ),
                                    child: _EntryFormCard(
                                      controller: c,
                                      mode: _mode,
                                      selectedPlaybook: _selectedPlaybook,
                                      prefilledFromUrl: _prefilledFromUrl,
                                      nameController: _nameController,
                                      codeController: _codeController,
                                      titleController: _titleController,
                                      onModeChanged: (next) {
                                        setState(() => _mode = next);
                                        c.clearEntryError();
                                      },
                                      onPlaybookChanged: (playbook) {
                                        setState(
                                          () => _selectedPlaybook = playbook,
                                        );
                                      },
                                      onSubmit: _submit,
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                  ConstrainedBox(
                                    constraints: const BoxConstraints(
                                      maxWidth: 440,
                                    ),
                                    child: const _SeverityPreviewCard(),
                                  ),
                                  const SizedBox(height: 14),
                                  ConstrainedBox(
                                    constraints: const BoxConstraints(
                                      maxWidth: 440,
                                    ),
                                    child: const _MutexLocksPreviewCard(),
                                  ),
                                ],
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 44),
          ],
        ),
      ),
    );
  }
}

class _EntryFormCard extends StatelessWidget {
  const _EntryFormCard({
    required this.controller,
    required this.mode,
    required this.selectedPlaybook,
    required this.prefilledFromUrl,
    required this.nameController,
    required this.codeController,
    required this.titleController,
    required this.onModeChanged,
    required this.onPlaybookChanged,
    required this.onSubmit,
  });

  final PulseBoardController controller;
  final _LobbyMode mode;
  final PlaybookTemplate selectedPlaybook;
  final bool prefilledFromUrl;
  final TextEditingController nameController;
  final TextEditingController codeController;
  final TextEditingController titleController;
  final ValueChanged<_LobbyMode> onModeChanged;
  final ValueChanged<PlaybookTemplate> onPlaybookChanged;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    return BentoCard(
      radius: 20,
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: PulseColors.surfaceSubtle,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: PulseColors.border),
            ),
            child: Row(
              children: [
                _ModeTab(
                  label: 'Join Room',
                  selected: mode == _LobbyMode.join,
                  onTap: () => onModeChanged(_LobbyMode.join),
                ),
                _ModeTab(
                  label: 'Start New Incident',
                  selected: mode == _LobbyMode.create,
                  onTap: () => onModeChanged(_LobbyMode.create),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          const _FieldLabel(text: 'Responder Name'),
          const SizedBox(height: 6),
          TextField(
            controller: nameController,
            enabled: !controller.isSubmittingEntry,
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.next,
            onChanged: (_) => controller.clearEntryError(),
            decoration: const InputDecoration(
              hintText: 'e.g., Alex or Maya',
              prefixIcon: Icon(
                Icons.person_outline_rounded,
                size: 19,
                color: PulseColors.inkMuted,
              ),
            ),
          ),
          const SizedBox(height: 16),

          AnimatedSize(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            child: mode == _LobbyMode.join
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const _FieldLabel(text: '4-Digit Room Code'),
                      const SizedBox(height: 6),
                      TextField(
                        controller: codeController,
                        enabled: !controller.isSubmittingEntry,
                        keyboardType: TextInputType.text,
                        textInputAction: TextInputAction.done,
                        textCapitalization: TextCapitalization.characters,
                        onSubmitted: (_) => onSubmit(),
                        onChanged: (_) => controller.clearEntryError(),
                        inputFormatters: [_RoomCodeInputFormatter()],
                        style: monoStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.8,
                        ),
                        decoration: InputDecoration(
                          hintText: '4021',
                          hintStyle: monoStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w500,
                            color: PulseColors.inkMuted,
                            letterSpacing: 1.8,
                          ),
                          prefixIcon: Padding(
                            padding: const EdgeInsets.only(left: 14, right: 6),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'INC-',
                                  style: monoStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    color: PulseColors.heroEnd,
                                    letterSpacing: 1.2,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          prefixIconConstraints: const BoxConstraints(
                            minWidth: 0,
                            minHeight: 0,
                          ),
                        ),
                      ),
                      if (prefilledFromUrl) ...[
                        const SizedBox(height: 10),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 11,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: PulseColors.clearBg,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: PulseColors.clearBorder),
                          ),
                          child: const Row(
                            children: [
                              Icon(
                                Icons.qr_code_2_rounded,
                                size: 15,
                                color: PulseColors.clearText,
                              ),
                              SizedBox(width: 7),
                              Expanded(
                                child: Text(
                                  'Room code pre-filled from invite link — enter your name to join.',
                                  style: TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w600,
                                    color: PulseColors.clearText,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const _FieldLabel(text: 'Incident Playbook'),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 7,
                        runSpacing: 7,
                        children: [
                          for (final playbook in const [
                            PlaybookTemplate.databaseOutage,
                            PlaybookTemplate.badDeployRollback,
                            PlaybookTemplate.eventOpsAvFailure,
                          ])
                            _PlaybookChip(
                              playbook: playbook,
                              selected: selectedPlaybook == playbook,
                              enabled: !controller.isSubmittingEntry,
                              onTap: () => onPlaybookChanged(playbook),
                            ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 11,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: PulseColors.clearBg,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: PulseColors.clearBorder),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.checklist_rounded,
                              size: 15,
                              color: PulseColors.clearText,
                            ),
                            const SizedBox(width: 7),
                            Expanded(
                              child: Text(
                                'Seeds 4 tasks: ${playbookSubtitleFor(selectedPlaybook)}',
                                style: const TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w600,
                                  color: PulseColors.clearText,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      const _FieldLabel(text: 'Incident Title (optional)'),
                      const SizedBox(height: 6),
                      TextField(
                        controller: titleController,
                        enabled: !controller.isSubmittingEntry,
                        textInputAction: TextInputAction.done,
                        onSubmitted: (_) => onSubmit(),
                        onChanged: (_) => controller.clearEntryError(),
                        decoration: InputDecoration(
                          hintText: playbookLabelFor(selectedPlaybook),
                          prefixIcon: const Icon(
                            Icons.bolt_rounded,
                            size: 19,
                            color: PulseColors.inkMuted,
                          ),
                        ),
                      ),
                    ],
                  ),
          ),

          if (controller.entryError != null) ...[
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: PulseColors.sev1Bg,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: PulseColors.sev1Border),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.error_outline_rounded,
                    size: 17,
                    color: PulseColors.sev1Text,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      controller.entryError!,
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: PulseColors.sev1Text,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],

          const SizedBox(height: 20),

          SizedBox(
            height: 48,
            child: FilledButton(
              onPressed: controller.isSubmittingEntry ? null : onSubmit,
              style: FilledButton.styleFrom(
                backgroundColor: PulseColors.heroEnd,
                foregroundColor: Colors.white,
                disabledBackgroundColor: PulseColors.heroEnd.withValues(
                  alpha: 0.55,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: controller.isSubmittingEntry
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.2,
                        color: Colors.white,
                      ),
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          mode == _LobbyMode.create
                              ? Icons.add_rounded
                              : Icons.arrow_forward_rounded,
                          size: 18,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          mode == _LobbyMode.create
                              ? 'Create Incident Room'
                              : 'Enter War-Room',
                          style: const TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w700,
                          ),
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

class _PlaybookChip extends StatelessWidget {
  const _PlaybookChip({
    required this.playbook,
    required this.selected,
    required this.enabled,
    required this.onTap,
  });

  final PlaybookTemplate playbook;
  final bool selected;
  final bool enabled;
  final VoidCallback onTap;

  IconData get _icon => switch (playbook) {
    PlaybookTemplate.databaseOutage => Icons.storage_rounded,
    PlaybookTemplate.badDeployRollback => Icons.rocket_launch_outlined,
    PlaybookTemplate.eventOpsAvFailure => Icons.mic_external_on_outlined,
  };

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: enabled ? onTap : null,
      borderRadius: BorderRadius.circular(999),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
        decoration: BoxDecoration(
          color: selected ? PulseColors.heroEnd : PulseColors.surfaceMuted,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: selected ? PulseColors.heroEnd : PulseColors.border,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              _icon,
              size: 14,
              color: selected ? PulseColors.clearBright : PulseColors.inkMuted,
            ),
            const SizedBox(width: 6),
            Text(
              playbookLabelFor(playbook),
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
                color: selected ? Colors.white : PulseColors.inkSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SeverityPreviewCard extends StatelessWidget {
  const _SeverityPreviewCard();

  @override
  Widget build(BuildContext context) {
    return BentoCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: PulseColors.sev1Bg,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: PulseColors.sev1Border),
                ),
                child: const Icon(
                  Icons.speed_rounded,
                  size: 18,
                  color: PulseColors.sev1,
                ),
              ),
              const SizedBox(width: 10),
              const Expanded(
                child: Text(
                  'Live Severity Sync',
                  style: TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w800,
                    color: PulseColors.ink,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Text(
            'Escalate SEV-3 to SEV-1 and watch every connected responder screen shift instantly with an immutable audit entry.',
            style: TextStyle(
              fontSize: 12.5,
              height: 1.45,
              color: PulseColors.inkSecondary,
            ),
          ),
          const SizedBox(height: 16),
          const Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              _MiniSevPill(
                label: 'SEV-3',
                bg: PulseColors.sev3Bg,
                border: PulseColors.sev3Border,
                text: PulseColors.sev3Text,
              ),
              _MiniSevPill(
                label: 'SEV-2',
                bg: PulseColors.sev2Bg,
                border: PulseColors.sev2Border,
                text: PulseColors.sev2Text,
              ),
              _MiniSevPill(
                label: 'SEV-1',
                bg: PulseColors.sev1,
                border: PulseColors.sev1,
                text: Colors.white,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: PulseColors.surfaceMuted,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: PulseColors.border),
            ),
            child: Row(
              children: [
                const PulsingDot(color: PulseColors.sev1, size: 5.5),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    'Alex: SEV-2 → SEV-1',
                    overflow: TextOverflow.ellipsis,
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
        ],
      ),
    );
  }
}

class _MutexLocksPreviewCard extends StatelessWidget {
  const _MutexLocksPreviewCard();

  @override
  Widget build(BuildContext context) {
    return BentoCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: PulseColors.clearBg,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: PulseColors.clearBorder),
                ),
                child: const Icon(
                  Icons.lock_outline_rounded,
                  size: 18,
                  color: PulseColors.clearText,
                ),
              ),
              const SizedBox(width: 10),
              const Expanded(
                child: Text(
                  'Atomic Task Locks',
                  style: TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w800,
                    color: PulseColors.ink,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Text(
            'PostgreSQL conditional UPDATE mutexes prevent duplicate work, with 1-tap backup handoffs and stale-lock recovery.',
            style: TextStyle(
              fontSize: 12.5,
              height: 1.45,
              color: PulseColors.inkSecondary,
            ),
          ),
          const SizedBox(height: 14),
          const _MiniTaskPreview(
            icon: Icons.lock_rounded,
            iconColor: PulseColors.inkSecondary,
            title: 'Rollback deploy',
            badge: 'Claimed by Maya',
            badgeBg: PulseColors.surfaceSubtle,
            badgeText: PulseColors.inkSecondary,
          ),
          const SizedBox(height: 8),
          const _MiniTaskPreview(
            icon: Icons.check_circle_rounded,
            iconColor: PulseColors.clear,
            title: 'Check DB pool',
            badge: 'Done',
            badgeBg: PulseColors.clearBg,
            badgeText: PulseColors.clearText,
          ),
        ],
      ),
    );
  }
}

class _MiniSevPill extends StatelessWidget {
  const _MiniSevPill({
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
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(7),
        border: Border.all(color: border),
      ),
      child: Text(
        label,
        style: monoStyle(
          fontSize: 10.5,
          fontWeight: FontWeight.w700,
          color: text,
        ),
      ),
    );
  }
}

class _MiniTaskPreview extends StatelessWidget {
  const _MiniTaskPreview({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.badge,
    required this.badgeBg,
    required this.badgeText,
  });

  final IconData icon;
  final Color iconColor;
  final String title;
  final String badge;
  final Color badgeBg;
  final Color badgeText;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: PulseColors.surfaceMuted,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: PulseColors.border),
      ),
      child: Row(
        children: [
          Icon(icon, size: 15, color: iconColor),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              title,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: PulseColors.ink,
              ),
            ),
          ),
          const SizedBox(width: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
            decoration: BoxDecoration(
              color: badgeBg,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              badge,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                color: badgeText,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ModeTab extends StatelessWidget {
  const _ModeTab({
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
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: selected ? PulseColors.surface : Colors.transparent,
            borderRadius: BorderRadius.circular(9),
            border: selected ? Border.all(color: PulseColors.border) : null,
            boxShadow: selected ? PulseColors.subtleShadow : null,
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
              color: selected ? PulseColors.ink : PulseColors.inkMuted,
            ),
          ),
        ),
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 12.5,
        fontWeight: FontWeight.w700,
        color: PulseColors.inkSecondary,
      ),
    );
  }
}

/// Allows typing `4021` or pasting `INC-4021` and extracts just the 4 digits.
class _RoomCodeInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final digitsOnly = newValue.text.replaceAll(RegExp(r'\D'), '');
    final clipped = digitsOnly.length > 4
        ? digitsOnly.substring(0, 4)
        : digitsOnly;
    return TextEditingValue(
      text: clipped,
      selection: TextSelection.collapsed(offset: clipped.length),
    );
  }
}
