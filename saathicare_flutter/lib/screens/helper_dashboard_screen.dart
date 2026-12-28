import 'dart:async';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:saathicare_client/saathicare_client.dart';

import '../client.dart';
import '../theme/saathi_theme.dart';
import '../widgets/common_widgets.dart';

/// Privacy-shielded Companion Desk:
/// - Filter open visits by any of the 6 service categories
/// - Priority requests sorted to the top
/// - Atomic accept (blocks double-accepting)
/// - Category-aware step progression, live ETA chips, and Care Log updates
/// - Never displays or fetches booking codes, first names, or private notes
class HelperDashboardScreen extends StatefulWidget {
  const HelperDashboardScreen({super.key, required this.onBack});

  final VoidCallback onBack;

  @override
  State<HelperDashboardScreen> createState() => _HelperDashboardScreenState();
}

class _HelperDashboardScreenState extends State<HelperDashboardScreen> {
  final _helperNameCtrl = TextEditingController(text: 'Priya Sharma');
  final _noteCtrl = TextEditingController();

  List<OpenBooking> _openBookings = [];
  ServiceCategory? _filterCategory;
  HelperJob? _activeJob;
  List<VisitUpdate> _jobUpdates = [];

  bool _isLoading = true;
  bool _isBusy = false;
  bool _isPostingNote = false;
  int? _acceptingId;
  bool _isLiveStream = false;
  bool _isConnecting = true;
  String? _errorMessage;

  StreamSubscription<List<OpenBooking>>? _streamSub;
  Timer? _pollTimer;

  @override
  void initState() {
    super.initState();
    _loadAndSubscribe();
  }

  @override
  void dispose() {
    _streamSub?.cancel();
    _pollTimer?.cancel();
    _helperNameCtrl.dispose();
    _noteCtrl.dispose();
    super.dispose();
  }

