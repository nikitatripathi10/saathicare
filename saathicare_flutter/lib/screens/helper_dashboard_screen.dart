import 'dart:async';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:saathicare_client/saathicare_client.dart';

import '../client.dart';
import '../theme/saathi_theme.dart';
import '../widgets/common_widgets.dart';

/// Helper Dashboard.
/// Strict privacy boundary: displays ONLY hospital, visit time, and help needed.
/// Never displays or requests booking codes, patient names, or family notes.
class HelperDashboardScreen extends StatefulWidget {
  const HelperDashboardScreen({
    super.key,
    required this.onBack,
  });

  final VoidCallback onBack;

  @override
  State<HelperDashboardScreen> createState() => _HelperDashboardScreenState();
}

class _HelperDashboardScreenState extends State<HelperDashboardScreen> {
  static const List<String> _sampleHelperNames = ['Priya', 'Rahul', 'Ananya'];

  final _helperNameCtrl = TextEditingController(text: 'Priya');

  List<OpenBooking> _openBookings = [];
  HelperJob? _activeJob;
  bool _isLoading = true;
  bool _isBusy = false;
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
      final stream = client.booking.watchOpenBookings();
      _streamSub = stream.listen(
        (list) {
          if (!mounted) return;
          setState(() {
            _openBookings = list;
            _isLiveStream = true;
            _isConnecting = false;
            _errorMessage = null;
          });
        },
        onError: (_) {
          if (!mounted) return;
          _startPollingFallback();
        },
        onDone: () {
          if (!mounted) return;
          _startPollingFallback();
        },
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

  Future<void> _acceptBooking(OpenBooking item) async {
    final helperName = _helperNameCtrl.text.trim();
    if (helperName.length < 2) {
      setState(() {
        _errorMessage = 'Please enter your helper name before accepting.';
      });
      return;
    }

    setState(() {
      _acceptingId = item.id;
      _isBusy = true;
      _errorMessage = null;
    });

    try {
      final job = await client.booking.accept(item.id, helperName);
      if (!mounted) return;
      setState(() {
        _activeJob = job;
        _openBookings = _openBookings.where((b) => b.id != item.id).toList();
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Visit accepted! Update each step as you go.'),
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
      if (!mounted) return;
      setState(() => _activeJob = updated);
      if (updated.status == BookingStatus.done) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Visit marked as Done — thank you for helping!'),
            backgroundColor: SaathiColors.success,
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;
      setState(() => _errorMessage = friendlyErrorMessage(e));
    } finally {
      if (mounted) {
        setState(() => _isBusy = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return ResponsiveContainer(
      maxWidth: 820,
      child: GentleReveal(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                TextButton.icon(
                  onPressed: widget.onBack,
                  icon: const Icon(Icons.arrow_back_rounded, size: 18),
                  label: const Text('Home'),
                ),
                const Spacer(),
                ConnectionBadge(
                  isLiveStream: _isLiveStream,
                  isConnecting: _isConnecting,
                ),
                IconButton(
                  tooltip: 'Refresh open requests',
                  onPressed: () => _refreshOpen(),
                  icon: const Icon(Icons.refresh_rounded),
                  color: SaathiColors.tealDark,
                ),
              ],
            ),
            const SizedBox(height: 6),
            const Text(
              'Helper Dashboard',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w800,
                color: SaathiColors.ink,
                letterSpacing: -0.5,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Accept an open hospital visit and advance updates step by step.',
              style: TextStyle(fontSize: 15, color: SaathiColors.inkMuted),
            ),
            const SizedBox(height: 16),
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
                    size: 20,
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Privacy shield: only hospital, visit time, and help needed are shown here. Booking codes, names, and notes are never sent to this screen.',
                      style: TextStyle(
                        fontSize: 13,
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
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextField(
                      controller: _helperNameCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Your helper name (dummy)',
                        hintText: 'e.g. Priya',
                        prefixIcon: Icon(Icons.badge_outlined),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: _sampleHelperNames.map((name) {
                        return ActionChip(
                          label: Text(name, style: const TextStyle(fontSize: 12)),
                          backgroundColor: SaathiColors.coralLight,
                          side: BorderSide.none,
                          onPressed: () {
                            setState(() => _helperNameCtrl.text = name);
                          },
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),
            if (_errorMessage != null) ...[
              const SizedBox(height: 16),
              ErrorBanner(
                message: _errorMessage!,
                onRetry: _loadAndSubscribe,
                onDismiss: () => setState(() => _errorMessage = null),
              ),
            ],
            if (_activeJob != null) ...[
              const SizedBox(height: 22),
              _buildActiveJobCard(_activeJob!),
            ],
            const SizedBox(height: 24),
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
                    '${_openBookings.length}',
                    style: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w800,
                      color: SaathiColors.coralDark,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (_isLoading)
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(36),
                  child: Center(
                    child: CircularProgressIndicator(color: SaathiColors.teal),
                  ),
                ),
              )
            else if (_openBookings.isEmpty)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(32),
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
                          size: 28,
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'No open requests right now',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                          color: SaathiColors.ink,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'When a family books a companion, the request appears here automatically.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: SaathiColors.inkMuted),
                      ),
                    ],
                  ),
                ),
              )
            else
              Column(
                children: _openBookings.map((item) {
                  final acceptingThis = _acceptingId == item.id;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            final narrow = constraints.maxWidth < 500;
                            final info = Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.hospital,
                                  style: const TextStyle(
                                    fontSize: 17.5,
                                    fontWeight: FontWeight.w800,
                                    color: SaathiColors.ink,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.schedule_rounded,
                                      size: 16,
                                      color: SaathiColors.teal,
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      formatVisitDateTime(item.visitAt),
                                      style: const TextStyle(
                                        fontSize: 13.5,
                                        fontWeight: FontWeight.w600,
                                        color: SaathiColors.inkMuted,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.support_agent_rounded,
                                      size: 16,
                                      color: SaathiColors.coralDark,
                                    ),
                                    const SizedBox(width: 6),
                                    Expanded(
                                      child: Text(
                                        item.helpNeeded,
                                        style: const TextStyle(
                                          fontSize: 13.5,
                                          fontWeight: FontWeight.w600,
                                          color: SaathiColors.ink,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            );
                            final acceptBtn = FilledButton.icon(
                              onPressed:
                                  _isBusy ? null : () => _acceptBooking(item),
                              icon: acceptingThis
                                  ? const SizedBox(
                                      width: 16,
                                      height: 16,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: Colors.white,
                                      ),
                                    )
                                  : const Icon(Icons.handshake_rounded, size: 18),
                              label: Text(
                                acceptingThis ? 'Accepting...' : 'Accept visit',
                              ),
                            );

                            if (narrow) {
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  info,
                                  const SizedBox(height: 14),
                                  acceptBtn,
                                ],
                              );
                            }
                            return Row(
                              children: [
                                Expanded(child: info),
                                const SizedBox(width: 16),
                                acceptBtn,
                              ],
                            );
                          },
                        ),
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

    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: SaathiColors.teal, width: 1.6),
      ),
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                const Text(
                  'YOUR ACTIVE VISIT',
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.9,
                    color: SaathiColors.tealDark,
                  ),
                ),
                const Spacer(),
                StatusPill(status: job.status),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              job.hospital,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: SaathiColors.ink,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '${formatVisitDateTime(job.visitAt)} • ${job.helpNeeded}',
              style: const TextStyle(
                fontSize: 14,
                color: SaathiColors.inkMuted,
                fontWeight: FontWeight.w600,
              ),
            ),
            const Divider(height: 26, color: SaathiColors.border),
            VisitTimeline(
              currentStatus: job.status,
              createdAt: job.createdAt,
              acceptedAt: job.acceptedAt,
              reachedAt: job.reachedAt,
              inQueueAt: job.inQueueAt,
              withDoctorAt: job.withDoctorAt,
              doneAt: job.doneAt,
              helperName: job.helperName,
              compact: true,
            ),
            const SizedBox(height: 18),
            if (!isDone && nextStep != null)
              FilledButton.icon(
                onPressed: _isBusy ? null : () => _advanceActiveJob(nextStep),
                icon: _isBusy
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : Icon(statusIcon(nextStep)),
                label: Text(
                  _isBusy
                      ? 'Updating...'
                      : 'Mark as ${statusLabel(nextStep)}',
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
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: SaathiColors.successLight,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.check_circle_rounded,
                          color: SaathiColors.success,
                        ),
                        SizedBox(width: 8),
                        Text(
                          'Visit completed successfully!',
                          style: TextStyle(
                            color: SaathiColors.success,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  OutlinedButton(
                    onPressed: () {
                      setState(() => _activeJob = null);
                      _refreshOpen(silent: true);
                    },
                    child: const Text('Clear and help another family'),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

