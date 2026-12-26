import 'dart:async';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:saathicare_client/saathicare_client.dart';

import '../theme/saathi_theme.dart';
import '../widgets/common_widgets.dart';

/// Confirmation screen showing the newly created private tracking code
/// with animated success checkmark and instant copy feedback.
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
            padding: const EdgeInsets.all(30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Center(child: AnimatedCheckBadge(size: 76)),
                const SizedBox(height: 18),
                const Text(
                  'Booking confirmed!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    color: SaathiColors.ink,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Save this private tracking code to follow every step of the visit live.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    color: SaathiColors.inkMuted,
                  ),
                ),
                const SizedBox(height: 24),
                Container(
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [SaathiColors.tealSoft, Color(0xFFE7F6F3)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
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
                      const SizedBox(height: 10),
                      SelectableText(
                        booking.code,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 31,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 2.4,
                          color: SaathiColors.ink,
                        ),
                      ),
                      const SizedBox(height: 16),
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
                            width: 1.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: SaathiColors.coralLight,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Row(
                    children: [
                      Icon(
                        Icons.shield_outlined,
                        color: SaathiColors.coralDark,
                        size: 20,
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Privacy protection: companions never see this code, the patient name, or your note.',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: SaathiColors.ink,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22),
                _SummaryRow(label: 'Patient', value: booking.patientFirstName),
                _SummaryRow(label: 'Hospital', value: booking.hospital),
                _SummaryRow(
                  label: 'Visit time',
                  value: formatVisitDateTime(booking.visitAt),
                ),
                _SummaryRow(
                  label: 'Assistance',
                  value: booking.helpNeeded,
                ),
                if (booking.note != null && booking.note!.isNotEmpty)
                  _SummaryRow(label: 'Note', value: booking.note!),
                const SizedBox(height: 26),
                FilledButton.icon(
                  onPressed: () => widget.onTrackNow(booking.code),
                  icon: const Icon(Icons.radar_rounded),
                  label: const Text('Track this visit live'),
                ),
                const SizedBox(height: 10),
                TextButton(
                  onPressed: widget.onHome,
                  child: const Text('Back to Home'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 112,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
                color: SaathiColors.inkMuted,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 14,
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
