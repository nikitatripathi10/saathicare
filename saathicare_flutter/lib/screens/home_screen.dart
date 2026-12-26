import 'dart:async';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:saathicare_client/saathicare_client.dart';

import '../theme/saathi_theme.dart';
import '../widgets/common_widgets.dart';

/// Real-service landing screen featuring a warm gradient hero,
/// animated live-visit preview card, trust stats, services grid,
/// 3-step "How it works", and companion recruitment callout.
class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.onBookTap,
    required this.onTrackTap,
    required this.onHelperTap,
  });

  final VoidCallback onBookTap;
  final VoidCallback onTrackTap;
  final VoidCallback onHelperTap;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 880;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Soft layered gradient hero backdrop
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xFFFFFFFF),
                    Color(0xFFECF8F6),
                    Color(0xFFF6FAFA),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: ResponsiveContainer(
                padding: EdgeInsets.symmetric(
                  horizontal: isWide ? 28 : 20,
                  vertical: isWide ? 52 : 30,
                ),
                child: isWide
                    ? Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            flex: 6,
                            child: _buildHeroContent(context, true),
                          ),
                          const SizedBox(width: 44),
                          const Expanded(
                            flex: 4,
                            child: GentleFloat(
                              amplitude: 6,
                              child: _AnimatedPreviewTimelineCard(),
                            ),
                          ),
                        ],
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _buildHeroContent(context, false),
                          const SizedBox(height: 30),
                          const _AnimatedPreviewTimelineCard(),
                        ],
                      ),
              ),
            ),

            // Trust metrics strip
            ResponsiveContainer(
              padding: EdgeInsets.symmetric(
                horizontal: isWide ? 28 : 20,
                vertical: 12,
              ),
              child: GentleReveal(
                delayMs: 100,
                child: _TrustStatsStrip(isWide: isWide),
              ),
            ),

            // Services section
            ResponsiveContainer(
              padding: EdgeInsets.symmetric(
                horizontal: isWide ? 28 : 20,
                vertical: isWide ? 36 : 24,
              ),
              child: GentleReveal(
                delayMs: 150,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _SectionLabel(text: 'COMPANION SERVICES'),
                    const SizedBox(height: 8),
                    Text(
                      'Support for every part of the hospital visit',
                      style: TextStyle(
                        fontSize: isWide ? 28 : 23,
                        fontWeight: FontWeight.w800,
                        color: SaathiColors.ink,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Trained, attentive companions guide your parents calmly from arrival to checkout.',
                      style: TextStyle(
                        fontSize: 15,
                        color: SaathiColors.inkMuted,
                      ),
                    ),
                    const SizedBox(height: 22),
                    _ServicesGrid(isWide: isWide, onBookTap: onBookTap),
                  ],
                ),
              ),
            ),

            // How it works section
            ResponsiveContainer(
              padding: EdgeInsets.symmetric(
                horizontal: isWide ? 28 : 20,
                vertical: isWide ? 24 : 18,
              ),
              child: GentleReveal(
                delayMs: 200,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _SectionLabel(text: 'SIMPLE PROCESS'),
                    const SizedBox(height: 8),
                    Text(
                      'How it works',
                      style: TextStyle(
                        fontSize: isWide ? 28 : 23,
                        fontWeight: FontWeight.w800,
                        color: SaathiColors.ink,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Coordinate a safe, stress-free hospital visit in three simple steps.',
                      style: TextStyle(
                        fontSize: 15,
                        color: SaathiColors.inkMuted,
                      ),
                    ),
                    const SizedBox(height: 22),
                    if (isWide)
                      const Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: _StepCard(
                              number: '01',
                              icon: Icons.edit_calendar_rounded,
                              tint: SaathiColors.tealLight,
                              iconColor: SaathiColors.teal,
                              title: 'Book a companion',
                              description:
                                  'Choose the hospital, date, time, and assistance needed. Receive your private tracking code instantly.',
                            ),
                          ),
                          SizedBox(width: 18),
                          Expanded(
                            child: _StepCard(
                              number: '02',
                              icon: Icons.shield_outlined,
                              tint: SaathiColors.coralLight,
                              iconColor: SaathiColors.coralDark,
                              title: 'Privacy-first matching',
                              description:
                                  'Companions accept using only hospital, time, and care type. Your booking code and personal notes stay private.',
                            ),
                          ),
                          SizedBox(width: 18),
                          Expanded(
                            child: _StepCard(
                              number: '03',
                              icon: Icons.timeline_rounded,
                              tint: SaathiColors.tealLight,
                              iconColor: SaathiColors.tealDark,
                              title: 'Follow every step live',
                              description:
                                  'Watch real-time progress with exact timestamps from check-in and queue updates all the way to completion.',
                            ),
                          ),
                        ],
                      )
                    else
                      const Column(
                        children: [
                          _StepCard(
                            number: '01',
                            icon: Icons.edit_calendar_rounded,
                            tint: SaathiColors.tealLight,
                            iconColor: SaathiColors.teal,
                            title: 'Book a companion',
                            description:
                                'Choose the hospital, date, time, and assistance needed. Receive your private tracking code instantly.',
                          ),
                          SizedBox(height: 14),
                          _StepCard(
                            number: '02',
                            icon: Icons.shield_outlined,
                            tint: SaathiColors.coralLight,
                            iconColor: SaathiColors.coralDark,
                            title: 'Privacy-first matching',
                            description:
                                'Companions accept using only hospital, time, and care type. Your booking code and personal notes stay private.',
                          ),
                          SizedBox(height: 14),
                          _StepCard(
                            number: '03',
                            icon: Icons.timeline_rounded,
                            tint: SaathiColors.tealLight,
                            iconColor: SaathiColors.tealDark,
                            title: 'Follow every step live',
                            description:
                                'Watch real-time progress with exact timestamps from check-in and queue updates all the way to completion.',
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            ),

            // Companion dashboard callout banner
            ResponsiveContainer(
              padding: EdgeInsets.symmetric(
                horizontal: isWide ? 28 : 20,
                vertical: isWide ? 28 : 20,
              ),
              child: GentleReveal(
                delayMs: 240,
                child: _CompanionCalloutBanner(
                  isWide: isWide,
                  onTap: onHelperTap,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildHeroContent(BuildContext context, bool isWide) {
    return GentleReveal(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 7),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: SaathiColors.border),
              boxShadow: [
                BoxShadow(
                  color: SaathiColors.teal.withValues(alpha: 0.08),
                  blurRadius: 12,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.verified_rounded,
                  size: 15,
                  color: SaathiColors.teal,
                ),
                SizedBox(width: 7),
                Text(
                  'Dedicated Hospital Companion Service',
                  style: TextStyle(
                    color: SaathiColors.tealDark,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Text(
            "Your parents don't have to go alone",
            style: TextStyle(
              fontSize: isWide ? 48 : 34,
              fontWeight: FontWeight.w800,
              color: SaathiColors.ink,
              height: 1.08,
              letterSpacing: -1.1,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Living away from home? Book a caring hospital companion to guide your parents through registration, queues, and consultations — and follow every milestone live from wherever you are.',
            style: TextStyle(
              fontSize: isWide ? 17 : 15.5,
              color: SaathiColors.inkMuted,
              height: 1.56,
            ),
          ),
          const SizedBox(height: 28),
          Wrap(
            spacing: 14,
            runSpacing: 12,
            children: [
              SizedBox(
                width: isWide ? null : double.infinity,
                child: FilledButton.icon(
                  onPressed: onBookTap,
                  icon: const Icon(Icons.add_circle_outline_rounded, size: 20),
                  label: const Text('Book a helper'),
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 19,
                    ),
                    textStyle: const TextStyle(
                      fontSize: 16.5,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
              SizedBox(
                width: isWide ? null : double.infinity,
                child: OutlinedButton.icon(
                  onPressed: onTrackTap,
                  icon: const Icon(Icons.radar_rounded, size: 20),
                  label: const Text('Track a visit'),
                  style: OutlinedButton.styleFrom(
                    backgroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 19,
                    ),
                    textStyle: const TextStyle(
                      fontSize: 16.5,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          const Wrap(
            spacing: 18,
            runSpacing: 10,
            children: [
              _TrustChip(
                icon: Icons.lock_outline_rounded,
                label: 'Private tracking codes',
              ),
              _TrustChip(
                icon: Icons.bolt_rounded,
                label: 'Real-time visit timeline',
              ),
              _TrustChip(
                icon: Icons.verified_user_outlined,
                label: 'Privacy-shielded dispatch',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: SaathiColors.tealLight,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w800,
          letterSpacing: 1.0,
          color: SaathiColors.tealDark,
        ),
      ),
    );
  }
}

class _TrustChip extends StatelessWidget {
  const _TrustChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: SaathiColors.teal),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: SaathiColors.inkMuted,
          ),
        ),
      ],
    );
  }
}

class _TrustStatsStrip extends StatelessWidget {
  const _TrustStatsStrip({required this.isWide});

  final bool isWide;

  @override
  Widget build(BuildContext context) {
    const items = [
      (
        icon: Icons.timeline_rounded,
        value: '6 Stages',
        label: 'Verified step-by-step milestones',
        color: SaathiColors.teal,
        bg: SaathiColors.tealLight,
      ),
      (
        icon: Icons.shield_rounded,
        value: 'Zero Leaks',
        label: 'Codes hidden from companion feed',
        color: SaathiColors.coralDark,
        bg: SaathiColors.coralLight,
      ),
      (
        icon: Icons.sync_rounded,
        value: 'Real-Time',
        label: 'Instant updates with timestamps',
        color: SaathiColors.tealDark,
        bg: SaathiColors.tealLight,
      ),
    ];

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isWide ? 28 : 18,
        vertical: 20,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: SaathiColors.border),
        boxShadow: [
          BoxShadow(
            color: SaathiColors.teal.withValues(alpha: 0.05),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: isWide
          ? Row(
              children: [
                for (int i = 0; i < items.length; i++) ...[
                  Expanded(child: _StatTile(item: items[i])),
                  if (i < items.length - 1)
                    Container(
                      width: 1,
                      height: 44,
                      margin: const EdgeInsets.symmetric(horizontal: 20),
                      color: SaathiColors.border,
                    ),
                ],
              ],
            )
          : Column(
              children: [
                for (int i = 0; i < items.length; i++) ...[
                  _StatTile(item: items[i]),
                  if (i < items.length - 1)
                    const Divider(height: 24, color: SaathiColors.border),
                ],
              ],
            ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({required this.item});

  final ({
    IconData icon,
    String value,
    String label,
    Color color,
    Color bg,
  }) item;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            color: item.bg,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(item.icon, color: item.color, size: 22),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.value,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: SaathiColors.ink,
                  letterSpacing: -0.3,
                ),
              ),
              Text(
                item.label,
                style: const TextStyle(
                  fontSize: 13,
                  color: SaathiColors.inkMuted,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ServicesGrid extends StatelessWidget {
  const _ServicesGrid({required this.isWide, required this.onBookTap});

  final bool isWide;
  final VoidCallback onBookTap;

  static const _services = [
    (
      icon: Icons.how_to_reg_rounded,
      title: 'OPD & Queue Support',
      desc: 'Smooth registration, counter navigation, and calm queue waiting.',
      tint: SaathiColors.tealLight,
      iconColor: SaathiColors.teal,
    ),
    (
      icon: Icons.accessible_forward_rounded,
      title: 'Wheelchair Assistance',
      desc: 'Mobility support from the hospital gate to every floor and clinic.',
      tint: SaathiColors.coralLight,
      iconColor: SaathiColors.coralDark,
    ),
    (
      icon: Icons.biotech_rounded,
      title: 'Lab & Diagnostics Guide',
      desc: 'Help locating testing counters and keeping visit timings on track.',
      tint: SaathiColors.tealLight,
      iconColor: SaathiColors.tealDark,
    ),
    (
      icon: Icons.local_pharmacy_rounded,
      title: 'Pharmacy & Checkout',
      desc: 'Support at billing desks and pharmacy counters before heading home.',
      tint: SaathiColors.coralLight,
      iconColor: SaathiColors.coralDark,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    if (isWide) {
      return Row(
        children: [
          for (int i = 0; i < _services.length; i++) ...[
            Expanded(
              child: HoverLiftCard(
                onTap: onBookTap,
                padding: const EdgeInsets.all(20),
                child: _ServiceCardBody(data: _services[i]),
              ),
            ),
            if (i < _services.length - 1) const SizedBox(width: 16),
          ],
        ],
      );
    }
    return Column(
      children: [
        for (int i = 0; i < _services.length; i++) ...[
          HoverLiftCard(
            onTap: onBookTap,
            padding: const EdgeInsets.all(18),
            child: _ServiceCardBody(data: _services[i]),
          ),
          if (i < _services.length - 1) const SizedBox(height: 12),
        ],
      ],
    );
  }
}

class _ServiceCardBody extends StatelessWidget {
  const _ServiceCardBody({required this.data});

  final ({
    IconData icon,
    String title,
    String desc,
    Color tint,
    Color iconColor,
  }) data;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            color: data.tint,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(data.icon, color: data.iconColor, size: 23),
        ),
        const SizedBox(height: 14),
        Text(
          data.title,
          style: const TextStyle(
            fontSize: 15.5,
            fontWeight: FontWeight.w800,
            color: SaathiColors.ink,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          data.desc,
          style: const TextStyle(
            fontSize: 13.5,
            color: SaathiColors.inkMuted,
            height: 1.45,
          ),
        ),
      ],
    );
  }
}

class _StepCard extends StatelessWidget {
  const _StepCard({
    required this.number,
    required this.icon,
    required this.tint,
    required this.iconColor,
    required this.title,
    required this.description,
  });

  final String number;
  final IconData icon;
  final Color tint;
  final Color iconColor;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return HoverLiftCard(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: tint,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: iconColor, size: 23),
              ),
              const Spacer(),
              Text(
                number,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: SaathiColors.teal.withValues(alpha: 0.22),
                  letterSpacing: -0.5,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w800,
              color: SaathiColors.ink,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            description,
            style: const TextStyle(
              fontSize: 14,
              color: SaathiColors.inkMuted,
              height: 1.48,
            ),
          ),
        ],
      ),
    );
  }
}

class _CompanionCalloutBanner extends StatelessWidget {
  const _CompanionCalloutBanner({required this.isWide, required this.onTap});

  final bool isWide;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [SaathiColors.tealDark, SaathiColors.teal],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: SaathiColors.teal.withValues(alpha: 0.25),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      padding: EdgeInsets.all(isWide ? 32 : 24),
      child: isWide
          ? Row(
              children: [
                Container(
                  width: 58,
                  height: 58,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(
                    Icons.health_and_safety_rounded,
                    color: Colors.white,
                    size: 30,
                  ),
                ),
                const SizedBox(width: 20),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Join as a SaathiCare Companion',
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 21,
                          color: Colors.white,
                          letterSpacing: -0.3,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Open the Companion Dashboard to accept nearby hospital visits and share calm, step-by-step updates.',
                        style: TextStyle(
                          fontSize: 14.5,
                          color: Color(0xFFD9F2EE),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 20),
                FilledButton.icon(
                  onPressed: onTap,
                  icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                  label: const Text('Open dashboard'),
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: SaathiColors.tealDark,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 16,
                    ),
                  ),
                ),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Join as a SaathiCare Companion',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 20,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Accept hospital visits and share step-by-step updates directly from the Companion Dashboard.',
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFFD9F2EE),
                  ),
                ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: onTap,
                  icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                  label: const Text('Open dashboard'),
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: SaathiColors.tealDark,
                  ),
                ),
              ],
            ),
    );
  }
}

