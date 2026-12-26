import 'dart:async';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:saathicare_client/saathicare_client.dart';

import '../theme/saathi_theme.dart';

/// Ordered statuses matching the server's strict forward-only lifecycle.
const List<BookingStatus> kOrderedStatuses = [
  BookingStatus.requested,
  BookingStatus.accepted,
  BookingStatus.reached,
  BookingStatus.inQueue,
  BookingStatus.withDoctor,
  BookingStatus.done,
];

String statusLabel(BookingStatus status) {
  switch (status) {
    case BookingStatus.requested:
      return 'Requested';
    case BookingStatus.accepted:
      return 'Accepted';
    case BookingStatus.reached:
      return 'Reached';
    case BookingStatus.inQueue:
      return 'In queue';
    case BookingStatus.withDoctor:
      return 'With doctor';
    case BookingStatus.done:
      return 'Done';
  }
}

String statusSubtitle(BookingStatus status, {String? helperName}) {
  final helper = helperName?.trim().isNotEmpty == true
      ? helperName!.trim()
      : 'Your companion';
  switch (status) {
    case BookingStatus.requested:
      return 'Matching with an available hospital companion.';
    case BookingStatus.accepted:
      return '$helper has accepted and is preparing for the visit.';
    case BookingStatus.reached:
      return '$helper has reached the hospital and greeted the patient.';
    case BookingStatus.inQueue:
      return 'Checked in and waiting smoothly in the OPD queue.';
    case BookingStatus.withDoctor:
      return 'Currently inside the consultation with the doctor.';
    case BookingStatus.done:
      return 'Visit complete! Everything went smoothly.';
  }
}

IconData statusIcon(BookingStatus status) {
  switch (status) {
    case BookingStatus.requested:
      return Icons.schedule_rounded;
    case BookingStatus.accepted:
      return Icons.handshake_rounded;
    case BookingStatus.reached:
      return Icons.local_hospital_rounded;
    case BookingStatus.inQueue:
      return Icons.groups_rounded;
    case BookingStatus.withDoctor:
      return Icons.medical_services_rounded;
    case BookingStatus.done:
      return Icons.check_circle_rounded;
  }
}

BookingStatus? nextStatusFor(BookingStatus status) {
  final idx = kOrderedStatuses.indexOf(status);
  if (idx < 0 || idx >= kOrderedStatuses.length - 1) return null;
  return kOrderedStatuses[idx + 1];
}

String formatVisitDateTime(DateTime utcTime) {
  final dt = utcTime.toLocal();
  const months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];
  final now = DateTime.now();
  final isToday =
      dt.year == now.year && dt.month == now.month && dt.day == now.day;
  final tomorrow = now.add(const Duration(days: 1));
  final isTomorrow = dt.year == tomorrow.year &&
      dt.month == tomorrow.month &&
      dt.day == tomorrow.day;

  final dayPart = isToday
      ? 'Today'
      : isTomorrow
          ? 'Tomorrow'
          : '${dt.day} ${months[dt.month - 1]} ${dt.year}';
  return '$dayPart • ${formatClockTime(utcTime)}';
}

String formatClockTime(DateTime utcTime) {
  final dt = utcTime.toLocal();
  final hour24 = dt.hour;
  final hour12 = hour24 == 0
      ? 12
      : hour24 > 12
          ? hour24 - 12
          : hour24;
  final minute = dt.minute.toString().padLeft(2, '0');
  final period = hour24 >= 12 ? 'PM' : 'AM';
  return '$hour12:$minute $period';
}

/// Extracts a clean, user-friendly message from any thrown error.
String friendlyErrorMessage(Object error) {
  if (error is BookingException) {
    return error.message;
  }
  final text = error.toString();
  if (text.contains('SocketException') ||
      text.contains('Failed host lookup') ||
      text.contains('ClientException') ||
      text.contains('XMLHttpRequest')) {
    return 'Could not reach the SaathiCare server. Check your internet and try again.';
  }
  return 'Something went wrong. Please try again in a moment.';
}

