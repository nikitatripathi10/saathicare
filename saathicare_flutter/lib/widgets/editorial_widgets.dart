import 'dart:async';
import 'dart:math' as math;

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:saathicare_client/saathicare_client.dart';

import '../theme/saathi_theme.dart';
import 'common_widgets.dart';

/// Deep botanical forest hero card with gently drifting emerald & coral aura orbs
/// and delicate architectural dot-grid texture (inspired by Oscar Health & Carbon Health).
class AmbientHeroCanvas extends StatefulWidget {
  const AmbientHeroCanvas({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(36),
    this.borderRadius = 28,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double borderRadius;

  @override
  State<AmbientHeroCanvas> createState() => _AmbientHeroCanvasState();
}

class _AmbientHeroCanvasState extends State<AmbientHeroCanvas>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 12),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(widget.borderRadius);
    return Container(
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: [
          BoxShadow(
            color: SaathiColors.tealDark.withValues(alpha: 0.22),
            blurRadius: 38,
            offset: const Offset(0, 18),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: Stack(
          children: [
            Positioned.fill(
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, _) => CustomPaint(
                  painter: _BotanicalMeshPainter(_controller.value),
                ),
              ),
            ),
            Padding(padding: widget.padding, child: widget.child),
          ],
        ),
      ),
    );
  }
}

class _BotanicalMeshPainter extends CustomPainter {
  _BotanicalMeshPainter(this.t);

  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    // Rich deep botanical base gradient
    final basePaint = Paint()
      ..shader = const LinearGradient(
        colors: [
          Color(0xFF0A2A27),
          Color(0xFF0D3B37),
          Color(0xFF0F514B),
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ).createShader(Offset.zero & size);
    canvas.drawRect(Offset.zero & size, basePaint);

    // Drifting emerald luminous orb
    final orb1Center = Offset(
      size.width * (0.22 + 0.08 * math.sin(t * math.pi)),
      size.height * (0.18 + 0.07 * math.cos(t * math.pi)),
    );
    final orb1Radius = size.shortestSide * 0.85;
    canvas.drawCircle(
      orb1Center,
      orb1Radius,
      Paint()
        ..shader = RadialGradient(
          colors: [
            const Color(0xFF1CB8A8).withValues(alpha: 0.28),
            const Color(0xFF1CB8A8).withValues(alpha: 0.0),
          ],
        ).createShader(Rect.fromCircle(center: orb1Center, radius: orb1Radius)),
    );

    // Drifting warm coral sunset orb (creates luxury warmth like Papa/Oscar)
    final orb2Center = Offset(
      size.width * (0.88 - 0.06 * math.cos(t * math.pi)),
      size.height * (0.82 - 0.08 * math.sin(t * math.pi)),
    );
    final orb2Radius = size.shortestSide * 0.72;
    canvas.drawCircle(
      orb2Center,
      orb2Radius,
      Paint()
        ..shader = RadialGradient(
          colors: [
            SaathiColors.coral.withValues(alpha: 0.28),
            SaathiColors.coral.withValues(alpha: 0.0),
          ],
        ).createShader(Rect.fromCircle(center: orb2Center, radius: orb2Radius)),
    );

    // Subtle delicate dot-grid texture
    final dotPaint = Paint()..color = Colors.white.withValues(alpha: 0.045);
    const step = 28.0;
    for (double x = 14; x < size.width; x += step) {
      for (double y = 14; y < size.height; y += step) {
        canvas.drawCircle(Offset(x, y), 1.1, dotPaint);
      }
    }

    // Fine botanical curved arc decoration in top-right
    final arcPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.07)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;
    canvas.drawCircle(
      Offset(size.width * 0.96, size.height * 0.08),
      size.shortestSide * 0.56,
      arcPaint,
    );
    canvas.drawCircle(
      Offset(size.width * 0.96, size.height * 0.08),
      size.shortestSide * 0.42,
      arcPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _BotanicalMeshPainter oldDelegate) =>
      oldDelegate.t != t;
}

/// Interactive Summer-Health-inspired floating phone preview inside the hero.
/// Users can tap Hospital / Bank / Travel tabs right in the hero to preview
/// live companion updates, ETA, and Care Log chat bubbles!
class HeroInteractivePhoneCard extends StatefulWidget {
  const HeroInteractivePhoneCard({super.key});

  @override
  State<HeroInteractivePhoneCard> createState() =>
      _HeroInteractivePhoneCardState();
}

