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
      title: 'SaathiCare — Hospital Companion',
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
          const PrototypeBanner(),
          Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(bottom: BorderSide(color: SaathiColors.border)),
            ),
            child: SafeArea(
              bottom: false,
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1080),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final isCompact = constraints.maxWidth < 540;
                        return Row(
                          children: [
                            SaathiBrandLogo(onTap: () => _go(_AppPage.home)),
                            const Spacer(),
                            if (!isCompact) ...[
                              _NavLink(
                                label: 'Book',
                                selected:
                                    _page == _AppPage.book ||
                                    _page == _AppPage.success,
                                onTap: () => _go(_AppPage.book),
                              ),
                              const SizedBox(width: 6),
                              _NavLink(
                                label: 'Track',
                                selected: _page == _AppPage.track,
                                onTap: () => _go(_AppPage.track),
                              ),
                              const SizedBox(width: 6),
                              _NavLink(
                                label: 'Helper',
                                selected: _page == _AppPage.helper,
                                onTap: () => _go(_AppPage.helper),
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
                                tooltip: 'Helper Dashboard',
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
                children: [
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 240),
                    child: _buildPage(),
                  ),
                  const SizedBox(height: 24),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 24, left: 16, right: 16),
                    child: Text(
                      'SaathiCare • Built with Flutter Web, Serverpod & PostgreSQL • Prototype demo (no real medical data)',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12,
                        color: SaathiColors.inkMuted.withValues(alpha: 0.8),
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
