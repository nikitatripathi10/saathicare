// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:saathicare_client/saathicare_client.dart';

import '../theme/saathi_theme.dart';
import '../widgets/common_widgets.dart';

/// Landing screen with clear emotional headline, two large CTAs,
/// a subtle live-timeline preview card, and a 3-step "How it works" section.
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
        final isWide = constraints.maxWidth >= 860;
        return ResponsiveContainer(
          padding: EdgeInsets.symmetric(
            horizontal: isWide ? 28 : 18,
            vertical: isWide ? 36 : 22,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (isWide)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(flex: 6, child: _buildHeroContent(context, true)),
                    const SizedBox(width: 36),
                    const Expanded(flex: 4, child: _PreviewTimelineCard()),
                  ],
                )
              else ...[
                _buildHeroContent(context, false),
                const SizedBox(height: 24),
                const _PreviewTimelineCard(),
              ],
              const SizedBox(height: 36),
              GentleReveal(
                delayMs: 120,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'How it works',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: SaathiColors.ink,
                        letterSpacing: -0.4,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Simple, calm, and private in three easy steps.',
                      style: TextStyle(
                        fontSize: 15,
                        color: SaathiColors.inkMuted,
                      ),
                    ),
                    const SizedBox(height: 18),
                    if (isWide)
                      const Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: _StepCard(
                              number: '1',
                              icon: Icons.edit_calendar_rounded,
                              tint: SaathiColors.tealLight,
                              iconColor: SaathiColors.teal,
                              title: 'Book a companion',
                              description:
                                  'Pick a hospital, time, and help needed. Receive a private tracking code right away.',
                            ),
                          ),
                          SizedBox(width: 16),
                          Expanded(
                            child: _StepCard(
                              number: '2',
                              icon: Icons.shield_outlined,
                              tint: SaathiColors.coralLight,
                              iconColor: SaathiColors.coralDark,
                              title: 'Helper accepts privately',
                              description:
                                  'Companions see only hospital, time, and help needed — never your booking code.',
                            ),
                          ),
                          SizedBox(width: 16),
                          Expanded(
                            child: _StepCard(
                              number: '3',
                              icon: Icons.timeline_rounded,
                              tint: SaathiColors.tealLight,
                              iconColor: SaathiColors.tealDark,
                              title: 'Follow every step live',
                              description:
                                  'Watch updates flow in real time from Requested to Done with exact timestamps.',
                            ),
                          ),
                        ],
                      )
                    else
                      const Column(
                        children: [
                          _StepCard(
                            number: '1',
                            icon: Icons.edit_calendar_rounded,
                            tint: SaathiColors.tealLight,
                            iconColor: SaathiColors.teal,
                            title: 'Book a companion',
                            description:
                                'Pick a hospital, time, and help needed. Receive a private tracking code right away.',
                          ),
                          SizedBox(height: 12),
                          _StepCard(
                            number: '2',
                            icon: Icons.shield_outlined,
                            tint: SaathiColors.coralLight,
                            iconColor: SaathiColors.coralDark,
                            title: 'Helper accepts privately',
                            description:
                                'Companions see only hospital, time, and help needed — never your booking code.',
                          ),
                          SizedBox(height: 12),
                          _StepCard(
                            number: '3',
                            icon: Icons.timeline_rounded,
                            tint: SaathiColors.tealLight,
                            iconColor: SaathiColors.tealDark,
                            title: 'Follow every step live',
                            description:
                                'Watch updates flow in real time from Requested to Done with exact timestamps.',
                          ),
                        ],
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 28),
              GentleReveal(
                delayMs: 200,
                child: InkWell(
                  onTap: onHelperTap,
                  borderRadius: BorderRadius.circular(18),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 18,
                    ),
                    decoration: BoxDecoration(
                      color: SaathiColors.coralLight,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: SaathiColors.coral.withValues(alpha: 0.28),
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.health_and_safety_rounded,
                            color: SaathiColors.coralDark,
                          ),
                        ),
                        const SizedBox(width: 14),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Are you a hospital companion?',
                                style: TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 15.5,
                                  color: SaathiColors.ink,
                                ),
                              ),
                              SizedBox(height: 2),
                              Text(
                                'Open the Helper Dashboard to accept open visits and post step-by-step updates.',
                                style: TextStyle(
                                  fontSize: 13.5,
                                  color: SaathiColors.inkMuted,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Icon(
                          Icons.arrow_forward_rounded,
                          color: SaathiColors.coralDark,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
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
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: SaathiColors.tealLight,
              borderRadius: BorderRadius.circular(999),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.favorite_rounded,
                  size: 14,
                  color: SaathiColors.coralDark,
                ),
                SizedBox(width: 6),
                Text(
                  'Inspired by peizhen hospital companions',
                  style: TextStyle(
                    color: SaathiColors.tealDark,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text(
            "Your parents don't have to go alone",
            style: TextStyle(
              fontSize: isWide ? 44 : 33,
              fontWeight: FontWeight.w800,
              color: SaathiColors.ink,
              height: 1.1,
              letterSpacing: -1.0,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            'Living away from home? Book a trusted hospital companion to guide your parents through queues and check-ins — and follow every milestone live from wherever you are.',
            style: TextStyle(
              fontSize: isWide ? 16.5 : 15,
              color: SaathiColors.inkMuted,
              height: 1.55,
            ),
          ),
          const SizedBox(height: 26),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              SizedBox(
                width: isWide ? null : double.infinity,
                child: FilledButton.icon(
                  onPressed: onBookTap,
                  icon: const Icon(Icons.add_circle_outline_rounded),
                  label: const Text('Book a helper'),
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 28,
                      vertical: 18,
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
                  icon: const Icon(Icons.radar_rounded),
                  label: const Text('Track a visit'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 28,
                      vertical: 18,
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
          const SizedBox(height: 18),
          const Wrap(
            spacing: 16,
            runSpacing: 8,
            children: [
              _TrustChip(
                icon: Icons.lock_outline_rounded,
                label: 'Private tracking codes',
              ),
              _TrustChip(
                icon: Icons.bolt_rounded,
                label: 'Live status timeline',
              ),
              _TrustChip(
                icon: Icons.no_accounts_outlined,
                label: 'No login needed (prototype)',
              ),
            ],
          ),
        ],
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
        Icon(icon, size: 15, color: SaathiColors.teal),
        const SizedBox(width: 5),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w600,
            color: SaathiColors.inkMuted,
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
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: tint,
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: Icon(icon, color: iconColor, size: 22),
                ),
                const Spacer(),
                Text(
                  'STEP $number',
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.8,
                    color: SaathiColors.inkMuted.withValues(alpha: 0.7),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              title,
              style: const TextStyle(
                fontSize: 16.5,
                fontWeight: FontWeight.w800,
                color: SaathiColors.ink,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              description,
              style: const TextStyle(
                fontSize: 13.5,
                color: SaathiColors.inkMuted,
                height: 1.45,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PreviewTimelineCard extends StatelessWidget {
  const _PreviewTimelineCard();

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now().toUtc();
    return GentleReveal(
      delayMs: 80,
      child: Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: SaathiColors.border),
          boxShadow: [
            BoxShadow(
              color: SaathiColors.teal.withValues(alpha: 0.08),
              blurRadius: 28,
              offset: const Offset(0, 14),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Text(
                  'LIVE VISIT PREVIEW',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.9,
                    color: SaathiColors.tealDark,
                  ),
                ),
                Spacer(),
                ConnectionBadge(isLiveStream: true),
              ],
            ),
            const SizedBox(height: 10),
            const Text(
              'CityCare General Hospital',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w800,
                color: SaathiColors.ink,
              ),
            ),
            const SizedBox(height: 2),
            const Text(
              'Companion: Priya • Wheelchair assistance',
              style: TextStyle(fontSize: 13, color: SaathiColors.inkMuted),
            ),
            const Divider(height: 24, color: SaathiColors.border),
            VisitTimeline(
              currentStatus: BookingStatus.inQueue,
              createdAt: now.subtract(const Duration(minutes: 42)),
              acceptedAt: now.subtract(const Duration(minutes: 34)),
              reachedAt: now.subtract(const Duration(minutes: 15)),
              inQueueAt: now.subtract(const Duration(minutes: 6)),
              helperName: 'Priya',
              compact: true,
            ),
          ],
        ),
      ),
    );
  }
}