/// Centered max-width container so pages look sharp on both phones and laptops.
class ResponsiveContainer extends StatelessWidget {
  const ResponsiveContainer({
    super.key,
    required this.child,
    this.maxWidth = 1120,
    this.padding = const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
  });

  final Widget child;
  final double maxWidth;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Padding(
          padding: padding,
          child: child,
        ),
      ),
    );
  }
}

/// Smooth staggered fade + slide entrance animation for cards and sections.
class GentleReveal extends StatefulWidget {
  const GentleReveal({
    super.key,
    required this.child,
    this.delayMs = 0,
    this.offsetY = 20,
  });

  final Widget child;
  final int delayMs;
  final double offsetY;

  @override
  State<GentleReveal> createState() => _GentleRevealState();
}

class _GentleRevealState extends State<GentleReveal>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 520),
  );
  late final Animation<double> _opacity = CurvedAnimation(
    parent: _controller,
    curve: Curves.easeOutCubic,
  );
  late final Animation<Offset> _slide = Tween<Offset>(
    begin: Offset(0, widget.offsetY),
    end: Offset.zero,
  ).animate(
    CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
  );

  Timer? _delayTimer;

  @override
  void initState() {
    super.initState();
    if (widget.delayMs <= 0) {
      _controller.forward();
    } else {
      _delayTimer = Timer(Duration(milliseconds: widget.delayMs), () {
        if (mounted) _controller.forward();
      });
    }
  }

  @override
  void dispose() {
    _delayTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Opacity(
          opacity: _opacity.value,
          child: Transform.translate(
            offset: _slide.value,
            child: child,
          ),
        );
      },
      child: widget.child,
    );
  }
}

/// Card that gently lifts and deepens its shadow on desktop hover.
class HoverLiftCard extends StatefulWidget {
  const HoverLiftCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(22),
    this.borderRadius = 22,
    this.color = Colors.white,
    this.borderColor,
    this.hoverBorderColor,
  });

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;
  final double borderRadius;
  final Color color;
  final Color? borderColor;
  final Color? hoverBorderColor;

  @override
  State<HoverLiftCard> createState() => _HoverLiftCardState();
}

class _HoverLiftCardState extends State<HoverLiftCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(widget.borderRadius);
    final baseBorder = widget.borderColor ?? SaathiColors.border;
    final activeBorder = widget.hoverBorderColor ?? SaathiColors.borderStrong;

    return MouseRegion(
      cursor: widget.onTap != null
          ? SystemMouseCursors.click
          : SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        transform: Matrix4.translationValues(0, _hovered ? -4 : 0, 0),
        decoration: BoxDecoration(
          color: widget.color,
          borderRadius: radius,
          border: Border.all(
            color: _hovered ? activeBorder : baseBorder,
          ),
          boxShadow: [
            BoxShadow(
              color: SaathiColors.teal.withValues(alpha: _hovered ? 0.13 : 0.04),
              blurRadius: _hovered ? 26 : 12,
              offset: Offset(0, _hovered ? 12 : 4),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: radius,
          child: InkWell(
            onTap: widget.onTap,
            borderRadius: radius,
            child: Padding(
              padding: widget.padding,
              child: widget.child,
            ),
          ),
        ),
      ),
    );
  }
}

/// Gentle continuous floating wrapper used for the hero preview card.
class GentleFloat extends StatefulWidget {
  const GentleFloat({
    super.key,
    required this.child,
    this.amplitude = 6,
  });

  final Widget child;
  final double amplitude;

  @override
  State<GentleFloat> createState() => _GentleFloatState();
}

class _GentleFloatState extends State<GentleFloat>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 3400),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final curve = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOutSine,
    );
    return AnimatedBuilder(
      animation: curve,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, -widget.amplitude * curve.value),
          child: child,
        );
      },
      child: widget.child,
    );
  }
}