/// Hero live-timeline preview card that gently cycles through visit stages
/// to visually demonstrate real-time tracking the moment a visitor arrives.
class _AnimatedPreviewTimelineCard extends StatefulWidget {
  const _AnimatedPreviewTimelineCard();

  @override
  State<_AnimatedPreviewTimelineCard> createState() =>
      _AnimatedPreviewTimelineCardState();
}

class _AnimatedPreviewTimelineCardState
    extends State<_AnimatedPreviewTimelineCard> {
  static const List<BookingStatus> _cycle = [
    BookingStatus.accepted,
    BookingStatus.reached,
    BookingStatus.inQueue,
    BookingStatus.withDoctor,
  ];

  int _index = 2; // Starts on "In queue" for instant clarity.
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(milliseconds: 2800), (_) {
      if (!mounted) return;
      setState(() => _index = (_index + 1) % _cycle.length);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now().toUtc();
    final activeStatus = _cycle[_index];
    final reachedIdx = kOrderedStatuses.indexOf(activeStatus);

    return GentleReveal(
      delayMs: 120,
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(26),
          border: Border.all(color: SaathiColors.border),
          boxShadow: [
            BoxShadow(
              color: SaathiColors.teal.withValues(alpha: 0.12),
              blurRadius: 34,
              offset: const Offset(0, 16),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Text(
                  'LIVE VISIT TRACKER',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.0,
                    color: SaathiColors.tealDark,
                  ),
                ),
                Spacer(),
                ConnectionBadge(isLiveStream: true),
              ],
            ),
            const SizedBox(height: 12),
            const Text(
              'CityCare General Hospital',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: SaathiColors.ink,
              ),
            ),
            const SizedBox(height: 3),
            const Text(
              'Companion: Priya • Wheelchair assistance',
              style: TextStyle(fontSize: 13.5, color: SaathiColors.inkMuted),
            ),
            const SizedBox(height: 14),
            VisitProgressBar(status: activeStatus),
            const Divider(height: 24, color: SaathiColors.border),
            VisitTimeline(
              currentStatus: activeStatus,
              createdAt: now.subtract(const Duration(minutes: 42)),
              acceptedAt: reachedIdx >= 1
                  ? now.subtract(const Duration(minutes: 34))
                  : null,
              reachedAt: reachedIdx >= 2
                  ? now.subtract(const Duration(minutes: 15))
                  : null,
              inQueueAt: reachedIdx >= 3
                  ? now.subtract(const Duration(minutes: 6))
                  : null,
              withDoctorAt: reachedIdx >= 4
                  ? now.subtract(const Duration(minutes: 1))
                  : null,
              helperName: 'Priya',
              compact: true,
            ),
          ],
        ),
      ),
    );
  }
}
