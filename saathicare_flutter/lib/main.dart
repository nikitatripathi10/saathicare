// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:saathicare_client/saathicare_client.dart';

import 'client.dart';
import 'screens/booking_form_screen.dart';
import 'screens/booking_success_screen.dart';
import 'screens/helper_dashboard_screen.dart';
import 'screens/home_screen.dart';
import 'screens/track_visit_screen.dart';
import 'theme/saathi_theme.dart';
import 'widgets/common_widgets.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const SaathiCareApp());
}

enum _AppPage { home, book, success, track, helper }

class SaathiCareApp extends StatelessWidget {
  const SaathiCareApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SaathiCare — Hospital Companion Care',
      debugShowCheckedModeBanner: false,
      theme: buildSaathiTheme(),
      home: const _AppShell(),
    );
  }
}

class _AppShell extends StatefulWidget {
  const _AppShell();

  @override
  State<_AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<_AppShell> {
  _AppPage _page = _AppPage.home;
  Booking? _lastCreatedBooking;
  String? _trackInitialCode;

  void _go(_AppPage page, {String? trackCode}) {
    setState(() {
      _page = page;
      if (trackCode != null) {
        _trackInitialCode = trackCode;
      } else if (page == _AppPage.track && _lastCreatedBooking != null) {
        _trackInitialCode = _lastCreatedBooking!.code;
      }
    });
  }

  Widget _buildPage() {
    switch (_page) {
      case _AppPage.home:
        return HomeScreen(
          key: const ValueKey('home'),
          onBookTap: () => _go(_AppPage.book),
          onTrackTap: () => _go(_AppPage.track),
          onHelperTap: () => _go(_AppPage.helper),
        );
      case _AppPage.book:
        return BookingFormScreen(
          key: const ValueKey('book'),
          onBack: () => _go(_AppPage.home),
          onBooked: (booking) {
            setState(() {
              _lastCreatedBooking = booking;
              _trackInitialCode = booking.code;
              _page = _AppPage.success;
            });
          },
        );
      case _AppPage.success:
        final created = _lastCreatedBooking;
        if (created == null) {
          return HomeScreen(
            key: const ValueKey('home-fallback'),
            onBookTap: () => _go(_AppPage.book),
            onTrackTap: () => _go(_AppPage.track),
            onHelperTap: () => _go(_AppPage.helper),
          );
        }
        return BookingSuccessScreen(
          key: const ValueKey('success'),
          booking: created,
          onTrackNow: (code) => _go(_AppPage.track, trackCode: code),
          onHome: () => _go(_AppPage.home),
        );
      case _AppPage.track:
        return TrackVisitScreen(
          key: ValueKey('track-${_trackInitialCode ?? ''}'),
          initialCode: _trackInitialCode,
          onBack: () => _go(_AppPage.home),
          onBookTap: () => _go(_AppPage.book),
        );
      case _AppPage.helper:
        return HelperDashboardScreen(
          key: const ValueKey('helper'),
          onBack: () => _go(_AppPage.home),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Clean elevated top navigation bar
          Container(
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.96),
              border: const Border(
                bottom: BorderSide(color: SaathiColors.border),
              ),
              boxShadow: [
                BoxShadow(
                  color: SaathiColors.teal.withValues(alpha: 0.04),
                  blurRadius: 12,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: SafeArea(
              bottom: false,
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1120),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final isCompact = constraints.maxWidth < 820;
                        return Row(
                          children: [
                            SaathiBrandLogo(
                              onTap: () => _go(_AppPage.home),
                              showSubtitle: !isCompact,
                            ),
                            const Spacer(),
                            if (!isCompact) ...[
                              _NavLink(
                                label: 'Home',
                                selected: _page == _AppPage.home,
                                onTap: () => _go(_AppPage.home),
                              ),
                              const SizedBox(width: 4),
                              _NavLink(
                                label: 'Track',
                                selected: _page == _AppPage.track,
                                onTap: () => _go(_AppPage.track),
                              ),
                              const SizedBox(width: 4),
                              _NavLink(
                                label: 'Companions',
                                selected: _page == _AppPage.helper,
                                onTap: () => _go(_AppPage.helper),
                              ),
                              const SizedBox(width: 10),
                              FilledButton(
                                onPressed: () => _go(_AppPage.book),
                                style: FilledButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 18,
                                    vertical: 12,
                                  ),
                                  textStyle: const TextStyle(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                child: const Text('Book a helper'),
                              ),
                            ] else ...[
                              IconButton(
                                tooltip: 'Track a visit',
                                onPressed: () => _go(_AppPage.track),
                                icon: const Icon(Icons.radar_rounded),
                                color: _page == _AppPage.track
                                    ? SaathiColors.teal
                                    : SaathiColors.inkMuted,
                              ),
                              IconButton(
                                tooltip: 'Companion Dashboard',
                                onPressed: () => _go(_AppPage.helper),
                                icon: const Icon(
                                  Icons.health_and_safety_outlined,
                                ),
                                color: _page == _AppPage.helper
                                    ? SaathiColors.coralDark
                                    : SaathiColors.inkMuted,
                              ),
                            ],
                          ],
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    switchInCurve: Curves.easeOutCubic,
                    switchOutCurve: Curves.easeInCubic,
                    transitionBuilder: (child, animation) {
                      return FadeTransition(
                        opacity: animation,
                        child: SlideTransition(
                          position: Tween<Offset>(
                            begin: const Offset(0, 0.025),
                            end: Offset.zero,
                          ).animate(animation),
                          child: child,
                        ),
                      );
                    },
                    child: _buildPage(),
                  ),
                  const SizedBox(height: 36),
                  // Polished platform footer
                  Container(
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      border: Border(
                        top: BorderSide(color: SaathiColors.border),
                      ),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 28,
                    ),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 1120),
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            final narrow = constraints.maxWidth < 900;
                            const brand = Wrap(
                              crossAxisAlignment: WrapCrossAlignment.center,
                              spacing: 8,
                              runSpacing: 4,
                              children: [
                                Icon(
                                  Icons.volunteer_activism_rounded,
                                  color: SaathiColors.teal,
                                  size: 20,
                                ),
                                Text(
                                  'SaathiCare',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w800,
                                    color: SaathiColors.ink,
                                    fontSize: 15,
                                  ),
                                ),
                                Text(
                                  '• Trusted Hospital Companion Care',
                                  style: TextStyle(
                                    color: SaathiColors.inkMuted,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            );
                            final links = Wrap(
                              spacing: 16,
                              runSpacing: 8,
                              alignment: narrow
                                  ? WrapAlignment.center
                                  : WrapAlignment.end,
                              children: [
                                _FooterLink(
                                  label: 'Book a helper',
                                  onTap: () => _go(_AppPage.book),
                                ),
                                _FooterLink(
                                  label: 'Track a visit',
                                  onTap: () => _go(_AppPage.track),
                                ),
                                _FooterLink(
                                  label: 'Companion Dashboard',
                                  onTap: () => _go(_AppPage.helper),
                                ),
                              ],
                            );
                            if (narrow) {
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  brand,
                                  const SizedBox(height: 12),
                                  links,
                                  const SizedBox(height: 12),
                                  Text(
                                    '© 2026 SaathiCare. All rights reserved.',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: SaathiColors.inkMuted
                                          .withValues(alpha: 0.75),
                                    ),
                                  ),
                                ],
                              );
                            }
                            return SizedBox(
                              width: double.infinity,
                              child: Wrap(
                                alignment: WrapAlignment.spaceBetween,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                spacing: 20,
                                runSpacing: 12,
                                children: [
                                  brand,
                                  Wrap(
                                    crossAxisAlignment:
                                        WrapCrossAlignment.center,
                                    spacing: 18,
                                    runSpacing: 8,
                                    children: [
                                      links,
                                      Text(
                                        '© 2026 SaathiCare',
                                        style: TextStyle(
                                          fontSize: 12.5,
                                          color: SaathiColors.inkMuted
                                              .withValues(alpha: 0.75),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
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

class _NavLink extends StatelessWidget {
  const _NavLink({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onTap,
      style: TextButton.styleFrom(
        backgroundColor: selected ? SaathiColors.tealLight : Colors.transparent,
        foregroundColor: selected ? SaathiColors.tealDark : SaathiColors.inkMuted,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        textStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w700,
        ),
      ),
      child: Text(label),
    );
  }
}

class _FooterLink extends StatelessWidget {
  const _FooterLink({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 2),
        child: Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: SaathiColors.inkMuted,
          ),
        ),
      ),
    );
  }
}