class _HeroInteractivePhoneCardState extends State<HeroInteractivePhoneCard> {
  static const _scenes = [
    (
      category: ServiceCategory.hospital,
      tab: 'Hospital',
      location: 'CityCare General Hospital',
      companion: 'Priya Sharma',
      initials: 'PS',
      eta: '12 min',
      status: BookingStatus.inQueue,
      chat: 'We checked in at OPD Desk 3. Token #14 is up next — Mom is seated comfortably.',
      time: '10:24 AM',
    ),
    (
      category: ServiceCategory.bank,
      tab: 'Bank',
      location: 'National Bank Main Branch',
      companion: 'Meera Iyer',
      initials: 'MI',
      eta: '8 min',
      status: BookingStatus.withDoctor,
      chat: 'Pension KYC forms are verified. Waiting for the final branch stamp now.',
      time: '11:40 AM',
    ),
    (
      category: ServiceCategory.travel,
      tab: 'Travel',
      location: 'Airport Terminal 1',
      companion: 'Arjun Nair',
      initials: 'AN',
      eta: 'Gate 6',
      status: BookingStatus.reached,
      chat: 'Met both parents at Gate 2 with a luggage trolley. Heading calmly to check-in.',
      time: '4:15 PM',
    ),
  ];

  int _selected = 0;
  Timer? _autoCycle;

  @override
  void initState() {
    super.initState();
    _autoCycle = Timer.periodic(const Duration(seconds: 4), (_) {
      if (!mounted) return;
      setState(() => _selected = (_selected + 1) % _scenes.length);
    });
  }

  @override
  void dispose() {
    _autoCycle?.cancel();
    super.dispose();
  }

  void _pick(int idx) {
    _autoCycle?.cancel();
    setState(() => _selected = idx);
  }

