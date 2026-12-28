import 'dart:async';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:saathicare_client/saathicare_client.dart';

import '../client.dart';
import '../theme/saathi_theme.dart';
import '../widgets/common_widgets.dart';

/// Full-featured Family Live Tracker:
/// - Real-time WebSocket stream with automatic 5s fallback
/// - Category-aware 6-step animated timeline + timestamps + ETA
/// - Shared live Care Log feed + Family check-in message composer
/// - SOS Emergency Alert button, Cancel open booking, and 1–5 Star Rating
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
  final _msgCtrl = TextEditingController();
  final _reviewCtrl = TextEditingController();

  Booking? _booking;
  List<VisitUpdate> _updates = [];
  bool _isLoading = false;
  bool _isSendingMsg = false;
  bool _isSubmittingRating = false;
  bool _isActionBusy = false;
  bool _isLiveStream = false;
  bool _isConnecting = false;
  int _selectedStars = 5;
  String? _errorMessage;
  String? _activeCode;

  StreamSubscription<Booking>? _bookingSub;
  StreamSubscription<List<VisitUpdate>>? _updatesSub;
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
    _msgCtrl.dispose();
    _reviewCtrl.dispose();
    super.dispose();
  }

  void _stopSync() {
    _bookingSub?.cancel();
    _bookingSub = null;
    _updatesSub?.cancel();
    _updatesSub = null;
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
      final updates = await client.booking.listVisitUpdates(code);
      if (!mounted || _activeCode != code) return;
      setState(() {
        _booking = fetched;
        _updates = updates;
        _isLoading = false;
      });
      _subscribeLive(code);
    } catch (e) {
      if (!mounted || _activeCode != code) return;
      setState(() {
        _booking = null;
        _updates = [];
        _isLoading = false;
        _isConnecting = false;
        _errorMessage = friendlyErrorMessage(e);
      });
    }
  }

  void _subscribeLive(String code) {
    _bookingSub?.cancel();
    _updatesSub?.cancel();
    _pollTimer?.cancel();

    try {
      _bookingSub = client.booking.watchBooking(code).listen(
        (update) {
          if (!mounted || _activeCode != code) return;
          setState(() {
            _booking = update;
            _isLiveStream = true;
            _isConnecting = false;
            _errorMessage = null;
          });
        },
        onError: (_) => _startPollingFallback(code),
        onDone: () => _startPollingFallback(code),
      );
      _updatesSub = client.booking.watchVisitUpdates(code).listen(
        (list) {
          if (!mounted || _activeCode != code) return;
          setState(() => _updates = list);
        },
        onError: (_) {},
      );
    } catch (_) {
      _startPollingFallback(code);
    }
  }

  void _startPollingFallback(String code) {
    _bookingSub?.cancel();
    _bookingSub = null;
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
    try {
      final fresh = await client.booking.getByCode(code);
      final updates = await client.booking.listVisitUpdates(code);
      if (!mounted || _activeCode != code) return;
      setState(() {
        _booking = fresh;
        _updates = updates;
        if (!silent) _errorMessage = null;
      });
    } catch (e) {
      if (!mounted || silent || _activeCode != code) return;
      setState(() => _errorMessage = friendlyErrorMessage(e));
    }
  }

  Future<void> _sendMessage() async {
    final code = _activeCode;
    final text = _msgCtrl.text.trim();
    if (code == null || text.isEmpty) return;

    setState(() => _isSendingMsg = true);
    try {
      await client.booking.addFamilyMessage(code, text);
      _msgCtrl.clear();
      await _refreshOnce(code, silent: true);
    } catch (e) {
      if (!mounted) return;
      setState(() => _errorMessage = friendlyErrorMessage(e));
    } finally {
      if (mounted) setState(() => _isSendingMsg = false);
    }
  }

  Future<void> _triggerSos() async {
    final booking = _booking;
    if (booking == null) return;

    final noteCtrl = TextEditingController();
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.emergency_rounded, color: SaathiColors.danger),
            SizedBox(width: 8),
            Text('Raise SOS alert?'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'This immediately flags the visit on both the Companion Desk and Admin Operations Console.',
              style: TextStyle(fontSize: 13.5, color: SaathiColors.inkMuted),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: noteCtrl,
              decoration: const InputDecoration(
                labelText: 'Brief reason (optional)',
                hintText: 'e.g. Wheelchair needed at Gate 1',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: FilledButton.styleFrom(backgroundColor: SaathiColors.danger),
            child: const Text('Send SOS Alert'),
          ),
        ],
      ),
    );
    final note = noteCtrl.text.trim();
    noteCtrl.dispose();
    if (confirm != true) return;

    setState(() => _isActionBusy = true);
    try {
      final updated = await client.booking.triggerSos(
        booking.code,
        note.isEmpty ? null : note,
      );
      if (!mounted) return;
      setState(() => _booking = updated);
      await _refreshOnce(booking.code, silent: true);
    } catch (e) {
      if (!mounted) return;
      setState(() => _errorMessage = friendlyErrorMessage(e));
    } finally {
      if (mounted) setState(() => _isActionBusy = false);
    }
  }

  Future<void> _cancelVisit() async {
    final booking = _booking;
    if (booking == null) return;

    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Cancel this visit?'),
        content: const Text(
          'This removes the request from the Companion Desk immediately.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Keep booking'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: FilledButton.styleFrom(backgroundColor: SaathiColors.danger),
            child: const Text('Cancel visit'),
          ),
        ],
      ),
    );
    if (confirm != true) return;

    setState(() => _isActionBusy = true);
    try {
      final updated = await client.booking.cancelByCode(
        booking.code,
        'Cancelled by family',
      );
      if (!mounted) return;
      setState(() => _booking = updated);
      await _refreshOnce(booking.code, silent: true);
    } catch (e) {
      if (!mounted) return;
      setState(() => _errorMessage = friendlyErrorMessage(e));
    } finally {
      if (mounted) setState(() => _isActionBusy = false);
    }
  }

  Future<void> _submitRating() async {
    final booking = _booking;
    if (booking == null) return;

    setState(() => _isSubmittingRating = true);
    try {
      final updated = await client.booking.rateVisit(
        booking.code,
        _selectedStars,
        _reviewCtrl.text.trim().isEmpty ? null : _reviewCtrl.text.trim(),
      );
      if (!mounted) return;
      setState(() => _booking = updated);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Thank you for rating your companion!'),
          backgroundColor: SaathiColors.success,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => _errorMessage = friendlyErrorMessage(e));
    } finally {
      if (mounted) setState(() => _isSubmittingRating = false);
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
      maxWidth: 1080,
      child: GentleReveal(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: widget.onBack,
                icon: const Icon(Icons.arrow_back_rounded, size: 18),
                label: const Text('Back to Overview'),
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Live Visit Tracker',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w800,
                color: SaathiColors.ink,
                letterSpacing: -0.5,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Enter your private code for real-time milestones, Care Log notes, ETA, and support tools.',
              style: TextStyle(fontSize: 14.5, color: SaathiColors.inkMuted),
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final narrow = constraints.maxWidth < 460;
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
                    final btn = FilledButton.icon(
                      onPressed: _isLoading ? null : _startTracking,
                      icon: const Icon(Icons.search_rounded),
                      label: const Text('Track visit'),
                    );
                    return narrow
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [input, const SizedBox(height: 10), btn],
                          )
                        : Row(
                            children: [
                              Expanded(child: input),
                              const SizedBox(width: 12),
                              btn,
                            ],
                          );
                  },
                ),
              ),
            ),
            const SizedBox(height: 18),
            if (_errorMessage != null) ...[
              ErrorBanner(
                message: _errorMessage!,
                onRetry: _activeCode == null ? null : _startTracking,
                onDismiss: () => setState(() => _errorMessage = null),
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
              _buildTrackerBody(_booking!)
            else if (_errorMessage == null)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(40),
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
                      const SizedBox(height: 14),
                      const Text(
                        'Enter your tracking code',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: SaathiColors.ink,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Use the private code from your booking confirmation to follow live progress.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: SaathiColors.inkMuted),
                      ),
                      const SizedBox(height: 18),
                      OutlinedButton.icon(
                        onPressed: widget.onBookTap,
                        icon: const Icon(Icons.add_rounded),
                        label: const Text('Book a companion'),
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

  Widget _buildTrackerBody(Booking booking) {
    final isDone = booking.status == BookingStatus.done;
    final isCancelled = booking.status == BookingStatus.cancelled;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 820;

        final mainCard = Card(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (booking.sosTriggered) ...[
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: SaathiColors.dangerLight,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: SaathiColors.danger.withValues(alpha: 0.4),
                      ),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.emergency_rounded,
                          color: SaathiColors.danger,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'SOS Alert Active — ${booking.sosNote ?? "Operations notified."}',
                            style: const TextStyle(
                              fontWeight: FontWeight.w800,
                              color: SaathiColors.danger,
                              fontSize: 13.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                ],
                if (isDone) ...[
                  Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: SaathiColors.successLight,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Row(
                      children: [
                        AnimatedCheckBadge(
                          size: 36,
                          color: SaathiColors.success,
                          backgroundColor: Colors.white,
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'Visit complete! Your companion completed every step smoothly.',
                            style: TextStyle(
                              color: SaathiColors.success,
                              fontWeight: FontWeight.w700,
                              fontSize: 13.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                ],
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    CategoryPill(category: booking.category),
                    if (booking.urgency == BookingUrgency.priority)
                      const PriorityBadge(),
                    StatusPill(
                      status: booking.status,
                      category: booking.category,
                    ),
                    ConnectionBadge(
                      isLiveStream: _isLiveStream,
                      isConnecting: _isConnecting,
                    ),
                    if (booking.estimatedMinutes != null && !isDone && !isCancelled)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE0F2FE),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          'ETA ~${booking.estimatedMinutes} min',
                          style: const TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF0369A1),
                          ),
                        ),
                      ),
                    IconButton(
                      tooltip: 'Refresh now',
                      onPressed: () => _refreshOnce(booking.code),
                      icon: const Icon(Icons.refresh_rounded, size: 19),
                      color: SaathiColors.tealDark,
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Text(
                  booking.hospital,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: SaathiColors.ink,
                    letterSpacing: -0.4,
                  ),
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 14,
                  runSpacing: 6,
                  children: [
                    _Meta(Icons.person_outline_rounded, booking.patientFirstName),
                    _Meta(
                      Icons.calendar_today_rounded,
                      formatVisitDateTime(booking.visitAt),
                    ),
                    _Meta(Icons.support_agent_rounded, booking.helpNeeded),
                  ],
                ),
                if (booking.helperName != null) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: SaathiColors.coralLight,
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: Text(
                      'Companion: ${booking.helperName}',
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        color: SaathiColors.coralDark,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
                if (booking.note != null && booking.note!.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  Text(
                    'Note: ${booking.note}',
                    style: const TextStyle(
                      fontSize: 13,
                      color: SaathiColors.inkMuted,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
                const SizedBox(height: 10),
                InkWell(
                  onTap: () => _copyCode(booking.code),
                  borderRadius: BorderRadius.circular(8),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 3),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.copy_rounded,
                          size: 14,
                          color: SaathiColors.tealDark,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          'Code: ${booking.code}',
                          style: const TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                            color: SaathiColors.tealDark,
                            letterSpacing: 0.6,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                VisitProgressBar(status: booking.status),
                const Divider(height: 28, color: SaathiColors.border),
                const Text(
                  'Live timeline',
                  style: TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w800,
                    color: SaathiColors.ink,
                  ),
                ),
                const SizedBox(height: 14),
                VisitTimeline(
                  currentStatus: booking.status,
                  category: booking.category,
                  createdAt: booking.createdAt,
                  acceptedAt: booking.acceptedAt,
                  reachedAt: booking.reachedAt,
                  inQueueAt: booking.inQueueAt,
                  withDoctorAt: booking.withDoctorAt,
                  doneAt: booking.doneAt,
                  helperName: booking.helperName,
                ),
                if (!isDone && !isCancelled) ...[
                  const Divider(height: 28, color: SaathiColors.border),
                  Wrap(
                    spacing: 10,
                    runSpacing: 8,
                    children: [
                      if (!booking.sosTriggered)
                        OutlinedButton.icon(
                          onPressed: _isActionBusy ? null : _triggerSos,
                          icon: const Icon(
                            Icons.emergency_outlined,
                            size: 17,
                            color: SaathiColors.danger,
                          ),
                          label: const Text(
                            'SOS alert',
                            style: TextStyle(color: SaathiColors.danger),
                          ),
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(
                              color: SaathiColors.danger.withValues(alpha: 0.45),
                            ),
                          ),
                        ),
                      TextButton.icon(
                        onPressed: _isActionBusy ? null : _cancelVisit,
                        icon: const Icon(Icons.close_rounded, size: 17),
                        label: const Text('Cancel visit'),
                        style: TextButton.styleFrom(
                          foregroundColor: SaathiColors.inkMuted,
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        );

        final sideColumn = Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Rating card after Done
            if (isDone) ...[
              _buildRatingCard(booking),
              const SizedBox(height: 16),
            ],

            // Live Care Log Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Row(
                      children: [
                        Icon(
                          Icons.forum_outlined,
                          size: 18,
                          color: SaathiColors.teal,
                        ),
                        SizedBox(width: 8),
                        Text(
                          'Live Care Log',
                          style: TextStyle(
                            fontSize: 15.5,
                            fontWeight: FontWeight.w800,
                            color: SaathiColors.ink,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Real-time notes between you and your companion.',
                      style: TextStyle(
                        fontSize: 12.5,
                        color: SaathiColors.inkMuted,
                      ),
                    ),
                    const SizedBox(height: 14),
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxHeight: 320),
                      child: SingleChildScrollView(
                        child: CareLogFeed(updates: _updates),
                      ),
                    ),
                    if (!isCancelled) ...[
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _msgCtrl,
                              onSubmitted: (_) => _sendMessage(),
                              decoration: const InputDecoration(
                                hintText: 'Send a quick check-in note...',
                                isDense: true,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          IconButton.filled(
                            onPressed: _isSendingMsg ? null : _sendMessage,
                            icon: _isSendingMsg
                                ? const SizedBox(
                                    width: 16,
                                    height: 16,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: Colors.white,
                                    ),
                                  )
                                : const Icon(Icons.send_rounded, size: 18),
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
              ),
            ),
          ],
        );

        if (isWide) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(flex: 6, child: mainCard),
              const SizedBox(width: 18),
              Expanded(flex: 4, child: sideColumn),
            ],
          );
        }
        return Column(
          children: [mainCard, const SizedBox(height: 18), sideColumn],
        );
      },
    );
  }

  Widget _buildRatingCard(Booking booking) {
    if (booking.ratedAt != null && booking.rating != null) {
      return Card(
        color: SaathiColors.tealSoft,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Your Rating',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: SaathiColors.tealDark,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: List.generate(
                  5,
                  (i) => Icon(
                    i < booking.rating!
                        ? Icons.star_rounded
                        : Icons.star_border_rounded,
                    color: const Color(0xFFF59E0B),
                    size: 24,
                  ),
                ),
              ),
              if (booking.reviewComment != null &&
                  booking.reviewComment!.isNotEmpty) ...[
                const SizedBox(height: 6),
                Text(
                  '"${booking.reviewComment}"',
                  style: const TextStyle(
                    fontSize: 13,
                    fontStyle: FontStyle.italic,
                    color: SaathiColors.ink,
                  ),
                ),
              ],
            ],
          ),
        ),
      );
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Rate your companion',
              style: TextStyle(
                fontSize: 15.5,
                fontWeight: FontWeight.w800,
                color: SaathiColors.ink,
              ),
            ),
            const SizedBox(height: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (idx) {
                final star = idx + 1;
                return IconButton(
                  onPressed: () => setState(() => _selectedStars = star),
                  icon: Icon(
                    star <= _selectedStars
                        ? Icons.star_rounded
                        : Icons.star_border_rounded,
                    color: const Color(0xFFF59E0B),
                    size: 32,
                  ),
                );
              }),
            ),
            TextField(
              controller: _reviewCtrl,
              maxLines: 2,
              decoration: const InputDecoration(
                hintText: 'Share a short thank-you or feedback (optional)',
              ),
            ),
            const SizedBox(height: 10),
            FilledButton.icon(
              onPressed: _isSubmittingRating ? null : _submitRating,
              icon: const Icon(Icons.star_rounded, size: 18),
              label: Text(
                _isSubmittingRating ? 'Saving...' : 'Submit rating',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Meta extends StatelessWidget {
  const _Meta(this.icon, this.text);

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 15, color: SaathiColors.teal),
        const SizedBox(width: 5),
        Text(
          text,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: SaathiColors.inkMuted,
          ),
        ),
      ],
    );
  }
}
