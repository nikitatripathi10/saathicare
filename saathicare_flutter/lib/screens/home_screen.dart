// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:saathicare_client/saathicare_client.dart';

import '../theme/saathi_theme.dart';
import '../widgets/common_widgets.dart';
import '../widgets/editorial_widgets.dart';

/// Editorial Healthcare & Bento Overview inspired by:
/// - Papa.com (warm human-first ivory & serif tone, real stories, trust pillars)
/// - Oscar Health & Summer Health (interactive live companion phone mockup, stadium CTAs)
/// - Carbon Health (transparent visit durations & named verified companions)
/// - Kite Admin Dashboard (crisp bento grid & quick role portal navigation)
class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.onBookCategory,
    required this.onTrackTap,
    required this.onHelperTap,
    required this.onAdminTap,
    required this.onNetworkTap,
  });

  final ValueChanged<ServiceCategory> onBookCategory;
  final VoidCallback onTrackTap;
  final VoidCallback onHelperTap;
  final VoidCallback onAdminTap;
  final VoidCallback onNetworkTap;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 880;
        final isMedium = constraints.maxWidth >= 600;
        final serviceCols = isWide ? 3 : (isMedium ? 2 : 1);

        return ResponsiveContainer(
          maxWidth: 1160,
          padding: EdgeInsets.symmetric(
            horizontal: isWide ? 28 : 16,
            vertical: isWide ? 26 : 18,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 1. Editorial Ambient Botanical Hero + Interactive Live Phone Mockup
              AmbientHeroCanvas(
                padding: EdgeInsets.all(isWide ? 38 : 24),
                child: isWide
                    ? Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            flex: 6,
                            child: _HeroCopy(
                              isWide: true,
                              onBookTap: () =>
                                  onBookCategory(ServiceCategory.hospital),
                              onTrackTap: onTrackTap,
                            ),
                          ),
                          const SizedBox(width: 34),
                          const Expanded(
                            flex: 5,
                            child: GentleFloat(
                              amplitude: 5,
                              child: HeroInteractivePhoneCard(),
                            ),
                          ),
                        ],
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _HeroCopy(
                            isWide: false,
                            onBookTap: () =>
                                onBookCategory(ServiceCategory.hospital),
                            onTrackTap: onTrackTap,
                          ),
                          const SizedBox(height: 26),
                          const HeroInteractivePhoneCard(),
                        ],
                      ),
              ),

              const SizedBox(height: 18),

              // 2. Warm Cream Trust & Safety Strip
              const GentleReveal(
                delayMs: 70,
                child: TrustMarqueeStrip(),
              ),

              const SizedBox(height: 36),

              // 3. Asymmetric Editorial Bento Feature Grid (Oscar/Kite inspired)
              GentleReveal(
                delayMs: 110,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const EditorialEyebrow('Beyond hospitals'),
                    const SizedBox(height: 10),
                    Text(
                      'Care for every everyday moment',
                      style: editorialHeading(
                        size: isWide ? 34 : 26,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Pick a category to book a verified companion with tailored steps, live ETA, and real-time updates.',
                      style: TextStyle(
                        fontSize: 15,
                        color: SaathiColors.inkMuted,
                      ),
                    ),
                    const SizedBox(height: 20),
                    _ResponsiveGrid(
                      columns: serviceCols,
                      spacing: 16,
                      children: kServiceCategories.map((meta) {
                        return HoverLiftCard(
                          onTap: () => onBookCategory(meta.category),
                          hoverBorderColor: meta.color,
                          padding: const EdgeInsets.all(16),
                          borderRadius: 22,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              EditorialArtBanner(
                                icon: meta.icon,
                                color: meta.color,
                                tint: meta.tint,
                                duration: meta.typicalDuration,
                              ),
                              const SizedBox(height: 14),
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      meta.label,
                                      style: const TextStyle(
                                        fontSize: 16.5,
                                        fontWeight: FontWeight.w800,
                                        color: SaathiColors.ink,
                                      ),
                                    ),
                                  ),
                                  Icon(
                                    Icons.arrow_outward_rounded,
                                    size: 18,
                                    color: meta.color,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 5),
                              Text(
                                meta.tagline,
                                style: const TextStyle(
                                  fontSize: 13.5,
                                  color: SaathiColors.inkMuted,
                                  height: 1.45,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Wrap(
                                spacing: 5,
                                runSpacing: 4,
                                children: [
                                  _MiniStepChip(meta.stepLabels[2], meta.color),
                                  _MiniStepChip(meta.stepLabels[4], meta.color),
                                  _MiniStepChip(meta.stepLabels[5], meta.color),
                                ],
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              // 4. How It Works — Warm Cream Editorial Band
              GentleReveal(
                delayMs: 150,
                child: Container(
                  padding: EdgeInsets.all(isWide ? 32 : 22),
                  decoration: BoxDecoration(
                    color: SaathiColors.cream,
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(color: SaathiColors.border),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const EditorialEyebrow(
                        'How it works',
                        color: SaathiColors.coralDark,
                        background: SaathiColors.coralLight,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Peace of mind in three calm steps',
                        style: editorialHeading(size: isWide ? 32 : 24),
                      ),
                      const SizedBox(height: 20),
                      _ResponsiveGrid(
                        columns: isWide ? 3 : 1,
                        spacing: 16,
                        children: const [
                          _EditorialStepCard(
                            step: '01',
                            icon: Icons.edit_calendar_rounded,
                            color: SaathiColors.teal,
                            tint: SaathiColors.tealLight,
                            title: 'Request in 30 seconds',
                            body:
                                'Choose a care category, Standard or Priority timing, and receive an unforgeable private code.',
                          ),
                          _EditorialStepCard(
                            step: '02',
                            icon: Icons.shield_outlined,
                            color: SaathiColors.coralDark,
                            tint: SaathiColors.coralLight,
                            title: 'Privacy-first companion match',
                            body:
                                'Verified companions see only category, location, and time — never codes, names, or private notes.',
                          ),
                          _EditorialStepCard(
                            step: '03',
                            icon: Icons.forum_outlined,
                            color: Color(0xFF0369A1),
                            tint: Color(0xFFE0F2FE),
                            title: 'Follow live & rate care',
                            body:
                                'Stream 6 milestones, live ETA, Care Log notes, SOS escalation, and share a 1–5 star review.',
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // 5. Family Stories Section (Papa.com human warmth!)
              GentleReveal(
                delayMs: 190,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const EditorialEyebrow('Real peace of mind'),
                    const SizedBox(height: 10),
                    Text(
                      'Loved by families living miles away',
                      style: editorialHeading(size: isWide ? 32 : 24),
                    ),
                    const SizedBox(height: 18),
                    _ResponsiveGrid(
                      columns: isWide ? 3 : 1,
                      spacing: 16,
                      children: const [
                        EditorialStoryCard(
                          quote:
                              'Watching every hospital update live — from reception to doctor check-in — took away hours of panic.',
                          author: 'Ritu K.',
                          city: 'Living in Bengaluru • Parents in Lucknow',
                          category: ServiceCategory.hospital,
                          initials: 'RK',
                        ),
                        EditorialStoryCard(
                          quote:
                              'Our companion handled my dad’s pension KYC smoothly and posted notes at every counter.',
                          author: 'Siddharth M.',
                          city: 'Living in Pune • Father in Jaipur',
                          category: ServiceCategory.bank,
                          initials: 'SM',
                        ),
                        EditorialStoryCard(
                          quote:
                              'Arjun met my parents right at departures with a trolley. Best travel day they’ve had in years.',
                          author: 'Neha D.',
                          city: 'Living in Hyderabad • Parents in Kochi',
                          category: ServiceCategory.travel,
                          initials: 'ND',
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 36),

              // 6. Explore Portals Asymmetric Bento Row
              GentleReveal(
                delayMs: 220,
                child: _PortalShowcaseRow(
                  isWide: isWide,
                  onNetworkTap: onNetworkTap,
                  onHelperTap: onHelperTap,
                  onAdminTap: onAdminTap,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _HeroCopy extends StatelessWidget {
  const _HeroCopy({
    required this.isWide,
    required this.onBookTap,
    required this.onTrackTap,
  });

  final bool isWide;
  final VoidCallback onBookTap;
  final VoidCallback onTrackTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: Colors.white.withValues(alpha: 0.22)),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.auto_awesome_rounded, size: 14, color: Color(0xFFFFB5A6)),
              SizedBox(width: 7),
              Flexible(
                child: Text(
                  'Trusted Companion Care Across 6 Services',
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Text(
          "Your parents don't have to go alone",
          style: GoogleFonts.fraunces(
            fontSize: isWide ? 48 : 34,
            fontWeight: FontWeight.w600,
            color: Colors.white,
            height: 1.05,
            letterSpacing: -1.1,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Book a caring, verified companion for hospital visits, bank errands, groceries, airport escorts, or home check-ins — and watch every milestone stream live.',
          style: TextStyle(
            fontSize: isWide ? 16 : 14.5,
            color: const Color(0xFFDCEEEB),
            height: 1.55,
          ),
        ),
        const SizedBox(height: 26),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            FilledButton.icon(
              onPressed: onBookTap,
              icon: const Icon(Icons.arrow_forward_rounded, size: 18),
              label: const Text('Book a helper'),
              style: FilledButton.styleFrom(
                backgroundColor: SaathiColors.coral,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 26,
                  vertical: 17,
                ),
              ),
            ),
            OutlinedButton.icon(
              onPressed: onTrackTap,
              icon: const Icon(Icons.radar_rounded, size: 18),
              label: const Text('Track a visit'),
              style: OutlinedButton.styleFrom(
                backgroundColor: Colors.white.withValues(alpha: 0.1),
                foregroundColor: Colors.white,
                side: BorderSide(
                  color: Colors.white.withValues(alpha: 0.45),
                  width: 1.3,
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 17,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        // Carbon/Summer-style response & trust micro-metrics
        Wrap(
          spacing: 24,
          runSpacing: 10,
          children: const [
            _HeroMetric('6', 'Care categories'),
            _HeroMetric('~4 min', 'Live matching'),
            _HeroMetric('4.9 ★', 'Family rating'),
          ],
        ),
      ],
    );
  }
}

class _HeroMetric extends StatelessWidget {
  const _HeroMetric(this.value, this.label);

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: GoogleFonts.fraunces(
            fontSize: 22,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: Color(0xFFBBD9D5),
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _MiniStepChip extends StatelessWidget {
  const _MiniStepChip(this.label, this.color);

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 10.5,
          fontWeight: FontWeight.w700,
          color: color,
        ),
      ),
    );
  }
}

class _EditorialStepCard extends StatelessWidget {
  const _EditorialStepCard({
    required this.step,
    required this.icon,
    required this.color,
    required this.tint,
    required this.title,
    required this.body,
  });

  final String step;
  final IconData icon;
  final Color color;
  final Color tint;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return HoverLiftCard(
      color: Colors.white,
      padding: const EdgeInsets.all(22),
      borderRadius: 22,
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
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: color, size: 22),
              ),
              const Spacer(),
              Text(
                step,
                style: GoogleFonts.fraunces(
                  fontSize: 28,
                  fontWeight: FontWeight.w500,
                  color: SaathiColors.ink.withValues(alpha: 0.16),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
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
            body,
            style: const TextStyle(
              fontSize: 13.5,
              color: SaathiColors.inkMuted,
              height: 1.48,
            ),
          ),
        ],
      ),
    );
  }
}

class _PortalShowcaseRow extends StatelessWidget {
  const _PortalShowcaseRow({
    required this.isWide,
    required this.onNetworkTap,
    required this.onHelperTap,
    required this.onAdminTap,
  });

  final bool isWide;
  final VoidCallback onNetworkTap;
  final VoidCallback onHelperTap;
  final VoidCallback onAdminTap;

  @override
  Widget build(BuildContext context) {
    return _ResponsiveGrid(
      columns: isWide ? 3 : 1,
      spacing: 16,
      children: [
        HoverLiftCard(
          onTap: onNetworkTap,
          color: Colors.white,
          padding: const EdgeInsets.all(22),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              EditorialEyebrow('Directory'),
              SizedBox(height: 12),
              Text(
                'Care Network',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w800,
                  color: SaathiColors.ink,
                ),
              ),
              SizedBox(height: 5),
              Text(
                'Explore verified companions, ratings, cities, languages, or apply to join.',
                style: TextStyle(fontSize: 13.5, color: SaathiColors.inkMuted),
              ),
              SizedBox(height: 14),
              Row(
                children: [
                  Text(
                    'Explore directory',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: SaathiColors.tealDark,
                    ),
                  ),
                  SizedBox(width: 4),
                  Icon(Icons.arrow_forward_rounded, size: 15, color: SaathiColors.tealDark),
                ],
              ),
            ],
          ),
        ),
        HoverLiftCard(
          onTap: onHelperTap,
          color: SaathiColors.coralLight,
          borderColor: SaathiColors.coral.withValues(alpha: 0.3),
          hoverBorderColor: SaathiColors.coralDark,
          padding: const EdgeInsets.all(22),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              EditorialEyebrow(
                'For Companions',
                color: SaathiColors.coralDark,
                background: Colors.white,
              ),
              SizedBox(height: 12),
              Text(
                'Companion Desk',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w800,
                  color: SaathiColors.ink,
                ),
              ),
              SizedBox(height: 5),
              Text(
                'Accept open visits with privacy protection, share ETA, and post Care Log updates.',
                style: TextStyle(fontSize: 13.5, color: SaathiColors.inkMuted),
              ),
              SizedBox(height: 14),
              Row(
                children: [
                  Text(
                    'Open desk',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: SaathiColors.coralDark,
                    ),
                  ),
                  SizedBox(width: 4),
                  Icon(Icons.arrow_forward_rounded, size: 15, color: SaathiColors.coralDark),
                ],
              ),
            ],
          ),
        ),
        HoverLiftCard(
          onTap: onAdminTap,
          color: SaathiColors.tealDark,
          borderColor: SaathiColors.tealDark,
          hoverBorderColor: SaathiColors.tealMid,
          padding: const EdgeInsets.all(22),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              EditorialEyebrow(
                'Operations',
                color: Colors.white,
                background: Color(0xFF1F5450),
              ),
              SizedBox(height: 12),
              Text(
                'Admin Console',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 5),
              Text(
                'Live KPIs, SOS alerts, masked visit table, category chart & companion approvals.',
                style: TextStyle(fontSize: 13.5, color: Color(0xFFCAE3DF)),
              ),
              SizedBox(height: 14),
              Row(
                children: [
                  Text(
                    'Open console',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFFFFC1B4),
                    ),
                  ),
                  SizedBox(width: 4),
                  Icon(Icons.arrow_forward_rounded, size: 15, color: Color(0xFFFFC1B4)),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ResponsiveGrid extends StatelessWidget {
  const _ResponsiveGrid({
    required this.columns,
    required this.spacing,
    required this.children,
  });

  final int columns;
  final double spacing;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final rows = <Widget>[];
    for (var i = 0; i < children.length; i += columns) {
      final rowChildren = <Widget>[];
      for (var j = 0; j < columns; j++) {
        if (i + j < children.length) {
          rowChildren.add(Expanded(child: children[i + j]));
        } else {
          rowChildren.add(const Expanded(child: SizedBox()));
        }
        if (j < columns - 1) rowChildren.add(SizedBox(width: spacing));
      }
      rows.add(
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: rowChildren,
          ),
        ),
      );
      if (i + columns < children.length) {
        rows.add(SizedBox(height: spacing));
      }
    }
    return Column(children: rows);
  }
}