/// Elastic animated checkmark badge for booking success & completion moments.
class AnimatedCheckBadge extends StatefulWidget {
  const AnimatedCheckBadge({
    super.key,
    this.size = 76,
    this.color = SaathiColors.teal,
    this.backgroundColor = SaathiColors.tealLight,
  });

  final double size;
  final Color color;
  final Color backgroundColor;

  @override
  State<AnimatedCheckBadge> createState() => _AnimatedCheckBadgeState();
}

class _AnimatedCheckBadgeState extends State<AnimatedCheckBadge>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 680),
  )..forward();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scale = CurvedAnimation(
      parent: _controller,
      curve: Curves.elasticOut,
    );
    return ScaleTransition(
      scale: scale,
      child: Container(
        width: widget.size,
        height: widget.size,
        decoration: BoxDecoration(
          color: widget.backgroundColor,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: widget.color.withValues(alpha: 0.2),
              blurRadius: 20,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Icon(
          Icons.check_rounded,
          color: widget.color,
          size: widget.size * 0.52,
        ),
      ),
    );
  }
}

/// Brand mark used in the navigation bar and footer.
class SaathiBrandLogo extends StatelessWidget {
  const SaathiBrandLogo({
    super.key,
    this.onTap,
    this.showSubtitle = true,
  });