  @override
  Widget build(BuildContext context) {
    final scene = _scenes[_selected];
    final meta = categoryMetaFor(scene.category);
    final reachedIdx = kOrderedStatuses.indexOf(scene.status);

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(32),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.28),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.26),
            blurRadius: 34,
            offset: const Offset(0, 18),
          ),
        ],
      ),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Interactive tab switcher inside the phone mockup
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: SaathiColors.cream,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Row(
                children: List.generate(_scenes.length, (i) {
                  final active = i == _selected;
                  return Expanded(
                    child: InkWell(
                      onTap: () => _pick(i),
                      borderRadius: BorderRadius.circular(999),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 220),
                        padding: const EdgeInsets.symmetric(vertical: 7),
                        decoration: BoxDecoration(
                          color: active ? Colors.white : Colors.transparent,
                          borderRadius: BorderRadius.circular(999),
                          boxShadow: active
                              ? [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.06),
                                    blurRadius: 8,
                                    offset: const Offset(0, 2),
                                  ),
                                ]
                              : null,
                        ),
                        child: Text(
                          _scenes[i].tab,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w800,
                            color: active
                                ? SaathiColors.tealDark
                                : SaathiColors.inkMuted,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
            const SizedBox(height: 14),

            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: Column(
                key: ValueKey(_selected),
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 19,
                        backgroundColor: meta.tint,
                        child: Text(
                          scene.initials,
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w800,
                            color: meta.color,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Flexible(
                                  child: Text(
                                    scene.companion,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w800,
                                      color: SaathiColors.ink,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 4),
                                const Icon(
                                  Icons.verified_rounded,
                                  size: 14,
                                  color: SaathiColors.teal,
                                ),
                              ],
                            ),
                            Text(
                              scene.location,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 11.5,
                                color: SaathiColors.inkMuted,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: SaathiColors.coralLight,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          scene.eta,
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            color: SaathiColors.coralDark,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Summer-Health-inspired live care message bubble
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: meta.tint,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(4),
                        topRight: Radius.circular(16),
                        bottomLeft: Radius.circular(16),
                        bottomRight: Radius.circular(16),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '"${scene.chat}"',
                          style: const TextStyle(
                            fontSize: 12.2,
                            fontWeight: FontWeight.w600,
                            color: SaathiColors.ink,
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Wrap(
                          alignment: WrapAlignment.spaceBetween,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          spacing: 8,
                          runSpacing: 4,
                          children: [
                            const ConnectionBadge(isLiveStream: true),
                            Text(
                              scene.time,
                              style: const TextStyle(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w700,
                                color: SaathiColors.inkMuted,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),

                  VisitProgressBar(status: scene.status),
                  const SizedBox(height: 10),

                  // Ultra-clean 6-dot milestone strip
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(kOrderedStatuses.length, (i) {
                      final done = i < reachedIdx;
                      final current = i == reachedIdx;
                      return Flexible(
                        child: Column(
                          children: [
                            Container(
                              width: current ? 12 : 8,
                              height: current ? 12 : 8,
                              decoration: BoxDecoration(
                                color: done
                                    ? meta.color
                                    : current
                                        ? SaathiColors.coral
                                        : SaathiColors.border,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              meta.stepLabels[i].split(' ').first,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 9.2,
                                fontWeight: (done || current)
                                    ? FontWeight.w800
                                    : FontWeight.w500,
                                color: (done || current)
                                    ? SaathiColors.ink
                                    : SaathiColors.inkSubtle,
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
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

/// Editorial horizontal highlight strip with live trust & capability pills.
class TrustMarqueeStrip extends StatelessWidget {
  const TrustMarqueeStrip({super.key});

  static const _items = [
    (Icons.verified_user_rounded, 'Admin-verified companions'),
    (Icons.shield_rounded, 'Privacy-shielded dispatch'),
    (Icons.bolt_rounded, 'Real-time WebSocket tracking'),
    (Icons.forum_rounded, 'Shared family Care Log'),
    (Icons.emergency_rounded, 'One-tap SOS escalation'),
    (Icons.star_rounded, 'Verified family ratings'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      decoration: BoxDecoration(
        color: SaathiColors.cream,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: SaathiColors.border),
      ),
      child: Wrap(
        alignment: WrapAlignment.spaceEvenly,
        spacing: 20,
        runSpacing: 10,
        children: _items
            .map(
              (item) => Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(item.$1, size: 16, color: SaathiColors.tealDark),
                  const SizedBox(width: 7),
                  Flexible(
                    child: Text(
                      item.$2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: SaathiColors.ink,
                      ),
                    ),
                  ),
                ],
              ),
            )
            .toList(),
      ),
    );
  }
}

/// Papa.com-inspired human story testimonial card with expressive serif pull-quote.
class EditorialStoryCard extends StatelessWidget {
  const EditorialStoryCard({
    super.key,
    required this.quote,
    required this.author,
    required this.city,
    required this.category,
    required this.initials,
  });

  final String quote;
  final String author;
  final String city;
  final ServiceCategory category;
  final String initials;

  @override
  Widget build(BuildContext context) {
    final meta = categoryMetaFor(category);
    return HoverLiftCard(
      color: Colors.white,
      borderColor: SaathiColors.border,
      hoverBorderColor: meta.color,
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Row(
                children: List.generate(
                  5,
                  (_) => const Icon(
                    Icons.star_rounded,
                    size: 15,
                    color: Color(0xFFD97706),
                  ),
                ),
              ),
              const Spacer(),
              CategoryPill(category: category, compact: true),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            '"$quote"',
            style: GoogleFonts.fraunces(
              fontSize: 16.5,
              fontWeight: FontWeight.w500,
              color: SaathiColors.ink,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              CircleAvatar(
                radius: 17,
                backgroundColor: meta.tint,
                child: Text(
                  initials,
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w800,
                    color: meta.color,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      author,
                      style: const TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w800,
                        color: SaathiColors.ink,
                      ),
                    ),
                    Text(
                      city,
                      style: const TextStyle(
                        fontSize: 12,
                        color: SaathiColors.inkMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Editorial badge pill used above section titles.
class EditorialEyebrow extends StatelessWidget {
  const EditorialEyebrow(
    this.text, {
    super.key,
    this.color = SaathiColors.tealDark,
    this.background = SaathiColors.tealLight,
  });

  final String text;
  final Color color;
  final Color background;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text.toUpperCase(),
        style: TextStyle(
          fontSize: 10.5,
          fontWeight: FontWeight.w800,
          letterSpacing: 1.1,
          color: color,
        ),
      ),
    );
  }
}

/// Warm botanical decorative emblem used in featured service bento tiles.
class EditorialArtBanner extends StatelessWidget {
  const EditorialArtBanner({
    super.key,
    required this.icon,
    required this.color,
    required this.tint,
    required this.duration,
  });

  final IconData icon;
  final Color color;
  final Color tint;
  final String duration;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 76,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: tint,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Stack(
        alignment: Alignment.centerLeft,
        children: [
          Positioned(
            right: -18,
            top: -18,
            child: Container(
              width: 78,
              height: 78,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            right: 26,
            bottom: -24,
            child: Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.08),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(13),
                  boxShadow: [
                    BoxShadow(
                      color: color.withValues(alpha: 0.14),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Icon(icon, color: color, size: 22),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.88),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  duration,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    color: color,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
