import 'dart:async';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:saathicare_client/saathicare_client.dart';

import '../theme/saathi_theme.dart';
import '../widgets/common_widgets.dart';

/// Kite-inspired Bento Overview & Landing Hub covering all 6 companion categories,
/// live cycling tracker preview, trust KPIs, and quick portal jumps.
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
        final isWide = constraints.maxWidth >= 860;
        final isMedium = constraints.maxWidth >= 600;
        final crossAxis = isWide ? 3 : (isMedium ? 2 : 1);

        return ResponsiveContainer(
          padding: EdgeInsets.symmetric(
            horizontal: isWide ? 28 : 18,
            vertical: isWide ? 28 : 20,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Top Hero Bento Row
              if (isWide)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      flex: 6,
                      child: _HeroBannerCard(
                        isWide: true,
                        onBookTap: () =>
                            onBookCategory(ServiceCategory.hospital),
                        onTrackTap: onTrackTap,
                      ),
                    ),
                    const SizedBox(width: 20),
                    const Expanded(
                      flex: 4,
                      child: GentleFloat(
                        amplitude: 4,
                        child: _CyclingTrackerCard(),
                      ),
                    ),
                  ],
                )
              else ...[
                _HeroBannerCard(
                  isWide: false,
                  onBookTap: () => onBookCategory(ServiceCategory.hospital),
                  onTrackTap: onTrackTap,
                ),
                const SizedBox(height: 18),
                const _CyclingTrackerCard(),
              ],

              const SizedBox(height: 22),

              // Platform KPI Bento Strip
              GentleReveal(
                delayMs: 80,
                child: _BentoStatsRow(
                  columns: isWide ? 4 : (isMedium ? 2 : 1),
                  onAdminTap: onAdminTap,
                  onNetworkTap: onNetworkTap,
                ),
              ),

              const SizedBox(height: 30),

              // 6 Multi-Category Everyday Services Grid
              GentleReveal(
                delayMs: 120,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Care & Companion Services',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: SaathiColors.ink,
                        letterSpacing: -0.4,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Not just hospitals — trusted, live-tracked assistance for everyday needs. Tap any card to book.',
                      style: TextStyle(
                        fontSize: 14.5,
                        color: SaathiColors.inkMuted,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _ResponsiveGrid(
                      columns: crossAxis,
                      spacing: 16,
                      children: kServiceCategories.map((meta) {
                        return HoverLiftCard(
                          onTap: () => onBookCategory(meta.category),
                          hoverBorderColor: meta.color,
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
                                      color: meta.tint,
                                      borderRadius: BorderRadius.circular(13),
                                    ),
                                    child: Icon(
                                      meta.icon,
                                      color: meta.color,
                                      size: 22,
                                    ),
                                  ),
                                  const Spacer(),
                                  Icon(
                                    Icons.arrow_outward_rounded,
                                    size: 18,
                                    color: meta.color.withValues(alpha: 0.7),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 14),
                              Text(
                                meta.label,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w800,
                                  color: SaathiColors.ink,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                meta.tagline,
                                style: const TextStyle(
                                  fontSize: 13.5,
                                  color: SaathiColors.inkMuted,
                                  height: 1.44,
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // How it works 3-step bento row
              GentleReveal(
                delayMs: 170,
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
                    const SizedBox(height: 4),
                    const Text(
                      'Three calm steps with privacy and real-time updates built right in.',
                      style: TextStyle(
                        fontSize: 14.5,
                        color: SaathiColors.inkMuted,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _ResponsiveGrid(
                      columns: isWide ? 3 : 1,
                      spacing: 16,
                      children: const [
                        _HowStepCard(
                          num: '01',
                          icon: Icons.edit_calendar_rounded,
                          tint: SaathiColors.tealLight,
                          color: SaathiColors.teal,
                          title: 'Pick a service & book',
                          desc:
                              'Choose hospital, bank, groceries, travel, tech help, or wellness check-in and get a private code.',
                        ),
                        _HowStepCard(
                          num: '02',
                          icon: Icons.shield_outlined,
                          tint: SaathiColors.coralLight,
                          color: SaathiColors.coralDark,
                          title: 'Privacy-first companion match',
                          desc:
                              'Companions see only category, location, time, and assistance needed — never your secret code.',
                        ),
                        _HowStepCard(
                          num: '03',
                          icon: Icons.timeline_rounded,
                          tint: Color(0xFFE0F2FE),
                          color: Color(0xFF0369A1),
                          title: 'Track live & rate care',
                          desc:
                              'Watch category-aware milestones, live ETA, Care Log notes, SOS alerts, and leave a star rating.',
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 26),

              // Role portals quick-launch banner
              GentleReveal(
                delayMs: 210,
                child: _RolePortalsBanner(
                  isWide: isWide,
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

class _HeroBannerCard extends StatelessWidget {
  const _HeroBannerCard({
    required this.isWide,
    required this.onBookTap,
    required this.onTrackTap,
  });

  final bool isWide;
  final VoidCallback onBookTap;
  final VoidCallback onTrackTap;

  @override
  Widget build(BuildContext context) {
    return GentleReveal(
      child: Container(
        padding: EdgeInsets.all(isWide ? 34 : 24),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF0B4F4A), Color(0xFF0F766E), Color(0xFF14988D)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: SaathiColors.teal.withValues(alpha: 0.24),
              blurRadius: 28,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(999),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.verified_rounded, size: 14, color: Colors.white),
                  SizedBox(width: 6),
                  Text(
                    'All-in-One Family Companion Platform',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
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
                fontSize: isWide ? 40 : 30,
                fontWeight: FontWeight.w800,
                color: Colors.white,
                height: 1.08,
                letterSpacing: -0.9,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'From hospital visits and bank errands to airport escorts and home wellness check-ins — book a trusted companion and follow every update live from anywhere.',
              style: TextStyle(
                fontSize: isWide ? 15.5 : 14.5,
                color: const Color(0xFFDDF4F0),
                height: 1.52,
              ),
            ),
            const SizedBox(height: 24),
            Wrap(
              spacing: 12,
              runSpacing: 10,
              children: [
                FilledButton.icon(
                  onPressed: onBookTap,
                  icon: const Icon(Icons.add_circle_outline_rounded, size: 19),
                  label: const Text('Book a helper'),
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: SaathiColors.tealDark,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 16,
                    ),
                  ),
                ),
                OutlinedButton.icon(
                  onPressed: onTrackTap,
                  icon: const Icon(Icons.radar_rounded, size: 19),
                  label: const Text('Track a visit'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side: BorderSide(
                      color: Colors.white.withValues(alpha: 0.55),
                      width: 1.4,
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 16,
                    ),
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

class _BentoStatsRow extends StatelessWidget {
  const _BentoStatsRow({
    required this.columns,
    required this.onAdminTap,
    required this.onNetworkTap,
  });

  final int columns;
  final VoidCallback onAdminTap;
  final VoidCallback onNetworkTap;

  @override
  Widget build(BuildContext context) {
    final cards = [
      const KpiBentoCard(
        label: 'Care Categories',
        value: '6',
        subtext: 'Hospital, bank, travel & home',
        icon: Icons.grid_view_rounded,
        color: SaathiColors.teal,
        tint: SaathiColors.tealLight,
      ),
      const KpiBentoCard(
        label: 'Tracking Steps',
        value: 'Live',
        subtext: 'WebSocket stream + Care Log',
        icon: Icons.sync_rounded,
        color: Color(0xFF0369A1),
        tint: Color(0xFFE0F2FE),
      ),
      HoverLiftCard(
        onTap: onNetworkTap,
        padding: const EdgeInsets.all(18),
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Care Network',
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                      color: SaathiColors.inkMuted,
                    ),
                  ),
                ),
                SizedBox(width: 6),
                Icon(
                  Icons.arrow_forward_rounded,
                  size: 17,
                  color: SaathiColors.coralDark,
                ),
              ],
            ),
            SizedBox(height: 10),
            Text(
              'Verified',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w800,
                color: SaathiColors.ink,
                letterSpacing: -0.6,
              ),
            ),
            SizedBox(height: 4),
            Text(
              'Browse ratings & languages',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: SaathiColors.inkSubtle,
              ),
            ),
          ],
        ),
      ),
      HoverLiftCard(
        onTap: onAdminTap,
        padding: const EdgeInsets.all(18),
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Operations',
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                      color: SaathiColors.inkMuted,
                    ),
                  ),
                ),
                SizedBox(width: 6),
                Icon(
                  Icons.arrow_forward_rounded,
                  size: 17,
                  color: Color(0xFF3730A3),
                ),
              ],
            ),
            SizedBox(height: 10),
            Text(
              'Admin',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w800,
                color: SaathiColors.ink,
                letterSpacing: -0.6,
              ),
            ),
            SizedBox(height: 4),
            Text(
              'SOS monitor, KPIs & approvals',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: SaathiColors.inkSubtle,
              ),
            ),
          ],
        ),
      ),
    ];

    return _ResponsiveGrid(
      columns: columns,
      spacing: 14,
      children: cards,
    );
  }
}

