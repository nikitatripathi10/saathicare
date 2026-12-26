// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:saathicare_client/saathicare_client.dart';

import '../theme/saathi_theme.dart';
import '../widgets/common_widgets.dart';

/// Confirmation screen showing the newly created private tracking code with copy action.
class BookingSuccessScreen extends StatelessWidget {
  const BookingSuccessScreen({
    super.key,
    required this.booking,
    required this.onTrackNow,
    required this.onHome,
  });

  final Booking booking;
  final ValueChanged<String> onTrackNow;
  final VoidCallback onHome;

  Future<void> _copyCode(BuildContext context) async {
    await Clipboard.setData(ClipboardData(text: booking.code));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Booking code copied to clipboard!'),
        backgroundColor: SaathiColors.tealDark,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ResponsiveContainer(
      maxWidth: 620,
      child: GentleReveal(
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: 68,
                    height: 68,
                    decoration: const BoxDecoration(
                      color: SaathiColors.tealLight,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.check_rounded,
                      color: SaathiColors.teal,
                      size: 38,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Request received!',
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
                  'Save this private tracking code to follow your visit live.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    color: SaathiColors.inkMuted,
                  ),
                ),
                const SizedBox(height: 22),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: SaathiColors.tealSoft,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: SaathiColors.teal.withValues(alpha: 0.35),
                      width: 1.5,
                    ),
                  ),
                  child: Column(
                    children: [
                      const Text(
                        'YOUR PRIVATE TRACKING CODE',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.0,
                          color: SaathiColors.tealDark,
                        ),
                      ),
                      const SizedBox(height: 10),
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
                        onPressed: () => _copyCode(context),
                        icon: const Icon(Icons.copy_rounded, size: 18),
                        label: const Text('Copy code'),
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
                          'Privacy note: helpers never see this code, the patient name, or your note.',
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
                const SizedBox(height: 20),
                _SummaryRow(
                  label: 'Patient (dummy)',
                  value: booking.patientFirstName,
                ),
                _SummaryRow(label: 'Hospital', value: booking.hospital),
                _SummaryRow(
                  label: 'Visit time',
                  value: formatVisitDateTime(booking.visitAt),
                ),
                _SummaryRow(label: 'Help needed', value: booking.helpNeeded),
                if (booking.note != null && booking.note!.isNotEmpty)
                  _SummaryRow(label: 'Note', value: booking.note!),
                const SizedBox(height: 24),
                FilledButton.icon(
                  onPressed: () => onTrackNow(booking.code),
                  icon: const Icon(Icons.radar_rounded),
                  label: const Text('Track this visit live'),
                ),
                const SizedBox(height: 10),
                TextButton(
                  onPressed: onHome,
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
            width: 120,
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

