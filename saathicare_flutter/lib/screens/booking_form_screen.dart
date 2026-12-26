// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:saathicare_client/saathicare_client.dart';

import '../client.dart';
import '../theme/saathi_theme.dart';
import '../widgets/common_widgets.dart';

/// Booking creation screen for families.
class BookingFormScreen extends StatefulWidget {
  const BookingFormScreen({
    super.key,
    required this.onBooked,
    required this.onBack,
  });

  final ValueChanged<Booking> onBooked;
  final VoidCallback onBack;

  @override
  State<BookingFormScreen> createState() => _BookingFormScreenState();
}

class _BookingFormScreenState extends State<BookingFormScreen> {
  static const List<String> _dummyHospitals = [
    'CityCare General Hospital',
    'Lotus Multi-Speciality Hospital',
    'Sunrise Heart Institute',
  ];

  static const List<String> _helpOptions = [
    'Registration & queue support',
    'Wheelchair assistance',
    'Lab & reports guide',
    'Full OPD companion',
    'Pharmacy pickup help',
  ];

  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _hospitalCtrl = TextEditingController();
  final _helpCtrl = TextEditingController();
  final _noteCtrl = TextEditingController();

  DateTime _visitDate = DateTime.now().add(const Duration(hours: 2));
  bool _isSubmitting = false;
  String? _errorMessage;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _hospitalCtrl.dispose();
    _helpCtrl.dispose();
    _noteCtrl.dispose();
    super.dispose();
  }

  void _fillDummyExample() {
    setState(() {
      _nameCtrl.text = 'Asha';
      _hospitalCtrl.text = _dummyHospitals.first;
      _helpCtrl.text = _helpOptions.first;
      _noteCtrl.text = 'Meet near Gate 2 reception (sample only)';
      _visitDate = DateTime.now().add(const Duration(hours: 2));
      _errorMessage = null;
    });
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _visitDate.isBefore(now) ? now : _visitDate,
      firstDate: now,
      lastDate: now.add(const Duration(days: 360)),
    );
    if (picked == null) return;
    setState(() {
      _visitDate = DateTime(
        picked.year,
        picked.month,
        picked.day,
        _visitDate.hour,
        _visitDate.minute,
      );
    });
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_visitDate),
    );
    if (picked == null) return;
    setState(() {
      _visitDate = DateTime(
        _visitDate.year,
        _visitDate.month,
        _visitDate.day,
        picked.hour,
        picked.minute,
      );
    });
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    setState(() => _errorMessage = null);

    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSubmitting = true);
    try {
      final created = await client.booking.create(
        CreateBookingRequest(
          patientFirstName: _nameCtrl.text.trim(),
          hospital: _hospitalCtrl.text.trim(),
          visitAt: _visitDate.toUtc(),
          helpNeeded: _helpCtrl.text.trim(),
          note: _noteCtrl.text.trim().isEmpty ? null : _noteCtrl.text.trim(),
        ),
      );
      if (!mounted) return;
      widget.onBooked(created);
    } catch (e) {
      if (!mounted) return;
      setState(() => _errorMessage = friendlyErrorMessage(e));
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final namePattern = RegExp(r"^[A-Za-z][A-Za-z\s'\-]{1,39}$");

    return ResponsiveContainer(
      maxWidth: 680,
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
                ActionChip(
                  avatar: const Icon(
                    Icons.auto_fix_high_rounded,
                    size: 16,
                    color: SaathiColors.tealDark,
                  ),
                  label: const Text(
                    'Fill dummy sample',
                    style: TextStyle(
                      color: SaathiColors.tealDark,
                      fontWeight: FontWeight.w700,
                      fontSize: 12.5,
                    ),
                  ),
                  backgroundColor: SaathiColors.tealLight,
                  side: BorderSide.none,
                  onPressed: _isSubmitting ? null : _fillDummyExample,
                ),
              ],
            ),
            const SizedBox(height: 10),
            const Text(
              'Book a hospital companion',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w800,
                color: SaathiColors.ink,
                letterSpacing: -0.5,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Use sample details only. After submitting, you will get a private tracking code.',
              style: TextStyle(fontSize: 15, color: SaathiColors.inkMuted),
            ),
            const SizedBox(height: 20),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (_errorMessage != null) ...[
                        ErrorBanner(
                          message: _errorMessage!,
                          onDismiss: () => setState(() => _errorMessage = null),
                        ),
                        const SizedBox(height: 18),
                      ],
                      TextFormField(
                        controller: _nameCtrl,
                        textInputAction: TextInputAction.next,
                        decoration: const InputDecoration(
                          labelText: 'Patient first name (dummy)',
                          hintText: 'e.g. Asha or Ramesh',
                          prefixIcon: Icon(Icons.person_outline_rounded),
                        ),
                        validator: (value) {
                          final trimmed = (value ?? '').trim();
                          if (trimmed.length < 2) {
                            return 'Enter a first name (at least 2 letters).';
                          }
                          if (!namePattern.hasMatch(trimmed)) {
                            return 'Use letters only (no numbers or symbols).';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 18),
                      TextFormField(
                        controller: _hospitalCtrl,
                        textInputAction: TextInputAction.next,
                        decoration: const InputDecoration(
                          labelText: 'Hospital name',
                          hintText: 'Select below or type a sample hospital',
                          prefixIcon: Icon(Icons.local_hospital_outlined),
                        ),
                        validator: (value) {
                          final trimmed = (value ?? '').trim();
                          if (trimmed.length < 3) {
                            return 'Enter a hospital name (at least 3 characters).';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: _dummyHospitals.map((hospital) {
                          final selected = _hospitalCtrl.text.trim() == hospital;
                          return ChoiceChip(
                            label: Text(
                              hospital.replaceAll(' Hospital', ''),
                              style: const TextStyle(fontSize: 12),
                            ),
                            selected: selected,
                            selectedColor: SaathiColors.tealLight,
                            onSelected: (_) {
                              setState(() => _hospitalCtrl.text = hospital);
                            },
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        'Visit date & time',
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          color: SaathiColors.ink,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: _isSubmitting ? null : _pickDate,
                              icon: const Icon(Icons.calendar_today_rounded, size: 17),
                              label: Text(
                                '${_visitDate.day}/${_visitDate.month}/${_visitDate.year}',
                              ),
                              style: OutlinedButton.styleFrom(
                                side: const BorderSide(color: SaathiColors.border),
                                foregroundColor: SaathiColors.ink,
                                padding: const EdgeInsets.symmetric(vertical: 14),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: _isSubmitting ? null : _pickTime,
                              icon: const Icon(Icons.access_time_rounded, size: 18),
                              label: Text(formatClockTime(_visitDate.toUtc())),
                              style: OutlinedButton.styleFrom(
                                side: const BorderSide(color: SaathiColors.border),
                                foregroundColor: SaathiColors.ink,
                                padding: const EdgeInsets.symmetric(vertical: 14),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      TextFormField(
                        controller: _helpCtrl,
                        textInputAction: TextInputAction.next,
                        decoration: const InputDecoration(
                          labelText: 'Help needed',
                          hintText: 'Choose a chip below or type briefly',
                          prefixIcon: Icon(Icons.support_agent_rounded),
                        ),
                        validator: (value) {
                          final trimmed = (value ?? '').trim();
                          if (trimmed.length < 3) {
                            return 'Describe the help needed (at least 3 characters).';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: _helpOptions.map((option) {
                          final selected = _helpCtrl.text.trim() == option;
                          return ChoiceChip(
                            label: Text(
                              option,
                              style: const TextStyle(fontSize: 12),
                            ),
                            selected: selected,
                            selectedColor: SaathiColors.coralLight,
                            onSelected: (_) {
                              setState(() => _helpCtrl.text = option);
                            },
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 20),
                      TextFormField(
                        controller: _noteCtrl,
                        maxLines: 3,
                        maxLength: 240,
                        decoration: const InputDecoration(
                          labelText: 'Optional note (non-medical only)',
                          hintText: 'e.g. Meet near Gate 2 reception desk',
                          alignLabelWithHint: true,
                          prefixIcon: Padding(
                            padding: EdgeInsets.only(bottom: 42),
                            child: Icon(Icons.sticky_note_2_outlined),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      FilledButton.icon(
                        onPressed: _isSubmitting ? null : _submit,
                        icon: _isSubmitting
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.2,
                                  color: Colors.white,
                                ),
                              )
                            : const Icon(Icons.check_circle_outline_rounded),
                        label: Text(
                          _isSubmitting
                              ? 'Creating request...'
                              : 'Confirm booking request',
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