class _HowStepCard extends StatelessWidget {
  const _HowStepCard({
    required this.num,
    required this.icon,
    required this.tint,
    required this.color,
    required this.title,
    required this.desc,
  });

  final String num;
  final IconData icon;
  final Color tint;
  final Color color;
  final String title;
  final String desc;

  @override
  Widget build(BuildContext context) {
    return HoverLiftCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: tint,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 21),
              ),
              const Spacer(),
              Text(
                num,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: SaathiColors.ink.withValues(alpha: 0.14),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: SaathiColors.ink,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            desc,
            style: const TextStyle(
              fontSize: 13.5,
              color: SaathiColors.inkMuted,
              height: 1.45,
            ),
          ),
        ],
      ),
    );
  }
}

class _RolePortalsBanner extends StatelessWidget {
  const _RolePortalsBanner({
    required this.isWide,
    required this.onHelperTap,
    required this.onAdminTap,
  });

  final bool isWide;
  final VoidCallback onHelperTap;
  final VoidCallback onAdminTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(isWide ? 24 : 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: SaathiColors.border),
      ),
      child: isWide
          ? Row(
              children: [
                const Icon(
                  Icons.layers_rounded,
                  color: SaathiColors.teal,
                  size: 26,
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Dedicated Role Portals',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                          color: SaathiColors.ink,
                        ),
                      ),
                      Text(
                        'Open Companion Desk or Operations Admin Console to experience the full platform.',
                        style: TextStyle(
                          fontSize: 13,
                          color: SaathiColors.inkMuted,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Wrap(
                  spacing: 10,
                  runSpacing: 8,
                  children: [
                    OutlinedButton.icon(
                      onPressed: onHelperTap,
                      icon: const Icon(Icons.support_agent_rounded, size: 17),
                      label: const Text('Companion Desk'),
                    ),
                    FilledButton.icon(
                      onPressed: onAdminTap,
                      icon: const Icon(
                        Icons.admin_panel_settings_outlined,
                        size: 17,
                      ),
                      label: const Text('Admin Console'),
                    ),
                  ],
                ),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.layers_rounded,
                      color: SaathiColors.teal,
                      size: 24,
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Dedicated Role Portals',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w800,
                              color: SaathiColors.ink,
                            ),
                          ),
                          Text(
                            'Open Companion Desk or Operations Admin Console.',
                            style: TextStyle(
                              fontSize: 13,
                              color: SaathiColors.inkMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 10,
                  runSpacing: 8,
                  children: [
                    OutlinedButton.icon(
                      onPressed: onHelperTap,
                      icon: const Icon(Icons.support_agent_rounded, size: 17),
                      label: const Text('Companion Desk'),
                    ),
                    FilledButton.icon(
                      onPressed: onAdminTap,
                      icon: const Icon(
                        Icons.admin_panel_settings_outlined,
                        size: 17,
                      ),
                      label: const Text('Admin Console'),
                    ),
                  ],
                ),
              ],
            ),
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

