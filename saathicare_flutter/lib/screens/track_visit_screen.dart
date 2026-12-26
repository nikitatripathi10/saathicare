import 'dart:async';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:saathicare_client/saathicare_client.dart';

import '../client.dart';
import '../theme/saathi_theme.dart';
import '../widgets/common_widgets.dart';

/// Family live tracking screen.
/// Uses Serverpod streaming first, with automatic 5-second refresh fallback.
class TrackVisitScreen extends StatefulWidget {
  const TrackVisitScreen({
    super.key,
    this.initialCode,
    required this.onBack,
    required this.onBookTap,
  });

  final String? initialCode;
  final VoidCallback onBack;
  final VoidCallback onBookTap;

  @override
  State<TrackVisitScreen> createState() => _TrackVisitScreenState();
}

class _TrackVisitScreenState extends State<TrackVisitScreen> {
  final _codeCtrl = TextEditingController();

  Booking? _booking;
  bool _isLoading = false;
  bool _isLiveStream = false;
  bool _isConnecting = false;
  String? _errorMessage;
  String? _activeCode;

  StreamSubscription<Booking>? _streamSub;
  Timer? _pollTimer;

  @override
  void initState() {
    super.initState();
    final initial = widget.initialCode?.trim();
    if (initial != null && initial.isNotEmpty) {
      _codeCtrl.text = initial;
      WidgetsBinding.instance.addPostFrameCallback((_) => _startTracking());
    }
  }

  @override
  void dispose() {
    _stopSync();
    _codeCtrl.dispose();
    super.dispose();
  }

  void _stopSync() {
    _streamSub?.cancel();
    _streamSub = null;
    _pollTimer?.cancel();
    _pollTimer = null;
  }

  Future<void> _startTracking() async {
    FocusScope.of(context).unfocus();
    final code = _codeCtrl.text.trim().toUpperCase();
    if (code.isEmpty) {
      setState(() {
        _errorMessage = 'Enter your tracking code (like SC-7K4M-9P2X).';
        _booking = null;
      });
      return;
    }

    _stopSync();
    setState(() {
      _isLoading = true;
      _isConnecting = true;
      _isLiveStream = false;
      _errorMessage = null;
      _activeCode = code;
    });

    try {
      final fetched = await client.booking.getByCode(code);
      if (!mounted || _activeCode != code) return;
      setState(() {
        _booking = fetched;
        _isLoading = false;
      });
      _subscribeLive(code);
    } catch (e) {
      if (!mounted || _activeCode != code) return;
      setState(() {
        _booking = null;
        _isLoading = false;
        _isConnecting = false;
        _errorMessage = friendlyErrorMessage(e);
      });
    }
  }

  void _subscribeLive(String code) {
    _streamSub?.cancel();
    _pollTimer?.cancel();

    try {
      final stream = client.booking.watchBooking(code);
      _streamSub = stream.listen(
        (update) {
          if (!mounted || _activeCode != code) return;
          setState(() {
            _booking = update;
            _isLiveStream = true;
            _isConnecting = false;
            _errorMessage = null;
          });
        },
        onError: (_) {
          if (!mounted || _activeCode != code) return;
          _startPollingFallback(code);
        },
        onDone: () {
          if (!mounted || _activeCode != code) return;
          _startPollingFallback(code);
        },
      );
    } catch (_) {
      _startPollingFallback(code);
    }
  }

  void _startPollingFallback(String code) {
    _streamSub?.cancel();
    _streamSub = null;
    if (!mounted) return;
    setState(() {
      _isLiveStream = false;
      _isConnecting = false;
    });
    _pollTimer?.cancel();
    _pollTimer = Timer.periodic(const Duration(seconds: 5), (_) async {
      await _refreshOnce(code, silent: true);
    });
  }

  Future<void> _refreshOnce(String code, {bool silent = false}) async {
    if (!silent) {
      setState(() => _errorMessage = null);
    }
    try {
      final fresh = await client.booking.getByCode(code);
      if (!mounted || _activeCode != code) return;
      setState(() {
        _booking = fresh;
        _errorMessage = null;
      });
    } catch (e) {
      if (!mounted || silent || _activeCode != code) return;
      setState(() => _errorMessage = friendlyErrorMessage(e));
    }
  }

