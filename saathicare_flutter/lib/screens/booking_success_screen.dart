import 'dart:async';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:saathicare_client/saathicare_client.dart';

import '../theme/saathi_theme.dart';
import '../widgets/common_widgets.dart';

/// Confirmation screen showing the private tracking code with animated checkmark.
class BookingSuccessScreen extends StatefulWidget {
  const BookingSuccessScreen({
    super.key,
    required this.booking,
    required this.onTrackNow,
    required this.onHome,
  });

  final Booking booking;
  final ValueChanged<String> onTrackNow;
  final VoidCallback onHome;

  @override
  State<BookingSuccessScreen> createState() => _BookingSuccessScreenState();
}

class _BookingSuccessScreenState extends State<BookingSuccessScreen> {
  bool _copied = false;
  Timer? _resetTimer;

  @override
  void dispose() {
    _resetTimer?.cancel();
    super.dispose();
  }

  Future<void> _copyCode() async {
    await Clipboard.setData(ClipboardData(text: widget.booking.code));
    if (!mounted) return;
    _resetTimer?.cancel();
    setState(() => _copied = true);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Booking code copied to clipboard!'),
        backgroundColor: SaathiColors.tealDark,
      ),
    );
    _resetTimer = Timer(const Duration(seconds: 2), () {
      if (mounted) setState(() => _copied = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final booking = widget.booking;
    return ResponsiveContainer(
      maxWidth: 640,
      child: GentleReveal(
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Center(child: AnimatedCheckBadge(size: 74)),
                const SizedBox(height: 16),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 8,
                  children: [
                    CategoryPill(category: booking.category),
                    if (booking.urgency == BookingUrgency.priority)
                      const PriorityBadge(),
                  ],
                ),
                const SizedBox(height: 12),
                const Text(
                  'Booking confirmed!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 27,
                    fontWeight: FontWeight.w800,
                    color: SaathiColors.ink,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Save this private tracking code to follow every step and Care Log note live.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14.5, color: SaathiColors.inkMuted),
                ),
                const SizedBox(height: 22),
                Container(
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [SaathiColors.tealSoft, Color(0xFFE7F6F3)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: SaathiColors.teal.withValues(alpha: 0.35),
                      width: 1.5,
                    ),
                  ),
                  child: Column(
                    children: [
                      const Text(
                        'PRIVATE TRACKING CODE',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.1,
                          color: SaathiColors.tealDark,
                        ),
                      ),
                      const SizedBox(height: 8),
                      SelectableText(
                        booking.code,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 2.2,
                          color: SaathiColors.ink,
                        ),
                      ),
                      const SizedBox(height: 14),
                      OutlinedButton.icon(
                        onPressed: _copyCode,
                        icon: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 220),
                          child: Icon(
                            _copied ? Icons.check_rounded : Icons.copy_rounded,
                            key: ValueKey(_copied),
                            size: 18,
                          ),
                        ),
                        label: Text(_copied ? 'Copied!' : 'Copy code'),
                        style: OutlinedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: _copied
                              ? SaathiColors.success
                              : SaathiColors.teal,
                          side: BorderSide(
                            color: _copied
                                ? SaathiColors.success
                                : SaathiColors.teal,
                            width: 1.4,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                Container(
                  padding: const EdgeInsets.all(13),
                  decoration: BoxDecoration(
                    color: SaathiColors.coralLight,
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: const Row(
                    children: [
                      Icon(
                        Icons.shield_outlined,
                        color: SaathiColors.coralDark,
                        size: 19,
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Privacy protection: companions never see this code, the first name, or your note.',
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                            color: SaathiColors.ink,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                _Row('Name', booking.patientFirstName),
                _Row('Location', booking.hospital),
                _Row('Scheduled', formatVisitDateTime(booking.visitAt)),
                _Row('Assistance', booking.helpNeeded),
                if (booking.note != null && booking.note!.isNotEmpty)
                  _Row('Note', booking.note!),
                const SizedBox(height: 22),
                FilledButton.icon(
                  onPressed: () => widget.onTrackNow(booking.code),
                  icon: const Icon(Icons.radar_rounded),
                  label: const Text('Open live tracker'),
                ),
                const SizedBox(height: 8),
                TextButton(
                  onPressed: widget.onHome,
                  child: const Text('Back to Overview'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: SaathiColors.inkMuted,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w700,
                color: SaathiColors.ink,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