/// Animated hero live-tracker preview that rotates across Hospital, Bank, and Travel visits.
class _CyclingTrackerCard extends StatefulWidget {
  const _CyclingTrackerCard();

  @override
  State<_CyclingTrackerCard> createState() => _CyclingTrackerCardState();
}

class _CyclingTrackerCardState extends State<_CyclingTrackerCard> {
  static const _demos = [
    (
      category: ServiceCategory.hospital,
      location: 'CityCare General Hospital',
      companion: 'Priya Sharma • Wheelchair support',
      status: BookingStatus.inQueue,
    ),
    (
      category: ServiceCategory.bank,
      location: 'National Bank Main Branch',
      companion: 'Meera Iyer • Pension KYC',
      status: BookingStatus.withDoctor,
    ),
    (
      category: ServiceCategory.travel,
      location: 'Airport Terminal 1',
      companion: 'Arjun Nair • Gate escort',
      status: BookingStatus.reached,
    ),
  ];

  int _idx = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(milliseconds: 3200), (_) {
      if (!mounted) return;
      setState(() => _idx = (_idx + 1) % _demos.length);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final demo = _demos[_idx];
    final reachedIdx = kOrderedStatuses.indexOf(demo.status);
    final now = DateTime.now().toUtc();

    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: SaathiColors.border),
        boxShadow: [
          BoxShadow(
            color: SaathiColors.ink.withValues(alpha: 0.06),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 360),
        child: Column(
          key: ValueKey(_idx),
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 8,
              runSpacing: 6,
              children: [
                CategoryPill(category: demo.category, compact: true),
                const ConnectionBadge(isLiveStream: true),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              demo.location,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w800,
                color: SaathiColors.ink,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              demo.companion,
              style: const TextStyle(
                fontSize: 13,
                color: SaathiColors.inkMuted,
              ),
            ),
            const SizedBox(height: 12),
            VisitProgressBar(status: demo.status),
            const Divider(height: 22, color: SaathiColors.border),
            VisitTimeline(
              currentStatus: demo.status,
              category: demo.category,
              createdAt: now.subtract(const Duration(minutes: 40)),
              acceptedAt: reachedIdx >= 1
                  ? now.subtract(const Duration(minutes: 30))
                  : null,
              reachedAt: reachedIdx >= 2
                  ? now.subtract(const Duration(minutes: 14))
                  : null,
              inQueueAt: reachedIdx >= 3
                  ? now.subtract(const Duration(minutes: 5))
                  : null,
              withDoctorAt: reachedIdx >= 4
                  ? now.subtract(const Duration(minutes: 1))
                  : null,
              compact: true,
            ),
          ],
        ),
      ),
    );
  }
}
