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
      return 'Waiting for an available hospital companion to accept.';
    case BookingStatus.accepted:
      return '$helper has accepted and is preparing for the visit.';
    case BookingStatus.reached:
      return '$helper has reached the hospital and met the patient.';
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

/// Extracts a clean, beginner-friendly message from any thrown error.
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

/// Slim prototype banner displayed across every screen.
class PrototypeBanner extends StatelessWidget {
  const PrototypeBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: const BoxDecoration(
        color: SaathiColors.warningLight,
        border: Border(
          bottom: BorderSide(color: SaathiColors.warningBorder),
        ),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.info_outline_rounded,
            size: 16,
            color: SaathiColors.warning,
          ),
          SizedBox(width: 8),
          Flexible(
            child: Text(
              'Prototype: do not enter real details — dummy data only.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: SaathiColors.warning,
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Centered max-width container so pages look sharp on both phones and laptops.
class ResponsiveContainer extends StatelessWidget {
  const ResponsiveContainer({
    super.key,
    required this.child,
    this.maxWidth = 1040,
    this.padding = const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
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

/// Subtle animated entrance wrapper for cards and sections.
class GentleReveal extends StatelessWidget {
  const GentleReveal({
    super.key,
    required this.child,
    this.delayMs = 0,
  });

  final Widget child;
  final int delayMs;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 420 + delayMs),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Opacity(
          opacity: value.clamp(0, 1),
          child: Transform.translate(
            offset: Offset(0, 16 * (1 - value)),
            child: child,
          ),
        );
      },
      child: child,
    );
  }
}

/// Brand mark used in the navigation bar.
class SaathiBrandLogo extends StatelessWidget {
  const SaathiBrandLogo({super.key, this.onTap});

  final VoidCallback? onTap;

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
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [SaathiColors.teal, Color(0xFF14988D)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(11),
                boxShadow: [
                  BoxShadow(
                    color: SaathiColors.teal.withValues(alpha: 0.25),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: const Icon(
                Icons.volunteer_activism_rounded,
                color: Colors.white,
                size: 20,
              ),
            ),
            const SizedBox(width: 10),
            const Text(
              'SaathiCare',
              style: TextStyle(
                color: SaathiColors.ink,
                fontSize: 19,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Soft pulsing connection status pill showing Live Stream vs 5s auto-refresh.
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
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          FadeTransition(
            opacity: Tween<double>(begin: 0.35, end: 1).animate(_controller),
            child: Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(color: fg, shape: BoxShape.circle),
            ),
          ),
          const SizedBox(width: 6),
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

/// Reusable status pill badge.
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

    return Container(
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
class VisitTimeline extends StatelessWidget {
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

  DateTime? _timestampFor(BookingStatus status) {
    switch (status) {
      case BookingStatus.requested:
        return createdAt;
      case BookingStatus.accepted:
        return acceptedAt;
      case BookingStatus.reached:
        return reachedAt;
      case BookingStatus.inQueue:
        return inQueueAt;
      case BookingStatus.withDoctor:
        return withDoctorAt;
      case BookingStatus.done:
        return doneAt;
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentIndex = kOrderedStatuses.indexOf(currentStatus);

    return Column(
      children: List.generate(kOrderedStatuses.length, (idx) {
        final step = kOrderedStatuses[idx];
        final isCompleted = idx < currentIndex ||
            (currentStatus == BookingStatus.done && idx == currentIndex);
        final isActive = idx == currentIndex && currentStatus != BookingStatus.done;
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
                width: 36,
                child: Column(
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 350),
                      curve: Curves.easeOutCubic,
                      width: compact ? 28 : 34,
                      height: compact ? 28 : 34,
                      decoration: BoxDecoration(
                        color: circleColor,
                        shape: BoxShape.circle,
                        border: Border.all(color: borderColor, width: 2),
                        boxShadow: isActive
                            ? [
                                BoxShadow(
                                  color: SaathiColors.coral.withValues(alpha: 0.35),
                                  blurRadius: 10,
                                  spreadRadius: 1,
                                ),
                              ]
                            : null,
                      ),
                      child: Icon(
                        isCompleted ? Icons.check_rounded : statusIcon(step),
                        size: compact ? 15 : 17,
                        color: iconColor,
                      ),
                    ),
                    if (!isLast)
                      Expanded(
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 350),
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
                  padding: EdgeInsets.only(bottom: isLast ? 0 : (compact ? 14 : 20)),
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
                                fontSize: compact ? 14 : 15.5,
                                fontWeight: (isActive || isCompleted)
                                    ? FontWeight.w800
                                    : FontWeight.w600,
                                color: (isActive || isCompleted)
                                    ? SaathiColors.ink
                                    : SaathiColors.inkMuted.withValues(alpha: 0.7),
                              ),
                            ),
                            if (!compact && (isActive || isCompleted)) ...[
                              const SizedBox(height: 2),
                              Text(
                                statusSubtitle(step, helperName: helperName),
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