  final VoidCallback? onTap;
  final bool showSubtitle;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [SaathiColors.teal, SaathiColors.tealMid],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: SaathiColors.teal.withValues(alpha: 0.28),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Icon(
                Icons.volunteer_activism_rounded,
                color: Colors.white,
                size: 21,
              ),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'SaathiCare',
                  style: TextStyle(
                    color: SaathiColors.ink,
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.45,
                    height: 1.05,
                  ),
                ),
                if (showSubtitle)
                  const Text(
                    'Hospital Companion Care',
                    style: TextStyle(
                      color: SaathiColors.inkMuted,
                      fontSize: 10.5,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.1,
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Soft pulsing connection status pill showing Live updates vs 5s auto-refresh.
class ConnectionBadge extends StatefulWidget {
  const ConnectionBadge({
    super.key,
    required this.isLiveStream,
    this.isConnecting = false,
  });

  final bool isLiveStream;
  final bool isConnecting;

  @override
  State<ConnectionBadge> createState() => _ConnectionBadgeState();
}

class _ConnectionBadgeState extends State<ConnectionBadge>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1200),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bg = widget.isLiveStream
        ? SaathiColors.tealLight
        : widget.isConnecting
            ? SaathiColors.tealSoft
            : SaathiColors.warningLight;
    final fg = widget.isLiveStream
        ? SaathiColors.tealDark
        : widget.isConnecting
            ? SaathiColors.inkMuted
            : SaathiColors.warning;
    final label = widget.isConnecting
        ? 'Connecting...'
        : widget.isLiveStream
            ? 'Live updates'
            : 'Auto-refresh (5s)';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedBuilder(
            animation: _controller,
            builder: (context, _) {
              final scale = 0.85 + 0.35 * _controller.value;
              return Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 12 * scale,
                    height: 12 * scale,
                    decoration: BoxDecoration(
                      color: fg.withValues(alpha: 0.25 * (1 - _controller.value)),
                      shape: BoxShape.circle,
                    ),
                  ),
                  Container(
                    width: 7.5,
                    height: 7.5,
                    decoration: BoxDecoration(color: fg, shape: BoxShape.circle),
                  ),
                ],
              );
            },
          ),
          const SizedBox(width: 7),
          Text(
            label,
            style: TextStyle(
              color: fg,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

/// Reusable animated status pill badge.
class StatusPill extends StatelessWidget {
  const StatusPill({super.key, required this.status});

  final BookingStatus status;

  @override
  Widget build(BuildContext context) {
    final isDone = status == BookingStatus.done;
    final isRequested = status == BookingStatus.requested;
    final bg = isDone
        ? SaathiColors.successLight
        : isRequested
            ? SaathiColors.coralLight
            : SaathiColors.tealLight;
    final fg = isDone
        ? SaathiColors.success
        : isRequested
            ? SaathiColors.coralDark
            : SaathiColors.tealDark;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(statusIcon(status), size: 15, color: fg),
          const SizedBox(width: 6),
          Text(
            statusLabel(status),
            style: TextStyle(
              color: fg,
              fontSize: 12.5,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

/// Animated linear progress indicator across the 6 visit milestones.
class VisitProgressBar extends StatelessWidget {
  const VisitProgressBar({super.key, required this.status});

  final BookingStatus status;

  @override
  Widget build(BuildContext context) {
    final index = kOrderedStatuses.indexOf(status);
    final progress = (index + 1) / kOrderedStatuses.length;
    final isDone = status == BookingStatus.done;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Text(
              'Step ${index + 1} of ${kOrderedStatuses.length}',
              style: const TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w800,
                color: SaathiColors.ink,
              ),
            ),
            const Spacer(),
            Text(
              '${(progress * 100).round()}% complete',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: isDone ? SaathiColors.success : SaathiColors.tealDark,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: SizedBox(
            height: 8,
            child: Stack(
              children: [
                Container(color: SaathiColors.tealLight),
                TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: progress),
                  duration: const Duration(milliseconds: 520),
                  curve: Curves.easeOutCubic,
                  builder: (context, value, _) {
                    return FractionallySizedBox(
                      widthFactor: value.clamp(0.0, 1.0),
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: isDone
                                ? const [SaathiColors.success, Color(0xFF22C55E)]
                                : const [SaathiColors.teal, SaathiColors.tealMid],
                          ),
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// Reusable friendly error banner with optional retry action.
class ErrorBanner extends StatelessWidget {
  const ErrorBanner({
    super.key,
    required this.message,
    this.onRetry,
    this.onDismiss,
  });

  final String message;
  final VoidCallback? onRetry;
  final VoidCallback? onDismiss;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: SaathiColors.dangerLight,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: SaathiColors.danger.withValues(alpha: 0.28),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.error_outline_rounded,
            color: SaathiColors.danger,
            size: 20,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(
                color: SaathiColors.danger,
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
                height: 1.4,
              ),
            ),
          ),
          if (onRetry != null) ...[
            const SizedBox(width: 8),
            TextButton(
              onPressed: onRetry,
              style: TextButton.styleFrom(
                foregroundColor: SaathiColors.danger,
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                minimumSize: Size.zero,
              ),
              child: const Text('Retry'),
            ),
          ],
          if (onDismiss != null)
            IconButton(
              onPressed: onDismiss,
              icon: const Icon(Icons.close_rounded, size: 18),
              color: SaathiColors.danger,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
            ),
        ],
      ),
    );
  }
}

/// Animated vertical timeline showing all 6 steps and recorded timestamps.
class VisitTimeline extends StatefulWidget {
  const VisitTimeline({
    super.key,
    required this.currentStatus,
    this.createdAt,
    this.acceptedAt,
    this.reachedAt,
    this.inQueueAt,
    this.withDoctorAt,
    this.doneAt,
    this.helperName,
    this.compact = false,
  });

  final BookingStatus currentStatus;
  final DateTime? createdAt;
  final DateTime? acceptedAt;
  final DateTime? reachedAt;
  final DateTime? inQueueAt;
  final DateTime? withDoctorAt;
  final DateTime? doneAt;
  final String? helperName;
  final bool compact;

  @override
  State<VisitTimeline> createState() => _VisitTimelineState();
}

class _VisitTimelineState extends State<VisitTimeline>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  DateTime? _timestampFor(BookingStatus status) {
    switch (status) {
      case BookingStatus.requested:
        return widget.createdAt;
      case BookingStatus.accepted:
        return widget.acceptedAt;
      case BookingStatus.reached:
        return widget.reachedAt;
      case BookingStatus.inQueue:
        return widget.inQueueAt;
      case BookingStatus.withDoctor:
        return widget.withDoctorAt;
      case BookingStatus.done:
        return widget.doneAt;
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentIndex = kOrderedStatuses.indexOf(widget.currentStatus);

    return Column(
      children: List.generate(kOrderedStatuses.length, (idx) {
        final step = kOrderedStatuses[idx];
        final isCompleted = idx < currentIndex ||
            (widget.currentStatus == BookingStatus.done && idx == currentIndex);
        final isActive =
            idx == currentIndex && widget.currentStatus != BookingStatus.done;
        final isLast = idx == kOrderedStatuses.length - 1;
        final ts = _timestampFor(step);

        final circleColor = isCompleted
            ? SaathiColors.teal
            : isActive
                ? SaathiColors.coral
                : Colors.white;
        final iconColor = (isCompleted || isActive)
            ? Colors.white
            : SaathiColors.inkMuted.withValues(alpha: 0.45);
        final borderColor = (isCompleted || isActive)
            ? circleColor
            : SaathiColors.border;

        return IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                width: widget.compact ? 32 : 38,
                child: Column(
                  children: [
                    AnimatedBuilder(
                      animation: _pulse,
                      builder: (context, child) {
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 350),
                          curve: Curves.easeOutCubic,
                          width: widget.compact ? 28 : 35,
                          height: widget.compact ? 28 : 35,
                          decoration: BoxDecoration(
                            color: circleColor,
                            shape: BoxShape.circle,
                            border: Border.all(color: borderColor, width: 2),
                            boxShadow: isActive
                                ? [
                                    BoxShadow(
                                      color: SaathiColors.coral.withValues(
                                        alpha: 0.25 + 0.25 * _pulse.value,
                                      ),
                                      blurRadius: 8 + 8 * _pulse.value,
                                      spreadRadius: 1 + 2 * _pulse.value,
                                    ),
                                  ]
                                : null,
                          ),
                          child: child,
                        );
                      },
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 260),
                        child: Icon(
                          isCompleted ? Icons.check_rounded : statusIcon(step),
                          key: ValueKey('${step.name}-$isCompleted'),
                          size: widget.compact ? 15 : 17,
                          color: iconColor,
                        ),
                      ),
                    ),
                    if (!isLast)
                      Expanded(
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 420),
                          width: 3,
                          margin: const EdgeInsets.symmetric(vertical: 3),
                          decoration: BoxDecoration(
                            color: idx < currentIndex
                                ? SaathiColors.teal
                                : SaathiColors.border,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    bottom: isLast ? 0 : (widget.compact ? 13 : 20),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              statusLabel(step),
                              style: TextStyle(
                                fontSize: widget.compact ? 14 : 15.5,
                                fontWeight: (isActive || isCompleted)
                                    ? FontWeight.w800
                                    : FontWeight.w600,
                                color: (isActive || isCompleted)
                                    ? SaathiColors.ink
                                    : SaathiColors.inkMuted
                                        .withValues(alpha: 0.65),
                              ),
                            ),
                            if (!widget.compact && (isActive || isCompleted)) ...[
                              const SizedBox(height: 2),
                              Text(
                                statusSubtitle(
                                  step,
                                  helperName: widget.helperName,
                                ),
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: SaathiColors.inkMuted,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                      if (ts != null) ...[
                        const SizedBox(width: 10),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 9,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: isActive
                                ? SaathiColors.coralLight
                                : SaathiColors.tealSoft,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            formatClockTime(ts),
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: isActive
                                  ? SaathiColors.coralDark
                                  : SaathiColors.tealDark,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
