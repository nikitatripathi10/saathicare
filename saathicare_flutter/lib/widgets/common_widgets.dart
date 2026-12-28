import 'dart:async';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:saathicare_client/saathicare_client.dart';

import '../theme/saathi_theme.dart';

/// Ordered active statuses matching the server's strict forward-only lifecycle.
const List<BookingStatus> kOrderedStatuses = [
  BookingStatus.requested,
  BookingStatus.accepted,
  BookingStatus.reached,
  BookingStatus.inQueue,
  BookingStatus.withDoctor,
  BookingStatus.done,
];

/// Returns category-tailored label for any [BookingStatus].
String statusLabel(BookingStatus status, {ServiceCategory? category}) {
  if (status == BookingStatus.cancelled) return 'Cancelled';
  final idx = kOrderedStatuses.indexOf(status);
  if (category != null && idx >= 0) {
    return categoryMetaFor(category).stepLabels[idx];
  }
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
    case BookingStatus.cancelled:
      return 'Cancelled';
  }
}

String statusSubtitle(
  BookingStatus status, {
  String? helperName,
  ServiceCategory category = ServiceCategory.hospital,
}) {
  final helper = helperName?.trim().isNotEmpty == true
      ? helperName!.trim()
      : 'Your companion';
  switch (status) {
    case BookingStatus.requested:
      return 'Matching with a verified companion nearby.';
    case BookingStatus.accepted:
      return '$helper accepted and is preparing for the visit.';
    case BookingStatus.reached:
      return '$helper has arrived and checked in.';
    case BookingStatus.inQueue:
      return switch (category) {
        ServiceCategory.hospital => 'Checked in and waiting smoothly in the OPD queue.',
        ServiceCategory.bank => 'Token collected and waiting at the branch counter.',
        ServiceCategory.groceries => 'Collecting items carefully from the list.',
        ServiceCategory.travel => 'Assisting smoothly with check-in and bags.',
        ServiceCategory.techHelp => 'Reviewing the device and connectivity setup.',
        ServiceCategory.checkin => 'Settled in and checking on comfort & routine.',
      };
    case BookingStatus.withDoctor:
      return switch (category) {
        ServiceCategory.hospital => 'Currently inside the consultation with the doctor.',
        ServiceCategory.bank => 'Completing forms and verification at the desk.',
        ServiceCategory.groceries => 'On the way to deliver everything safely.',
        ServiceCategory.travel => 'Escorting carefully toward the gate or platform.',
        ServiceCategory.techHelp => 'Walking through each fix and app step calmly.',
        ServiceCategory.checkin => 'Enjoying conversation, walk, or routine support.',
      };
    case BookingStatus.done:
      return 'Visit complete! Everything went smoothly.';
    case BookingStatus.cancelled:
      return 'This visit request was cancelled.';
  }
}

IconData statusIcon(BookingStatus status, {ServiceCategory? category}) {
  switch (status) {
    case BookingStatus.requested:
      return Icons.schedule_rounded;
    case BookingStatus.accepted:
      return Icons.handshake_rounded;
    case BookingStatus.reached:
      return category != null
          ? categoryMetaFor(category).icon
          : Icons.location_on_rounded;
    case BookingStatus.inQueue:
      return Icons.groups_rounded;
    case BookingStatus.withDoctor:
      return Icons.verified_rounded;
    case BookingStatus.done:
      return Icons.check_circle_rounded;
    case BookingStatus.cancelled:
      return Icons.cancel_rounded;
  }
}