  Future<void> _copyCode(String code) async {
    await Clipboard.setData(ClipboardData(text: code));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Booking code copied!'),
        backgroundColor: SaathiColors.tealDark,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ResponsiveContainer(
      maxWidth: 760,
      child: GentleReveal(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: widget.onBack,
                icon: const Icon(Icons.arrow_back_rounded, size: 18),
                label: const Text('Back to Home'),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Track a visit live',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.w800,
                color: SaathiColors.ink,
                letterSpacing: -0.6,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Enter your private booking code to follow live companion updates and timestamps.',
              style: TextStyle(fontSize: 15, color: SaathiColors.inkMuted),
            ),
            const SizedBox(height: 20),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final isNarrow = constraints.maxWidth < 460;
                    final input = TextField(
                      controller: _codeCtrl,
                      textCapitalization: TextCapitalization.characters,
                      textInputAction: TextInputAction.search,
                      onSubmitted: (_) => _startTracking(),
                      decoration: const InputDecoration(
                        hintText: 'e.g. SC-7K4M-9P2X',
                        prefixIcon: Icon(Icons.vpn_key_outlined),
                      ),
                    );
                    final button = FilledButton.icon(
                      onPressed: _isLoading ? null : _startTracking,
                      icon: const Icon(Icons.search_rounded),
                      label: const Text('Track visit'),
                    );
                    if (isNarrow) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          input,
                          const SizedBox(height: 10),
                          button,
                        ],
                      );
                    }
                    return Row(
                      children: [
                        Expanded(child: input),
                        const SizedBox(width: 12),
                        button,
                      ],
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 20),
            if (_errorMessage != null) ...[
              ErrorBanner(
                message: _errorMessage!,
                onRetry: _activeCode == null ? null : _startTracking,
              ),
              const SizedBox(height: 16),
            ],
            if (_isLoading)
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(42),
                  child: Column(
                    children: [
                      CircularProgressIndicator(color: SaathiColors.teal),
                      SizedBox(height: 14),
                      Text(
                        'Finding your visit...',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: SaathiColors.inkMuted,
                        ),
                      ),
                    ],
                  ),
                ),
              )
            else if (_booking != null)
              _buildTrackingDetails(_booking!)
            else if (_errorMessage == null)
              _buildEmptyState(),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(38),
        child: Column(
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: const BoxDecoration(
                color: SaathiColors.tealLight,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.radar_rounded,
                color: SaathiColors.teal,
                size: 30,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Enter your code to begin tracking',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: SaathiColors.ink,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Use the private code shared after booking to view real-time updates.',
              textAlign: TextAlign.center,
              style: TextStyle(color: SaathiColors.inkMuted),
            ),
            const SizedBox(height: 20),
            OutlinedButton.icon(
              onPressed: widget.onBookTap,
              icon: const Icon(Icons.add_rounded),
              label: const Text('Book a companion'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTrackingDetails(Booking booking) {
    final isDone = booking.status == BookingStatus.done;

    return GentleReveal(
      key: ValueKey(booking.code),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (isDone) ...[
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: SaathiColors.successLight,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: SaathiColors.success.withValues(alpha: 0.25),
                ),
              ),
              child: const Row(
                children: [
                  AnimatedCheckBadge(
                    size: 40,
                    color: SaathiColors.success,
                    backgroundColor: Colors.white,
                  ),
                  SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      'Visit complete! Your parent was accompanied safely from start to finish.',
                      style: TextStyle(
                        color: SaathiColors.success,
                        fontWeight: FontWeight.w700,
                        fontSize: 14.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
          ],
          Card(
            child: Padding(
              padding: const EdgeInsets.all(26),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 10,
                    runSpacing: 8,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      StatusPill(status: booking.status),
                      ConnectionBadge(
                        isLiveStream: _isLiveStream,
                        isConnecting: _isConnecting,
                      ),
                      IconButton(
                        tooltip: 'Refresh now',
                        onPressed: () => _refreshOnce(booking.code),
                        icon: const Icon(Icons.refresh_rounded, size: 20),
                        color: SaathiColors.tealDark,
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Text(
                    booking.hospital,
                    style: const TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.w800,
                      color: SaathiColors.ink,
                      letterSpacing: -0.4,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 16,
                    runSpacing: 8,
                    children: [
                      _MetaItem(
                        icon: Icons.person_outline_rounded,
                        text: booking.patientFirstName,
                      ),
                      _MetaItem(
                        icon: Icons.calendar_today_rounded,
                        text: formatVisitDateTime(booking.visitAt),
                      ),
                      _MetaItem(
                        icon: Icons.support_agent_rounded,
                        text: booking.helpNeeded,
                      ),
                    ],
                  ),
                  if (booking.helperName != null) ...[
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: SaathiColors.coralLight,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.handshake_rounded,
                            color: SaathiColors.coralDark,
                            size: 18,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Companion: ${booking.helperName}',
                            style: const TextStyle(
                              fontWeight: FontWeight.w800,
                              color: SaathiColors.ink,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  if (booking.note != null && booking.note!.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    Text(
                      'Note: ${booking.note}',
                      style: const TextStyle(
                        fontSize: 13.5,
                        color: SaathiColors.inkMuted,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                  const SizedBox(height: 12),
                  InkWell(
                    onTap: () => _copyCode(booking.code),
                    borderRadius: BorderRadius.circular(8),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.copy_rounded,
                            size: 15,
                            color: SaathiColors.tealDark,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'Code: ${booking.code}',
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: SaathiColors.tealDark,
                              letterSpacing: 0.6,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  VisitProgressBar(status: booking.status),
                  const Divider(height: 30, color: SaathiColors.border),
                  const Text(
                    'Live visit timeline',
                    style: TextStyle(
                      fontSize: 16.5,
                      fontWeight: FontWeight.w800,
                      color: SaathiColors.ink,
                    ),
                  ),
                  const SizedBox(height: 18),
                  VisitTimeline(
                    currentStatus: booking.status,
                    createdAt: booking.createdAt,
                    acceptedAt: booking.acceptedAt,
                    reachedAt: booking.reachedAt,
                    inQueueAt: booking.inQueueAt,
                    withDoctorAt: booking.withDoctorAt,
                    doneAt: booking.doneAt,
                    helperName: booking.helperName,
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

class _MetaItem extends StatelessWidget {
  const _MetaItem({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: SaathiColors.teal),
        const SizedBox(width: 6),
        Text(
          text,
          style: const TextStyle(
            fontSize: 13.5,
            fontWeight: FontWeight.w600,
            color: SaathiColors.inkMuted,
          ),
        ),
      ],
    );
  }
}
