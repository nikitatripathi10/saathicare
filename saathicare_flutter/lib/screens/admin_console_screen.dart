import 'dart:async';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:saathicare_client/saathicare_client.dart';

import '../client.dart';
import '../theme/saathi_theme.dart';
import '../widgets/common_widgets.dart';

/// Kite-inspired Operations Admin Console:
/// - Real-time KPI Bento Grid streaming via Serverpod `MessageCentral`
/// - Active SOS Emergency Alert panel with one-click Resolve
/// - Animated Category Breakdown Bar Chart
/// - Masked All-Visits Monitor Table with status filter & Cancel action
/// - Companion Verification Queue (Approve / Revoke)
class AdminConsoleScreen extends StatefulWidget {
  const AdminConsoleScreen({super.key, this.onSosCountChanged});

  final ValueChanged<int>? onSosCountChanged;

  @override
  State<AdminConsoleScreen> createState() => _AdminConsoleScreenState();
}

class _AdminConsoleScreenState extends State<AdminConsoleScreen> {
  AdminOverview? _overview;
  List<Companion> _companions = [];
  BookingStatus? _statusFilter;
  bool _isLoading = true;
  bool _isLive = false;
  bool _isBusy = false;
  String? _errorMessage;

  StreamSubscription<AdminOverview>? _sub;
  Timer? _pollTimer;

  @override
  void initState() {
    super.initState();
    _loadAndSubscribe();
  }

  @override
  void dispose() {
    _sub?.cancel();
    _pollTimer?.cancel();
    super.dispose();
  }