BookingStatus? nextStatusFor(BookingStatus status) {
  if (status == BookingStatus.cancelled) return null;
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
          : '${dt.day} ${months[dt.month - 1]}';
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

String friendlyErrorMessage(Object error) {
  if (error is BookingException) return error.message;
  final text = error.toString();
  if (text.contains('SocketException') ||
      text.contains('Failed host lookup') ||
      text.contains('ClientException') ||
      text.contains('XMLHttpRequest')) {
    return 'Could not reach the SaathiCare server. Check your internet and try again.';
  }
  return 'Something went wrong. Please try again in a moment.';
}

/// Centered max-width content wrapper inside the workspace pane.
class ResponsiveContainer extends StatelessWidget {
  const ResponsiveContainer({
    super.key,
    required this.child,
    this.maxWidth = 1140,
    this.padding = const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
  });

  final Widget child;
  final double maxWidth;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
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

/// Smooth staggered fade + slide entrance animation.
class GentleReveal extends StatefulWidget {
  const GentleReveal({
    super.key,
    required this.child,
    this.delayMs = 0,
    this.offsetY = 16,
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
    duration: const Duration(milliseconds: 480),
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
      builder: (context, child) => Opacity(
        opacity: _opacity.value,
        child: Transform.translate(offset: _slide.value, child: child),
      ),
      child: widget.child,
    );
  }
}

/// Crisp bento card with smooth desktop hover elevation.
class HoverLiftCard extends StatefulWidget {
  const HoverLiftCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(20),
    this.borderRadius = 18,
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
    final activeBorder = widget.hoverBorderColor ?? SaathiColors.teal;

    return MouseRegion(
      cursor: widget.onTap != null
          ? SystemMouseCursors.click
          : SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutCubic,
        transform: Matrix4.translationValues(0, _hovered ? -3 : 0, 0),
        decoration: BoxDecoration(
          color: widget.color,
          borderRadius: radius,
          border: Border.all(
            color: _hovered ? activeBorder : baseBorder,
          ),
          boxShadow: [
            BoxShadow(
              color: SaathiColors.ink.withValues(alpha: _hovered ? 0.08 : 0.025),
              blurRadius: _hovered ? 22 : 10,
              offset: Offset(0, _hovered ? 10 : 3),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: radius,
          child: InkWell(
            onTap: widget.onTap,
            borderRadius: radius,
            child: Padding(padding: widget.padding, child: widget.child),
          ),
        ),
      ),
    );
  }
}

/// Subtle floating animation for featured preview cards.
class GentleFloat extends StatefulWidget {
  const GentleFloat({super.key, required this.child, this.amplitude = 5});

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
      builder: (context, child) => Transform.translate(
        offset: Offset(0, -widget.amplitude * curve.value),
        child: child,
      ),
      child: widget.child,
    );
  }
}

/// Elastic animated checkmark badge.
class AnimatedCheckBadge extends StatefulWidget {
  const AnimatedCheckBadge({
    super.key,
    this.size = 72,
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
    duration: const Duration(milliseconds: 650),
  )..forward();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: CurvedAnimation(parent: _controller, curve: Curves.elasticOut),
      child: Container(
        width: widget.size,
        height: widget.size,
        decoration: BoxDecoration(
          color: widget.backgroundColor,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: widget.color.withValues(alpha: 0.2),
              blurRadius: 18,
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

/// Brand mark used in sidebar and header.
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
        padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 4),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [SaathiColors.teal, SaathiColors.tealMid],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: SaathiColors.teal.withValues(alpha: 0.24),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: const Icon(
                Icons.volunteer_activism_rounded,
                color: Colors.white,
                size: 19,
              ),
            ),
            const SizedBox(width: 10),
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'SaathiCare',
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: SaathiColors.ink,
                      fontSize: 17.5,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.4,
                      height: 1.05,
                    ),
                  ),
                  if (showSubtitle)
                    const Text(
                      'Family Companion OS',
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: SaathiColors.inkSubtle,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Compact pill identifying a [ServiceCategory].
class CategoryPill extends StatelessWidget {
  const CategoryPill({super.key, required this.category, this.compact = false});

  final ServiceCategory category;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final meta = categoryMetaFor(category);
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 8 : 10,
        vertical: compact ? 4 : 5,
      ),
      decoration: BoxDecoration(
        color: meta.tint,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(meta.icon, size: compact ? 13 : 14, color: meta.color),
          const SizedBox(width: 5),
          Text(
            compact ? meta.shortLabel : meta.label,
            style: TextStyle(
              fontSize: compact ? 11.5 : 12,
              fontWeight: FontWeight.w700,
              color: meta.color,
            ),
          ),
        ],
      ),
    );
  }
}