  Future<void> _loadAndSubscribe() async {
    _streamSub?.cancel();
    _pollTimer?.cancel();
    setState(() {
      _isLoading = true;
      _isConnecting = true;
      _errorMessage = null;
    });

    try {
      final list = await client.booking.listOpen();
      if (!mounted) return;
      setState(() {
        _openBookings = list;
        _isLoading = false;
      });
      _subscribeOpenStream();
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _isConnecting = false;
        _errorMessage = friendlyErrorMessage(e);
      });
    }
  }

  void _subscribeOpenStream() {
    try {
      _streamSub = client.booking.watchOpenBookings().listen(
        (list) {
          if (!mounted) return;
          setState(() {
            _openBookings = list;
            _isLiveStream = true;
            _isConnecting = false;
            _errorMessage = null;
          });
          if (_activeJob != null) {
            _refreshActiveJob();
          }
        },
        onError: (_) => _startPollingFallback(),
        onDone: () => _startPollingFallback(),
      );
    } catch (_) {
      _startPollingFallback();
    }
  }

  void _startPollingFallback() {
    _streamSub?.cancel();
    _streamSub = null;
    if (!mounted) return;
    setState(() {
      _isLiveStream = false;
      _isConnecting = false;
    });
    _pollTimer?.cancel();
    _pollTimer = Timer.periodic(const Duration(seconds: 5), (_) async {
      await _refreshOpen(silent: true);
      if (_activeJob != null) await _refreshActiveJob();
    });
  }

  Future<void> _refreshOpen({bool silent = false}) async {
    try {
      final list = await client.booking.listOpen();
      if (!mounted) return;
      setState(() {
        _openBookings = list;
        if (!silent) _errorMessage = null;
      });
    } catch (e) {
      if (!mounted || silent) return;
      setState(() => _errorMessage = friendlyErrorMessage(e));
    }
  }

  Future<void> _refreshActiveJob() async {
    final job = _activeJob;
    if (job == null) return;
    try {
      final freshJob = await client.booking.getHelperJob(job.id);
      final updates = await client.booking.listHelperUpdates(job.id);
      if (!mounted) return;
      setState(() {
        _activeJob = freshJob;
        _jobUpdates = updates;
      });
    } catch (_) {}
  }

  Future<void> _acceptBooking(OpenBooking item) async {
    final helperName = _helperNameCtrl.text.trim();
    if (helperName.length < 2) {
      setState(() => _errorMessage = 'Please enter your name before accepting.');
      return;
    }

    setState(() {
      _acceptingId = item.id;
      _isBusy = true;
      _errorMessage = null;
    });
    try {
      final job = await client.booking.accept(item.id, helperName);
      final updates = await client.booking.listHelperUpdates(job.id);
      if (!mounted) return;
      setState(() {
        _activeJob = job;
        _jobUpdates = updates;
        _openBookings = _openBookings.where((b) => b.id != item.id).toList();
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Visit accepted! Keep the family updated live.'),
          backgroundColor: SaathiColors.tealDark,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => _errorMessage = friendlyErrorMessage(e));
      await _refreshOpen(silent: true);
    } finally {
      if (mounted) {
        setState(() {
          _acceptingId = null;
          _isBusy = false;
        });
      }
    }
  }

  Future<void> _advanceActiveJob(BookingStatus nextStatus) async {
    final job = _activeJob;
    if (job == null) return;

    setState(() {
      _isBusy = true;
      _errorMessage = null;
    });
    try {
      final updated = await client.booking.advance(job.id, nextStatus);
      final updates = await client.booking.listHelperUpdates(job.id);
      if (!mounted) return;
      setState(() {
        _activeJob = updated;
        _jobUpdates = updates;
      });
      if (updated.status == BookingStatus.done) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Visit marked complete — thank you!'),
            backgroundColor: SaathiColors.success,
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;
      setState(() => _errorMessage = friendlyErrorMessage(e));
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  Future<void> _setEta(int minutes) async {
    final job = _activeJob;
    if (job == null) return;
    setState(() => _isBusy = true);
    try {
      final updated = await client.booking.setEta(job.id, minutes);
      final updates = await client.booking.listHelperUpdates(job.id);
      if (!mounted) return;
      setState(() {
        _activeJob = updated;
        _jobUpdates = updates;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _errorMessage = friendlyErrorMessage(e));
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  Future<void> _postNote() async {
    final job = _activeJob;
    final text = _noteCtrl.text.trim();
    if (job == null || text.isEmpty) return;

    setState(() => _isPostingNote = true);
    try {
      await client.booking.addCompanionUpdate(
        job.id,
        _helperNameCtrl.text.trim().isEmpty
            ? (job.helperName ?? 'Companion')
            : _helperNameCtrl.text.trim(),
        text,
      );
      _noteCtrl.clear();
      await _refreshActiveJob();
    } catch (e) {
      if (!mounted) return;
      setState(() => _errorMessage = friendlyErrorMessage(e));
    } finally {
      if (mounted) setState(() => _isPostingNote = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filterCategory == null
        ? _openBookings
        : _openBookings.where((b) => b.category == _filterCategory).toList();

    return ResponsiveContainer(
      maxWidth: 1080,
      child: GentleReveal(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                TextButton.icon(
                  onPressed: widget.onBack,
                  icon: const Icon(Icons.arrow_back_rounded, size: 18),
                  label: const Text('Overview'),
                ),
                const Spacer(),
                ConnectionBadge(
                  isLiveStream: _isLiveStream,
                  isConnecting: _isConnecting,
                ),
                IconButton(
                  tooltip: 'Refresh open requests',
                  onPressed: () {
                    _refreshOpen();
                    _refreshActiveJob();
                  },
                  icon: const Icon(Icons.refresh_rounded),
                  color: SaathiColors.tealDark,
                ),
              ],
            ),
            const SizedBox(height: 6),
            const Text(
              'Companion Desk',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w800,
                color: SaathiColors.ink,
                letterSpacing: -0.5,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Browse privacy-shielded open requests, share live ETA, and post Care Log updates.',
              style: TextStyle(fontSize: 14.5, color: SaathiColors.inkMuted),
            ),
            const SizedBox(height: 16),

            // Privacy shield notice
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: SaathiColors.tealLight,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: SaathiColors.teal.withValues(alpha: 0.25),
                ),
              ),
              child: const Row(
                children: [
                  Icon(
                    Icons.verified_user_outlined,
                    color: SaathiColors.tealDark,
                    size: 19,
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Privacy shield active: only category, priority, location, time, and assistance needed are exposed here. Booking codes, names, and private notes remain hidden at the API layer.',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: SaathiColors.tealDark,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: TextField(
                  controller: _helperNameCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Companion name',
                    hintText: 'Name shown to the family after accepting',
                    prefixIcon: Icon(Icons.badge_outlined),
                  ),
                ),
              ),
            ),

            if (_errorMessage != null) ...[
              const SizedBox(height: 14),
              ErrorBanner(
                message: _errorMessage!,
                onRetry: _loadAndSubscribe,
                onDismiss: () => setState(() => _errorMessage = null),
              ),
            ],

            if (_activeJob != null) ...[
              const SizedBox(height: 20),
              GentleReveal(child: _buildActiveJobCard(_activeJob!)),
            ],

            const SizedBox(height: 24),

            // Open Requests header + category filter chips
            Row(
              children: [
                const Text(
                  'Open requests',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                    color: SaathiColors.ink,
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: SaathiColors.coralLight,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    '${filtered.length}',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: SaathiColors.coralDark,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  ChoiceChip(
                    label: const Text('All'),
                    selected: _filterCategory == null,
                    onSelected: (_) => setState(() => _filterCategory = null),
                  ),
                  const SizedBox(width: 8),
                  ...kServiceCategories.map((c) {
                    final sel = _filterCategory == c.category;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        avatar: Icon(c.icon, size: 15, color: c.color),
                        label: Text(c.shortLabel),
                        selected: sel,
                        selectedColor: c.tint,
                        onSelected: (_) =>
                            setState(() => _filterCategory = c.category),
                      ),
                    );
                  }),
                ],
              ),
            ),
            const SizedBox(height: 14),

            if (_isLoading)
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(36),
                  child: Center(
                    child: CircularProgressIndicator(color: SaathiColors.teal),
                  ),
                ),
              )
            else if (filtered.isEmpty)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(36),
                  child: Column(
                    children: [
                      Container(
                        width: 56,
                        height: 56,
                        decoration: const BoxDecoration(
                          color: SaathiColors.tealSoft,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.inbox_outlined,
                          color: SaathiColors.teal,
                          size: 26,
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'No open requests in this category',
                        style: TextStyle(
                          fontSize: 16.5,
                          fontWeight: FontWeight.w800,
                          color: SaathiColors.ink,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'New requests stream here automatically as soon as families book.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: SaathiColors.inkMuted,
                          fontSize: 13.5,
                        ),
                      ),
                    ],
                  ),
                ),
              )
            else
              Column(
                children: filtered.map((item) {
                  final acceptingThis = _acceptingId == item.id;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: HoverLiftCard(
                      padding: const EdgeInsets.all(18),
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          final narrow = constraints.maxWidth < 520;
                          final info = Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Wrap(
                                spacing: 8,
                                runSpacing: 6,
                                children: [
                                  CategoryPill(
                                    category: item.category,
                                    compact: true,
                                  ),
                                  if (item.urgency == BookingUrgency.priority)
                                    const PriorityBadge(),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Text(
                                item.hospital,
                                style: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w800,
                                  color: SaathiColors.ink,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Wrap(
                                spacing: 14,
                                runSpacing: 4,
                                children: [
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Icon(
                                        Icons.schedule_rounded,
                                        size: 15,
                                        color: SaathiColors.teal,
                                      ),
                                      const SizedBox(width: 5),
                                      Text(
                                        formatVisitDateTime(item.visitAt),
                                        style: const TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w600,
                                          color: SaathiColors.inkMuted,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Icon(
                                        Icons.support_agent_rounded,
                                        size: 15,
                                        color: SaathiColors.coralDark,
                                      ),
                                      const SizedBox(width: 5),
                                      Text(
                                        item.helpNeeded,
                                        style: const TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w600,
                                          color: SaathiColors.ink,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          );
                          final btn = FilledButton.icon(
                            onPressed:
                                _isBusy ? null : () => _acceptBooking(item),
                            icon: acceptingThis
                                ? const SizedBox(
                                    width: 15,
                                    height: 15,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: Colors.white,
                                    ),
                                  )
                                : const Icon(Icons.handshake_rounded, size: 17),
                            label: Text(
                              acceptingThis ? 'Accepting...' : 'Accept visit',
                            ),
                          );
                          return narrow
                              ? Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    info,
                                    const SizedBox(height: 12),
                                    btn,
                                  ],
                                )
                              : Row(
                                  children: [
                                    Expanded(child: info),
                                    const SizedBox(width: 16),
                                    btn,
                                  ],
                                );
                        },
                      ),
                    ),
                  );
                }).toList(),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildActiveJobCard(HelperJob job) {
    final nextStep = nextStatusFor(job.status);
    final isDone = job.status == BookingStatus.done;
    final isCancelled = job.status == BookingStatus.cancelled;

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: job.sosTriggered ? SaathiColors.danger : SaathiColors.teal,
          width: 1.7,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 780;

            final left = Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (job.sosTriggered) ...[
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: SaathiColors.dangerLight,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.emergency_rounded,
                          color: SaathiColors.danger,
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'SOS Alert from family: ${job.sosNote ?? "Urgent assistance requested"}',
                            style: const TextStyle(
                              fontWeight: FontWeight.w800,
                              color: SaathiColors.danger,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    const Text(
                      'ACTIVE ASSIGNMENT',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.0,
                        color: SaathiColors.tealDark,
                      ),
                    ),
                    CategoryPill(category: job.category, compact: true),
                    StatusPill(status: job.status, category: job.category),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  job.hospital,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: SaathiColors.ink,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '${formatVisitDateTime(job.visitAt)} • ${job.helpNeeded}',
                  style: const TextStyle(
                    fontSize: 13.5,
                    color: SaathiColors.inkMuted,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 14),
                VisitProgressBar(status: job.status),
                if (!isDone && !isCancelled) ...[
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      const Text(
                        'Share ETA:',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                          color: SaathiColors.inkMuted,
                        ),
                      ),
                      for (final min in [10, 15, 30, 45])
                        ActionChip(
                          label: Text(
                            '$min min',
                            style: const TextStyle(fontSize: 12),
                          ),
                          backgroundColor: job.estimatedMinutes == min
                              ? SaathiColors.tealLight
                              : SaathiColors.surfaceAlt,
                          onPressed: _isBusy ? null : () => _setEta(min),
                        ),
                    ],
                  ),
                ],
                const Divider(height: 24, color: SaathiColors.border),
                VisitTimeline(
                  currentStatus: job.status,
                  category: job.category,
                  createdAt: job.createdAt,
                  acceptedAt: job.acceptedAt,
                  reachedAt: job.reachedAt,
                  inQueueAt: job.inQueueAt,
                  withDoctorAt: job.withDoctorAt,
                  doneAt: job.doneAt,
                  helperName: job.helperName,
                  compact: true,
                ),
                const SizedBox(height: 16),
                if (!isDone && !isCancelled && nextStep != null)
                  FilledButton.icon(
                    onPressed: _isBusy ? null : () => _advanceActiveJob(nextStep),
                    icon: _isBusy
                        ? const SizedBox(
                            width: 17,
                            height: 17,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : Icon(statusIcon(nextStep, category: job.category)),
                    label: Text(
                      _isBusy
                          ? 'Updating...'
                          : 'Mark as ${statusLabel(nextStep, category: job.category)}',
                    ),
                    style: FilledButton.styleFrom(
                      backgroundColor: SaathiColors.coralDark,
                    ),
                  )
                else
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: isCancelled
                              ? SaathiColors.dangerLight
                              : SaathiColors.successLight,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          isCancelled
                              ? 'This visit was cancelled.'
                              : 'Visit completed successfully!',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: isCancelled
                                ? SaathiColors.danger
                                : SaathiColors.success,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      OutlinedButton(
                        onPressed: () {
                          setState(() {
                            _activeJob = null;
                            _jobUpdates = [];
                          });
                          _refreshOpen(silent: true);
                        },
                        child: const Text('Clear & pick next visit'),
                      ),
                    ],
                  ),
              ],
            );

            final right = Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: SaathiColors.surfaceAlt,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: SaathiColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Row(
                    children: [
                      Icon(
                        Icons.chat_bubble_outline_rounded,
                        size: 16,
                        color: SaathiColors.teal,
                      ),
                      SizedBox(width: 7),
                      Text(
                        'Live Care Log',
                        style: TextStyle(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w800,
                          color: SaathiColors.ink,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxHeight: 260),
                    child: SingleChildScrollView(
                      child: CareLogFeed(updates: _jobUpdates),
                    ),
                  ),
                  if (!isCancelled) ...[
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _noteCtrl,
                            onSubmitted: (_) => _postNote(),
                            decoration: const InputDecoration(
                              hintText: 'Post a live update...',
                              isDense: true,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        IconButton.filled(
                          onPressed: _isPostingNote ? null : _postNote,
                          icon: const Icon(Icons.send_rounded, size: 17),
                          style: IconButton.styleFrom(
                            backgroundColor: SaathiColors.teal,
                            foregroundColor: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            );

            return isWide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 6, child: left),
                      const SizedBox(width: 20),
                      Expanded(flex: 4, child: right),
                    ],
                  )
                : Column(children: [left, const SizedBox(height: 16), right]);
          },
        ),
      ),
    );
  }
}