  Future<void> _loadAndSubscribe() async {
    _sub?.cancel();
    _pollTimer?.cancel();
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });
    try {
      final overview = await client.admin.getOverview();
      final companions = await client.companion.listAll();
      if (!mounted) return;
      setState(() {
        _overview = overview;
        _companions = companions;
        _isLoading = false;
      });
      widget.onSosCountChanged?.call(overview.sosAlertCount);
      _subscribe();
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _errorMessage = friendlyErrorMessage(e);
      });
    }
  }

  void _subscribe() {
    try {
      _sub = client.admin.watchOverview().listen(
        (overview) async {
          if (!mounted) return;
          setState(() {
            _overview = overview;
            _isLive = true;
          });
          widget.onSosCountChanged?.call(overview.sosAlertCount);
          final comps = await client.companion.listAll();
          if (mounted) setState(() => _companions = comps);
        },
        onError: (_) => _startPolling(),
        onDone: () => _startPolling(),
      );
    } catch (_) {
      _startPolling();
    }
  }

  void _startPolling() {
    _sub?.cancel();
    _sub = null;
    if (!mounted) return;
    setState(() => _isLive = false);
    _pollTimer?.cancel();
    _pollTimer = Timer.periodic(const Duration(seconds: 5), (_) {
      _refresh(silent: true);
    });
  }

  Future<void> _refresh({bool silent = false}) async {
    try {
      final overview = await client.admin.getOverview();
      final companions = await client.companion.listAll();
      if (!mounted) return;
      setState(() {
        _overview = overview;
        _companions = companions;
        if (!silent) _errorMessage = null;
      });
      widget.onSosCountChanged?.call(overview.sosAlertCount);
    } catch (e) {
      if (!mounted || silent) return;
      setState(() => _errorMessage = friendlyErrorMessage(e));
    }
  }

  Future<void> _resolveSos(int bookingId) async {
    setState(() => _isBusy = true);
    try {
      await client.booking.resolveSos(bookingId);
      await _refresh(silent: true);
    } catch (e) {
      if (!mounted) return;
      setState(() => _errorMessage = friendlyErrorMessage(e));
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  Future<void> _cancelBooking(int bookingId) async {
    setState(() => _isBusy = true);
    try {
      await client.admin.cancelBooking(bookingId, 'Cancelled by Operations');
      await _refresh(silent: true);
    } catch (e) {
      if (!mounted) return;
      setState(() => _errorMessage = friendlyErrorMessage(e));
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  Future<void> _toggleVerified(Companion companion) async {
    setState(() => _isBusy = true);
    try {
      await client.companion.setVerified(companion.id!, !companion.verified);
      await _refresh(silent: true);
    } catch (e) {
      if (!mounted) return;
      setState(() => _errorMessage = friendlyErrorMessage(e));
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final overview = _overview;
    final filteredVisits = overview == null
        ? <AdminBookingSummary>[]
        : _statusFilter == null
            ? overview.recentVisits
            : overview.recentVisits
                .where((v) => v.status == _statusFilter)
                .toList();
    final sosVisits = overview == null
        ? <AdminBookingSummary>[]
        : overview.recentVisits.where((v) => v.sosTriggered).toList();

    return ResponsiveContainer(
      maxWidth: 1140,
      child: GentleReveal(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Operations Admin Console',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                          color: SaathiColors.ink,
                          letterSpacing: -0.5,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Real-time dispatch KPIs, SOS alerts, masked visit monitoring, and companion approvals.',
                        style: TextStyle(
                          fontSize: 14.5,
                          color: SaathiColors.inkMuted,
                        ),
                      ),
                    ],
                  ),
                ),
                ConnectionBadge(
                  isLiveStream: _isLive,
                  isConnecting: _isLoading,
                ),
                IconButton(
                  tooltip: 'Refresh ops snapshot',
                  onPressed: () => _refresh(),
                  icon: const Icon(Icons.refresh_rounded),
                  color: SaathiColors.tealDark,
                ),
              ],
            ),
            const SizedBox(height: 18),

            if (_errorMessage != null) ...[
              ErrorBanner(
                message: _errorMessage!,
                onRetry: _loadAndSubscribe,
                onDismiss: () => setState(() => _errorMessage = null),
              ),
              const SizedBox(height: 16),
            ],

            if (_isLoading || overview == null)
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(50),
                  child: Center(
                    child: CircularProgressIndicator(color: SaathiColors.teal),
                  ),
                ),
              )
            else ...[
              // Urgent SOS Banner if any alert is active
              if (sosVisits.isNotEmpty) ...[
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: SaathiColors.dangerLight,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: SaathiColors.danger.withValues(alpha: 0.4),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.emergency_rounded,
                            color: SaathiColors.danger,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '${sosVisits.length} Active SOS Alert${sosVisits.length == 1 ? '' : 's'}',
                            style: const TextStyle(
                              fontSize: 15.5,
                              fontWeight: FontWeight.w800,
                              color: SaathiColors.danger,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      ...sosVisits.map(
                        (v) => Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  '${v.maskedCode} • ${v.hospital} — ${v.sosNote ?? "Needs immediate attention"}',
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                    color: SaathiColors.ink,
                                  ),
                                ),
                              ),
                              FilledButton(
                                onPressed:
                                    _isBusy ? null : () => _resolveSos(v.id),
                                style: FilledButton.styleFrom(
                                  backgroundColor: SaathiColors.danger,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 8,
                                  ),
                                ),
                                child: const Text('Resolve'),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
              ],

              // KPI Bento Grid
              LayoutBuilder(
                builder: (context, constraints) {
                  final wide = constraints.maxWidth >= 820;
                  final kpis = [
                    KpiBentoCard(
                      label: 'Total Visits',
                      value: '${overview.totalBookings}',
                      subtext: '${overview.openCount} open • ${overview.activeCount} active',
                      icon: Icons.analytics_outlined,
                      color: SaathiColors.teal,
                      tint: SaathiColors.tealLight,
                    ),
                    KpiBentoCard(
                      label: 'Completed',
                      value: '${overview.completedCount}',
                      subtext: '${overview.cancelledCount} cancelled',
                      icon: Icons.task_alt_rounded,
                      color: SaathiColors.success,
                      tint: SaathiColors.successLight,
                    ),
                    KpiBentoCard(
                      label: 'Avg Rating',
                      value: overview.ratedCount == 0
                          ? '—'
                          : overview.averageRating.toStringAsFixed(1),
                      subtext: '${overview.ratedCount} family reviews',
                      icon: Icons.star_rounded,
                      color: const Color(0xFFD97706),
                      tint: const Color(0xFFFEF3C7),
                    ),
                    KpiBentoCard(
                      label: 'Companions',
                      value: '${overview.verifiedCompanions}',
                      subtext: '${overview.pendingCompanions} pending approval',
                      icon: Icons.verified_user_outlined,
                      color: const Color(0xFF3730A3),
                      tint: const Color(0xFFEEF2FF),
                    ),
                  ];

                  if (wide) {
                    return Row(
                      children: [
                        for (var i = 0; i < kpis.length; i++) ...[
                          Expanded(child: kpis[i]),
                          if (i < kpis.length - 1) const SizedBox(width: 14),
                        ],
                      ],
                    );
                  }
                  return Column(
                    children: [
                      Row(
                        children: [
                          Expanded(child: kpis[0]),
                          const SizedBox(width: 12),
                          Expanded(child: kpis[1]),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(child: kpis[2]),
                          const SizedBox(width: 12),
                          Expanded(child: kpis[3]),
                        ],
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 18),

              // Analytics + Approvals Row
              LayoutBuilder(
                builder: (context, constraints) {
                  final wide = constraints.maxWidth >= 860;
                  final chartCard = Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Visits by Category',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              color: SaathiColors.ink,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Live breakdown across all 6 companion services.',
                            style: TextStyle(
                              fontSize: 12.5,
                              color: SaathiColors.inkMuted,
                            ),
                          ),
                          const SizedBox(height: 16),
                          CategoryBarChart(stats: overview.categoryBreakdown),
                        ],
                      ),
                    ),
                  );

                  final approvalsCard = Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Companion Verification Queue',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              color: SaathiColors.ink,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Approve applicants or revoke access instantly.',
                            style: TextStyle(
                              fontSize: 12.5,
                              color: SaathiColors.inkMuted,
                            ),
                          ),
                          const SizedBox(height: 14),
                          if (_companions.isEmpty)
                            const Text(
                              'No companions registered yet.',
                              style: TextStyle(color: SaathiColors.inkMuted),
                            )
                          else
                            ..._companions.map(
                              (c) => Container(
                                margin: const EdgeInsets.only(bottom: 10),
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: SaathiColors.surfaceAlt,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: c.verified
                                        ? SaathiColors.border
                                        : SaathiColors.coral
                                            .withValues(alpha: 0.45),
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Flexible(
                                                child: Text(
                                                  c.name,
                                                  style: const TextStyle(
                                                    fontSize: 13.5,
                                                    fontWeight: FontWeight.w800,
                                                    color: SaathiColors.ink,
                                                  ),
                                                ),
                                              ),
                                              const SizedBox(width: 6),
                                              if (c.verified)
                                                const Icon(
                                                  Icons.verified_rounded,
                                                  size: 14,
                                                  color: SaathiColors.teal,
                                                )
                                              else
                                                Container(
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                    horizontal: 6,
                                                    vertical: 2,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    color: SaathiColors
                                                        .warningLight,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                      999,
                                                    ),
                                                  ),
                                                  child: const Text(
                                                    'Pending',
                                                    style: TextStyle(
                                                      fontSize: 10,
                                                      fontWeight:
                                                          FontWeight.w800,
                                                      color:
                                                          SaathiColors.warning,
                                                    ),
                                                  ),
                                                ),
                                            ],
                                          ),
                                          Text(
                                            '${c.city} • ${categoryMetaFor(c.specialty).shortLabel}',
                                            style: const TextStyle(
                                              fontSize: 12,
                                              color: SaathiColors.inkMuted,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    OutlinedButton(
                                      onPressed: _isBusy
                                          ? null
                                          : () => _toggleVerified(c),
                                      style: OutlinedButton.styleFrom(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 12,
                                          vertical: 8,
                                        ),
                                        foregroundColor: c.verified
                                            ? SaathiColors.inkMuted
                                            : SaathiColors.tealDark,
                                      ),
                                      child: Text(
                                        c.verified ? 'Revoke' : 'Approve',
                                        style: const TextStyle(fontSize: 12.5),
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

                  return wide
                      ? Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(flex: 5, child: chartCard),
                            const SizedBox(width: 16),
                            Expanded(flex: 5, child: approvalsCard),
                          ],
                        )
                      : Column(
                          children: [
                            chartCard,
                            const SizedBox(height: 16),
                            approvalsCard,
                          ],
                        );
                },
              ),
              const SizedBox(height: 18),

              // Masked Live Visits Monitor Card
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 12,
                        runSpacing: 10,
                        alignment: WrapAlignment.spaceBetween,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'All Visits Monitor',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w800,
                                  color: SaathiColors.ink,
                                ),
                              ),
                              Text(
                                'Tracking codes are masked (SC-••••-XXXX) for privacy.',
                                style: TextStyle(
                                  fontSize: 12.5,
                                  color: SaathiColors.inkMuted,
                                ),
                              ),
                            ],
                          ),
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                ChoiceChip(
                                  label: const Text('All'),
                                  selected: _statusFilter == null,
                                  onSelected: (_) =>
                                      setState(() => _statusFilter = null),
                                ),
                                const SizedBox(width: 6),
                                for (final st in [
                                  BookingStatus.requested,
                                  BookingStatus.accepted,
                                  BookingStatus.inQueue,
                                  BookingStatus.done,
                                  BookingStatus.cancelled,
                                ])
                                  Padding(
                                    padding: const EdgeInsets.only(right: 6),
                                    child: ChoiceChip(
                                      label: Text(statusLabel(st)),
                                      selected: _statusFilter == st,
                                      onSelected: (_) =>
                                          setState(() => _statusFilter = st),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      if (filteredVisits.isEmpty)
                        const Padding(
                          padding: EdgeInsets.all(24),
                          child: Center(
                            child: Text(
                              'No visits match this filter yet.',
                              style: TextStyle(color: SaathiColors.inkMuted),
                            ),
                          ),
                        )
                      else
                        Column(
                          children: filteredVisits.map((v) {
                            final canCancel = v.status != BookingStatus.done &&
                                v.status != BookingStatus.cancelled;
                            return Container(
                              margin: const EdgeInsets.only(bottom: 10),
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: v.sosTriggered
                                    ? SaathiColors.dangerLight
                                    : SaathiColors.surfaceAlt,
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: v.sosTriggered
                                      ? SaathiColors.danger
                                          .withValues(alpha: 0.4)
                                      : SaathiColors.border,
                                ),
                              ),
                              child: Wrap(
                                spacing: 12,
                                runSpacing: 8,
                                alignment: WrapAlignment.spaceBetween,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Wrap(
                                        spacing: 8,
                                        runSpacing: 4,
                                        crossAxisAlignment:
                                            WrapCrossAlignment.center,
                                        children: [
                                          Text(
                                            v.maskedCode,
                                            style: const TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w800,
                                              color: SaathiColors.tealDark,
                                              letterSpacing: 0.5,
                                            ),
                                          ),
                                          CategoryPill(
                                            category: v.category,
                                            compact: true,
                                          ),
                                          if (v.urgency ==
                                              BookingUrgency.priority)
                                            const PriorityBadge(),
                                          StatusPill(
                                            status: v.status,
                                            category: v.category,
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        '${v.hospital} • ${v.helpNeeded}',
                                        style: const TextStyle(
                                          fontSize: 13.5,
                                          fontWeight: FontWeight.w700,
                                          color: SaathiColors.ink,
                                        ),
                                      ),
                                      Text(
                                        '${formatVisitDateTime(v.visitAt)}'
                                        '${v.helperName != null ? " • Companion: ${v.helperName}" : " • Unassigned"}'
                                        '${v.rating != null ? " • ★ ${v.rating}/5" : ""}',
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: SaathiColors.inkMuted,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Wrap(
                                    spacing: 8,
                                    children: [
                                      if (v.sosTriggered)
                                        FilledButton(
                                          onPressed: _isBusy
                                              ? null
                                              : () => _resolveSos(v.id),
                                          style: FilledButton.styleFrom(
                                            backgroundColor:
                                                SaathiColors.danger,
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 12,
                                              vertical: 8,
                                            ),
                                          ),
                                          child: const Text(
                                            'Resolve SOS',
                                            style: TextStyle(fontSize: 12),
                                          ),
                                        ),
                                      if (canCancel)
                                        TextButton(
                                          onPressed: _isBusy
                                              ? null
                                              : () => _cancelBooking(v.id),
                                          style: TextButton.styleFrom(
                                            foregroundColor:
                                                SaathiColors.inkMuted,
                                          ),
                                          child: const Text(
                                            'Cancel',
                                            style: TextStyle(fontSize: 12.5),
                                          ),
                                        ),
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
              ),
            ],
          ],
        ),
      ),
    );
  }
}