/// Compact pill highlighting Priority urgency requests.
class PriorityBadge extends StatelessWidget {
  const PriorityBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: SaathiColors.coralLight,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: SaathiColors.coral.withValues(alpha: 0.4),
        ),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.bolt_rounded, size: 13, color: SaathiColors.coralDark),
          SizedBox(width: 3),
          Text(
            'Priority',
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w800,
              color: SaathiColors.coralDark,
            ),
          ),
        ],
      ),
    );
  }
}

/// Soft pulsing connection status pill.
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
            ? 'Live'
            : 'Auto-refresh (5s)';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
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
                    width: 11 * scale,
                    height: 11 * scale,
                    decoration: BoxDecoration(
                      color: fg.withValues(alpha: 0.25 * (1 - _controller.value)),
                      shape: BoxShape.circle,
                    ),
                  ),
                  Container(
                    width: 7,
                    height: 7,
                    decoration: BoxDecoration(color: fg, shape: BoxShape.circle),
                  ),
                ],
              );
            },
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              color: fg,
              fontSize: 11.5,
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
  const StatusPill({super.key, required this.status, this.category});

  final BookingStatus status;
  final ServiceCategory? category;

  @override
  Widget build(BuildContext context) {
    final isDone = status == BookingStatus.done;
    final isCancelled = status == BookingStatus.cancelled;
    final isRequested = status == BookingStatus.requested;

    final bg = isDone
        ? SaathiColors.successLight
        : isCancelled
            ? SaathiColors.dangerLight
            : isRequested
                ? SaathiColors.coralLight
                : SaathiColors.tealLight;
    final fg = isDone
        ? SaathiColors.success
        : isCancelled
            ? SaathiColors.danger
            : isRequested
                ? SaathiColors.coralDark
                : SaathiColors.tealDark;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 260),
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(statusIcon(status, category: category), size: 14, color: fg),
          const SizedBox(width: 5),
          Text(
            statusLabel(status, category: category),
            style: TextStyle(
              color: fg,
              fontSize: 12,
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
    if (status == BookingStatus.cancelled) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: SaathiColors.dangerLight,
          borderRadius: BorderRadius.circular(10),
        ),
        child: const Text(
          'Visit cancelled',
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w700,
            color: SaathiColors.danger,
          ),
        ),
      );
    }

    final index = kOrderedStatuses.indexOf(status);
    final safeIdx = index < 0 ? 0 : index;
    final progress = (safeIdx + 1) / kOrderedStatuses.length;
    final isDone = status == BookingStatus.done;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Flexible(
              child: Text(
                'Stage ${safeIdx + 1} of ${kOrderedStatuses.length}',
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  color: SaathiColors.ink,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              '${(progress * 100).round()}%',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: isDone ? SaathiColors.success : SaathiColors.tealDark,
              ),
            ),
          ],
        ),
        const SizedBox(height: 7),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: SizedBox(
            height: 7,
            child: Stack(
              children: [
                Container(color: SaathiColors.tealLight),
                TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: progress),
                  duration: const Duration(milliseconds: 520),
                  curve: Curves.easeOutCubic,
                  builder: (context, value, _) => FractionallySizedBox(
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
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// Reusable friendly error banner with optional retry/dismiss actions.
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
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: SaathiColors.danger.withValues(alpha: 0.25)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.error_outline_rounded,
            color: SaathiColors.danger,
            size: 19,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(
                color: SaathiColors.danger,
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          if (onRetry != null)
            TextButton(
              onPressed: onRetry,
              style: TextButton.styleFrom(
                foregroundColor: SaathiColors.danger,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                minimumSize: Size.zero,
              ),
              child: const Text('Retry'),
            ),
          if (onDismiss != null)
            IconButton(
              onPressed: onDismiss,
              icon: const Icon(Icons.close_rounded, size: 17),
              color: SaathiColors.danger,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
            ),
        ],
      ),
    );
  }
}

