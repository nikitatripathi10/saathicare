// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:saathicare_client/saathicare_client.dart';

import 'client.dart';
import 'screens/admin_console_screen.dart';
import 'screens/booking_form_screen.dart';
import 'screens/booking_success_screen.dart';
import 'screens/care_network_screen.dart';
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

enum _AppPage { home, book, success, track, network, helper, admin }

class SaathiCareApp extends StatelessWidget {
  const SaathiCareApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SaathiCare — Family Companion Platform',
      debugShowCheckedModeBanner: false,
      theme: buildSaathiTheme(),
      home: const _WorkspaceShell(),
    );
  }
}

/// Persistent sidebar + mobile drawer shell inspired by
/// Kite Admin Dashboard (`ColorlibHQ/kite-flutter-admin-dashboard`) and
/// Flutter Responsive Admin Panel (`abuanwar072/Flutter-Responsive-Admin-Panel-or-Dashboard`).
class _WorkspaceShell extends StatefulWidget {
  const _WorkspaceShell();

  @override
  State<_WorkspaceShell> createState() => _WorkspaceShellState();
}

class _WorkspaceShellState extends State<_WorkspaceShell> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  _AppPage _page = _AppPage.home;
  ServiceCategory _bookCategory = ServiceCategory.hospital;
  Booking? _lastCreatedBooking;
  String? _trackInitialCode;
  int _sosCount = 0;

  @override
  void initState() {
    super.initState();
    _readInitialFragment();
  }

  void _readInitialFragment() {
    final frag = Uri.base.fragment.replaceFirst(RegExp(r'^/'), '');
    if (frag.startsWith('book')) {
      _page = _AppPage.book;
    } else if (frag.startsWith('track')) {
      _page = _AppPage.track;
      final qIdx = frag.indexOf('code=');
      if (qIdx >= 0) {
        _trackInitialCode = Uri.decodeComponent(frag.substring(qIdx + 5));
      }
    } else if (frag.startsWith('companion') || frag.startsWith('helper')) {
      _page = _AppPage.helper;
    } else if (frag.startsWith('admin')) {
      _page = _AppPage.admin;
    } else if (frag.startsWith('network')) {
      _page = _AppPage.network;
    }
  }

  void _go(
    _AppPage page, {
    ServiceCategory? category,
    String? trackCode,
  }) {
    if (_scaffoldKey.currentState?.isDrawerOpen == true) {
      Navigator.of(context).pop();
    }
    setState(() {
      _page = page;
      if (category != null) _bookCategory = category;
      if (trackCode != null) {
        _trackInitialCode = trackCode;
      } else if (page == _AppPage.track && _lastCreatedBooking != null) {
        _trackInitialCode = _lastCreatedBooking!.code;
      }
    });
  }

  String _breadcrumbFor(_AppPage page) {
    switch (page) {
      case _AppPage.home:
        return 'Family Portal  /  Overview';
      case _AppPage.book:
        return 'Family Portal  /  Book Companion';
      case _AppPage.success:
        return 'Family Portal  /  Booking Confirmed';
      case _AppPage.track:
        return 'Family Portal  /  Live Tracker';
      case _AppPage.network:
        return 'Family Portal  /  Care Network';
      case _AppPage.helper:
        return 'Companion & Ops  /  Companion Desk';
      case _AppPage.admin:
        return 'Companion & Ops  /  Admin Console';
    }
  }

  Future<void> _openQuickJump() async {
    final codeCtrl = TextEditingController();
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.search_rounded, color: SaathiColors.teal),
            SizedBox(width: 8),
            Text('Quick Jump', style: TextStyle(fontSize: 18)),
          ],
        ),
        content: SizedBox(
          width: 420,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: codeCtrl,
                autofocus: true,
                textCapitalization: TextCapitalization.characters,
                onSubmitted: (value) {
                  final trimmed = value.trim().toUpperCase();
                  Navigator.pop(ctx);
                  if (trimmed.isNotEmpty) {
                    _go(_AppPage.track, trackCode: trimmed);
                  }
                },
                decoration: const InputDecoration(
                  hintText: 'Paste tracking code (SC-XXXX-XXXX) & press Enter',
                  prefixIcon: Icon(Icons.vpn_key_outlined),
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                'JUMP TO PORTAL',
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.0,
                  color: SaathiColors.inkSubtle,
                ),
              ),
              const SizedBox(height: 6),
              ListTile(
                dense: true,
                leading: const Icon(Icons.add_circle_outline_rounded, size: 19),
                title: const Text('Book a Companion'),
                onTap: () {
                  Navigator.pop(ctx);
                  _go(_AppPage.book);
                },
              ),
              ListTile(
                dense: true,
                leading: const Icon(Icons.verified_user_outlined, size: 19),
                title: const Text('Verified Care Network'),
                onTap: () {
                  Navigator.pop(ctx);
                  _go(_AppPage.network);
                },
              ),
              ListTile(
                dense: true,
                leading: const Icon(Icons.support_agent_rounded, size: 19),
                title: const Text('Companion Desk'),
                onTap: () {
                  Navigator.pop(ctx);
                  _go(_AppPage.helper);
                },
              ),
              ListTile(
                dense: true,
                leading: const Icon(
                  Icons.admin_panel_settings_outlined,
                  size: 19,
                ),
                title: const Text('Admin Operations Console'),
                onTap: () {
                  Navigator.pop(ctx);
                  _go(_AppPage.admin);
                },
              ),
            ],
          ),
        ),
      ),
    );
    codeCtrl.dispose();
  }

  Widget _buildSidebar({required bool insideDrawer}) {
    return Container(
      width: 248,
      decoration: BoxDecoration(
        color: SaathiColors.sidebar,
        border: insideDrawer
            ? null
            : const Border(right: BorderSide(color: SaathiColors.border)),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 18, 18, 14),
              child: SaathiBrandLogo(onTap: () => _go(_AppPage.home)),
            ),
            const Divider(height: 1, color: SaathiColors.border),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 14,
                ),
                children: [
                  const _SidebarSectionLabel('FAMILY PORTAL'),
                  _SidebarItem(
                    icon: Icons.grid_view_rounded,
                    label: 'Overview',
                    selected: _page == _AppPage.home,
                    onTap: () => _go(_AppPage.home),
                  ),
                  _SidebarItem(
                    icon: Icons.add_circle_outline_rounded,
                    label: 'Book Companion',
                    selected:
                        _page == _AppPage.book || _page == _AppPage.success,
                    onTap: () => _go(_AppPage.book),
                  ),
                  _SidebarItem(
                    icon: Icons.radar_rounded,
                    label: 'Live Tracker',
                    selected: _page == _AppPage.track,
                    onTap: () => _go(_AppPage.track),
                  ),
                  _SidebarItem(
                    icon: Icons.verified_user_outlined,
                    label: 'Care Network',
                    selected: _page == _AppPage.network,
                    onTap: () => _go(_AppPage.network),
                  ),
                  const SizedBox(height: 18),
                  const _SidebarSectionLabel('COMPANION & OPS'),
                  _SidebarItem(
                    icon: Icons.support_agent_rounded,
                    label: 'Companion Desk',
                    selected: _page == _AppPage.helper,
                    onTap: () => _go(_AppPage.helper),
                  ),
                  _SidebarItem(
                    icon: Icons.admin_panel_settings_outlined,
                    label: 'Admin Console',
                    selected: _page == _AppPage.admin,
                    badgeCount: _sosCount,
                    onTap: () => _go(_AppPage.admin),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(14),
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: SaathiColors.tealSoft,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: SaathiColors.teal.withValues(alpha: 0.18),
                  ),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.shield_rounded,
                          size: 16,
                          color: SaathiColors.teal,
                        ),
                        SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            'Privacy Protected',
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w800,
                              color: SaathiColors.tealDark,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 4),
                    Text(
                      '6 care categories • Encrypted codes • Live updates',
                      style: TextStyle(
                        fontSize: 11.5,
                        color: SaathiColors.inkMuted,
                        height: 1.35,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActivePage() {
    switch (_page) {
      case _AppPage.home:
        return HomeScreen(
          key: const ValueKey('home'),
          onBookCategory: (cat) => _go(_AppPage.book, category: cat),
          onTrackTap: () => _go(_AppPage.track),
          onHelperTap: () => _go(_AppPage.helper),
          onAdminTap: () => _go(_AppPage.admin),
          onNetworkTap: () => _go(_AppPage.network),
        );
      case _AppPage.book:
        return BookingFormScreen(
          key: ValueKey('book-${_bookCategory.name}'),
          initialCategory: _bookCategory,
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
            key: const ValueKey('home-fb'),
            onBookCategory: (cat) => _go(_AppPage.book, category: cat),
            onTrackTap: () => _go(_AppPage.track),
            onHelperTap: () => _go(_AppPage.helper),
            onAdminTap: () => _go(_AppPage.admin),
            onNetworkTap: () => _go(_AppPage.network),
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
      case _AppPage.network:
        return CareNetworkScreen(
          key: const ValueKey('network'),
          onBookCategory: (cat) => _go(_AppPage.book, category: cat),
        );
      case _AppPage.helper:
        return HelperDashboardScreen(
          key: const ValueKey('helper'),
          onBack: () => _go(_AppPage.home),
        );
      case _AppPage.admin:
        return AdminConsoleScreen(
          key: const ValueKey('admin'),
          onSosCountChanged: (count) {
            if (mounted && _sosCount != count) {
              setState(() => _sosCount = count);
            }
          },
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final showSidebar = constraints.maxWidth >= 980;
        final isCompactTop = constraints.maxWidth < 600;

        return Scaffold(
          key: _scaffoldKey,
          drawer: showSidebar
              ? null
              : Drawer(
                  width: 264,
                  backgroundColor: Colors.white,
                  child: _buildSidebar(insideDrawer: true),
                ),
          body: Row(
            children: [
              if (showSidebar) _buildSidebar(insideDrawer: false),
              Expanded(
                child: Column(
                  children: [
                    // Crisp Kite-style Top Bar
                    Container(
                      height: 64,
                      padding: EdgeInsets.symmetric(
                        horizontal: isCompactTop ? 10 : 18,
                      ),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        border: Border(
                          bottom: BorderSide(color: SaathiColors.border),
                        ),
                      ),
                      child: Row(
                        children: [
                          if (!showSidebar) ...[
                            IconButton(
                              tooltip: 'Open menu',
                              onPressed: () =>
                                  _scaffoldKey.currentState?.openDrawer(),
                              icon: const Icon(Icons.menu_rounded),
                              color: SaathiColors.ink,
                            ),
                            const SizedBox(width: 2),
                            Flexible(
                              child: SaathiBrandLogo(
                                onTap: () => _go(_AppPage.home),
                                showSubtitle: false,
                              ),
                            ),
                          ] else
                            Expanded(
                              child: Text(
                                _breadcrumbFor(_page),
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w700,
                                  color: SaathiColors.inkMuted,
                                ),
                              ),
                            ),
                          if (!showSidebar) const Spacer(),
                          if (!isCompactTop) ...[
                            InkWell(
                              onTap: _openQuickJump,
                              borderRadius: BorderRadius.circular(10),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: SaathiColors.background,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: SaathiColors.border,
                                  ),
                                ),
                                child: const Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.search_rounded,
                                      size: 16,
                                      color: SaathiColors.inkSubtle,
                                    ),
                                    SizedBox(width: 8),
                                    Text(
                                      'Search code or portal...',
                                      style: TextStyle(
                                        fontSize: 12.5,
                                        color: SaathiColors.inkSubtle,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                          ] else
                            IconButton(
                              tooltip: 'Quick jump',
                              onPressed: _openQuickJump,
                              icon: const Icon(Icons.search_rounded),
                              color: SaathiColors.inkMuted,
                            ),
                          FilledButton.icon(
                            onPressed: () => _go(_AppPage.book),
                            icon: const Icon(Icons.add_rounded, size: 17),
                            label: Text(isCompactTop ? 'Book' : 'Book visit'),
                            style: FilledButton.styleFrom(
                              padding: EdgeInsets.symmetric(
                                horizontal: isCompactTop ? 12 : 16,
                                vertical: 10,
                              ),
                              textStyle: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Scrollable Portal Content
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            AnimatedSwitcher(
                              duration: const Duration(milliseconds: 260),
                              switchInCurve: Curves.easeOutCubic,
                              transitionBuilder: (child, anim) => FadeTransition(
                                opacity: anim,
                                child: SlideTransition(
                                  position: Tween<Offset>(
                                    begin: const Offset(0, 0.02),
                                    end: Offset.zero,
                                  ).animate(anim),
                                  child: child,
                                ),
                              ),
                              child: _buildActivePage(),
                            ),
                            const SizedBox(height: 28),
                            Padding(
                              padding: const EdgeInsets.only(
                                bottom: 24,
                                left: 20,
                                right: 20,
                              ),
                              child: Text(
                                '© 2026 SaathiCare • Trusted Family Companion Care Platform',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: SaathiColors.inkSubtle
                                      .withValues(alpha: 0.9),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SidebarSectionLabel extends StatelessWidget {
  const _SidebarSectionLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(10, 6, 10, 8),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 10.5,
          fontWeight: FontWeight.w800,
          letterSpacing: 1.0,
          color: SaathiColors.inkSubtle,
        ),
      ),
    );
  }
}

class _SidebarItem extends StatelessWidget {
  const _SidebarItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
    this.badgeCount = 0,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;
  final int badgeCount;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Material(
        color: selected ? SaathiColors.tealLight : Colors.transparent,
        borderRadius: BorderRadius.circular(11),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(11),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Row(
              children: [
                Icon(
                  icon,
                  size: 19,
                  color: selected ? SaathiColors.tealDark : SaathiColors.inkMuted,
                ),
                const SizedBox(width: 11),
                Expanded(
                  child: Text(
                    label,
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
                      color: selected ? SaathiColors.tealDark : SaathiColors.ink,
                    ),
                  ),
                ),
                if (badgeCount > 0)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 7,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: SaathiColors.danger,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      '$badgeCount',
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