/// Animated vertical timeline showing all 6 category-aware milestones & times.
class VisitTimeline extends StatefulWidget {
  const VisitTimeline({
    super.key,
    required this.currentStatus,
    this.category = ServiceCategory.hospital,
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
  final ServiceCategory category;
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
      case BookingStatus.cancelled:
        return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isCancelled = widget.currentStatus == BookingStatus.cancelled;
    final currentIndex = kOrderedStatuses.indexOf(widget.currentStatus);
    final meta = categoryMetaFor(widget.category);

    return Column(
      children: List.generate(kOrderedStatuses.length, (idx) {
        final step = kOrderedStatuses[idx];
        final isCompleted = !isCancelled &&
            (idx < currentIndex ||
                (widget.currentStatus == BookingStatus.done &&
                    idx == currentIndex));
        final isActive = !isCancelled &&
            idx == currentIndex &&
            widget.currentStatus != BookingStatus.done;
        final isLast = idx == kOrderedStatuses.length - 1;
        final ts = _timestampFor(step);

        final circleColor = isCompleted
            ? meta.color
            : isActive
                ? SaathiColors.coral
                : Colors.white;
        final iconColor = (isCompleted || isActive)
            ? Colors.white
            : SaathiColors.inkMuted.withValues(alpha: 0.4);
        final borderColor = (isCompleted || isActive)
            ? circleColor
            : SaathiColors.border;

        return IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                width: widget.compact ? 30 : 36,
                child: Column(
                  children: [
                    AnimatedBuilder(
                      animation: _pulse,
                      builder: (context, child) {
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 350),
                          width: widget.compact ? 26 : 32,
                          height: widget.compact ? 26 : 32,
                          decoration: BoxDecoration(
                            color: circleColor,
                            shape: BoxShape.circle,
                            border: Border.all(color: borderColor, width: 2),
                            boxShadow: isActive
                                ? [
                                    BoxShadow(
                                      color: SaathiColors.coral.withValues(
                                        alpha: 0.2 + 0.25 * _pulse.value,
                                      ),
                                      blurRadius: 6 + 8 * _pulse.value,
                                      spreadRadius: 1 + 2 * _pulse.value,
                                    ),
                                  ]
                                : null,
                          ),
                          child: child,
                        );
                      },
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 240),
                        child: Icon(
                          isCompleted
                              ? Icons.check_rounded
                              : statusIcon(step, category: widget.category),
                          key: ValueKey('${step.name}-$isCompleted'),
                          size: widget.compact ? 13.5 : 16,
                          color: iconColor,
                        ),
                      ),
                    ),
                    if (!isLast)
                      Expanded(
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 420),
                          width: 2.5,
                          margin: const EdgeInsets.symmetric(vertical: 3),
                          decoration: BoxDecoration(
                            color: (!isCancelled && idx < currentIndex)
                                ? meta.color
                                : SaathiColors.border,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    bottom: isLast ? 0 : (widget.compact ? 12 : 18),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              statusLabel(step, category: widget.category),
                              style: TextStyle(
                                fontSize: widget.compact ? 13.5 : 15,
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
                                  category: widget.category,
                                ),
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  color: SaathiColors.inkMuted,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                      if (ts != null) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: isActive
                                ? SaathiColors.coralLight
                                : meta.tint,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            formatClockTime(ts),
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              color: isActive
                                  ? SaathiColors.coralDark
                                  : meta.color,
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

/// Chronological live Care Log feed shared between Family and Companion.
class CareLogFeed extends StatelessWidget {
  const CareLogFeed({super.key, required this.updates});

  final List<VisitUpdate> updates;

  @override
  Widget build(BuildContext context) {
    if (updates.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: SaathiColors.surfaceAlt,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: SaathiColors.border),
        ),
        child: const Text(
          'Live updates and check-in messages will appear here.',
          style: TextStyle(fontSize: 13, color: SaathiColors.inkMuted),
        ),
      );
    }

    return Column(
      children: updates.map((u) {
        final isSystem = u.senderRole == 'system';
        final isFamily = u.senderRole == 'family';
        final isAdmin = u.senderRole == 'admin';
        final isSos = u.message.startsWith('SOS Alert');

        final bg = isSos
            ? SaathiColors.dangerLight
            : isFamily
                ? SaathiColors.tealLight
                : isAdmin
                    ? SaathiColors.warningLight
                    : isSystem
                        ? SaathiColors.surfaceAlt
                        : Colors.white;
        final accent = isSos
            ? SaathiColors.danger
            : isFamily
                ? SaathiColors.tealDark
                : isAdmin
                    ? SaathiColors.warning
                    : isSystem
                        ? SaathiColors.inkMuted
                        : SaathiColors.coralDark;

        return Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 10),
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSos
                    ? SaathiColors.danger.withValues(alpha: 0.35)
                    : SaathiColors.border,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      u.senderName,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        color: accent,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      formatClockTime(u.createdAt),
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: SaathiColors.inkSubtle,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 3),
                Text(
                  u.message,
                  style: const TextStyle(
                    fontSize: 13,
                    color: SaathiColors.ink,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}

/// Crisp animated horizontal bar chart for category distribution (inspired by Kite dashboards).
class CategoryBarChart extends StatelessWidget {
  const CategoryBarChart({super.key, required this.stats});

  final List<CategoryStat> stats;

  @override
  Widget build(BuildContext context) {
    final maxCount = stats.fold<int>(1, (m, s) => s.count > m ? s.count : m);

    return Column(
      children: stats.map((s) {
        final meta = categoryMetaFor(s.category);
        final ratio = s.count / maxCount;
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Row(
            children: [
              SizedBox(
                width: 135,
                child: Row(
                  children: [
                    Icon(meta.icon, size: 15, color: meta.color),
                    const SizedBox(width: 7),
                    Expanded(
                      child: Text(
                        meta.shortLabel,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: SaathiColors.ink,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: SizedBox(
                    height: 10,
                    child: Stack(
                      children: [
                        Container(color: meta.tint),
                        TweenAnimationBuilder<double>(
                          tween: Tween(begin: 0, end: ratio),
                          duration: const Duration(milliseconds: 620),
                          curve: Curves.easeOutCubic,
                          builder: (context, value, _) => FractionallySizedBox(
                            widthFactor: value.clamp(0.0, 1.0),
                            child: Container(
                              decoration: BoxDecoration(
                                color: meta.color,
                                borderRadius: BorderRadius.circular(999),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              SizedBox(
                width: 28,
                child: Text(
                  '${s.count}',
                  textAlign: TextAlign.right,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: SaathiColors.ink,
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}

/// Minimal KPI bento tile inspired by Kite Admin Dashboard.
class KpiBentoCard extends StatelessWidget {
  const KpiBentoCard({
    super.key,
    required this.label,
    required this.value,
    required this.subtext,
    required this.icon,
    required this.color,
    required this.tint,
  });

  final String label;
  final String value;
  final String subtext;
  final IconData icon;
  final Color color;
  final Color tint;

  @override
  Widget build(BuildContext context) {
    return HoverLiftCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: SaathiColors.inkMuted,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: tint,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, size: 17, color: color),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            value,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: SaathiColors.ink,
              letterSpacing: -0.7,
              height: 1.05,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtext,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: SaathiColors.inkSubtle,
            ),
          ),
        ],
      ),
    );
  }
}
