// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:saathicare_client/saathicare_client.dart';

import '../client.dart';
import '../theme/saathi_theme.dart';
import '../widgets/common_widgets.dart';

/// Multi-category booking form allowing families to request any of 6 everyday
/// companion services with Standard or Priority urgency.
class BookingFormScreen extends StatefulWidget {
  const BookingFormScreen({
    super.key,
    this.initialCategory = ServiceCategory.hospital,
    required this.onBooked,
    required this.onBack,
  });

  final ServiceCategory initialCategory;
  final ValueChanged<Booking> onBooked;
  final VoidCallback onBack;

  @override
  State<BookingFormScreen> createState() => _BookingFormScreenState();
}

class _BookingFormScreenState extends State<BookingFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _hospitalCtrl = TextEditingController();
  final _helpCtrl = TextEditingController();
  final _noteCtrl = TextEditingController();

  late ServiceCategory _category = widget.initialCategory;
  BookingUrgency _urgency = BookingUrgency.standard;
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

  void _selectCategory(ServiceCategory next) {
    if (_category == next) return;
    setState(() {
      _category = next;
      _hospitalCtrl.clear();
      _helpCtrl.clear();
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
          category: _category,
          urgency: _urgency,
        ),
      );
      if (!mounted) return;
      widget.onBooked(created);
    } catch (e) {
      if (!mounted) return;
      setState(() => _errorMessage = friendlyErrorMessage(e));
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final meta = categoryMetaFor(_category);
    final namePattern = RegExp(r"^[A-Za-z][A-Za-z\s'\-]{1,39}$");

    return ResponsiveContainer(
      maxWidth: 820,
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
              'Book a companion',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w800,
                color: SaathiColors.ink,
                letterSpacing: -0.5,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Select a care category and share visit details. You will get a private tracking code instantly.',
              style: TextStyle(fontSize: 14.5, color: SaathiColors.inkMuted),
            ),
            const SizedBox(height: 18),

            // Category picker chips
            const Text(
              'Service category',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w800,
                color: SaathiColors.ink,
              ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: kServiceCategories.map((c) {
                final selected = c.category == _category;
                return InkWell(
                  onTap: _isSubmitting ? null : () => _selectCategory(c.category),
                  borderRadius: BorderRadius.circular(14),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 11,
                    ),
                    decoration: BoxDecoration(
                      color: selected ? c.tint : Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: selected ? c.color : SaathiColors.border,
                        width: selected ? 1.8 : 1,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(c.icon, size: 17, color: c.color),
                        const SizedBox(width: 7),
                        Text(
                          c.shortLabel,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: selected ? c.color : SaathiColors.ink,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 18),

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
                        const SizedBox(height: 16),
                      ],

                      // Selected category context bar
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: meta.tint,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Icon(meta.icon, color: meta.color, size: 20),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                '${meta.label} — ${meta.tagline}',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                  color: meta.color,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Urgency selector
                      const Text(
                        'Priority level',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: SaathiColors.ink,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: _UrgencyOption(
                              title: 'Standard',
                              subtitle: 'Regular scheduling',
                              icon: Icons.schedule_rounded,
                              selected: _urgency == BookingUrgency.standard,
                              accent: SaathiColors.teal,
                              tint: SaathiColors.tealLight,
                              onTap: () => setState(
                                () => _urgency = BookingUrgency.standard,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _UrgencyOption(
                              title: 'Priority',
                              subtitle: 'Shown first to companions',
                              icon: Icons.bolt_rounded,
                              selected: _urgency == BookingUrgency.priority,
                              accent: SaathiColors.coralDark,
                              tint: SaathiColors.coralLight,
                              onTap: () => setState(
                                () => _urgency = BookingUrgency.priority,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),

                      TextFormField(
                        controller: _nameCtrl,
                        textInputAction: TextInputAction.next,
                        decoration: const InputDecoration(
                          labelText: 'Family member first name',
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
                        decoration: InputDecoration(
                          labelText: meta.locationLabel,
                          hintText: meta.locationHint,
                          prefixIcon: Icon(meta.icon),
                        ),
                        validator: (value) {
                          final trimmed = (value ?? '').trim();
                          if (trimmed.length < 3) {
                            return 'Enter a location (at least 3 characters).';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: meta.locationSuggestions.map((loc) {
                          final selected = _hospitalCtrl.text.trim() == loc;
                          return ChoiceChip(
                            label: Text(loc, style: const TextStyle(fontSize: 12)),
                            selected: selected,
                            selectedColor: meta.tint,
                            onSelected: (_) =>
                                setState(() => _hospitalCtrl.text = loc),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 20),

                      const Text(
                        'Date & time',
                        style: TextStyle(
                          fontSize: 13,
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
                              icon: const Icon(
                                Icons.calendar_today_rounded,
                                size: 16,
                              ),
                              label: Text(
                                '${_visitDate.day}/${_visitDate.month}/${_visitDate.year}',
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: _isSubmitting ? null : _pickTime,
                              icon: const Icon(
                                Icons.access_time_rounded,
                                size: 17,
                              ),
                              label: Text(formatClockTime(_visitDate.toUtc())),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),

                      TextFormField(
                        controller: _helpCtrl,
                        textInputAction: TextInputAction.next,
                        decoration: const InputDecoration(
                          labelText: 'Assistance needed',
                          hintText: 'Choose below or type briefly',
                          prefixIcon: Icon(Icons.support_agent_rounded),
                        ),
                        validator: (value) {
                          final trimmed = (value ?? '').trim();
                          if (trimmed.length < 3) {
                            return 'Describe the assistance needed (at least 3 characters).';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: meta.helpSuggestions.map((option) {
                          final selected = _helpCtrl.text.trim() == option;
                          return ChoiceChip(
                            label: Text(
                              option,
                              style: const TextStyle(fontSize: 12),
                            ),
                            selected: selected,
                            selectedColor: SaathiColors.coralLight,
                            onSelected: (_) =>
                                setState(() => _helpCtrl.text = option),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 20),

                      TextFormField(
                        controller: _noteCtrl,
                        maxLines: 3,
                        maxLength: 240,
                        decoration: const InputDecoration(
                          labelText: 'Private meeting point or note (optional)',
                          hintText: 'e.g. Meet near Gate 2 reception desk',
                          alignLabelWithHint: true,
                          prefixIcon: Padding(
                            padding: EdgeInsets.only(bottom: 42),
                            child: Icon(Icons.sticky_note_2_outlined),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),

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
                              ? 'Confirming booking...'
                              : 'Confirm booking request',
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.shield_outlined,
                            size: 14,
                            color: SaathiColors.teal,
                          ),
                          SizedBox(width: 6),
                          Flexible(
                            child: Text(
                              'Your tracking code, first name, and note stay strictly private.',
                              style: TextStyle(
                                fontSize: 12.5,
                                color: SaathiColors.inkMuted,
                              ),
                            ),
                          ),
                        ],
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

class _UrgencyOption extends StatelessWidget {
  const _UrgencyOption({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.selected,
    required this.accent,
    required this.tint,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final bool selected;
  final Color accent;
  final Color tint;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(
          color: selected ? tint : SaathiColors.surfaceAlt,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected ? accent : SaathiColors.border,
            width: selected ? 1.6 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(icon, color: selected ? accent : SaathiColors.inkMuted, size: 20),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w800,
                      color: selected ? accent : SaathiColors.ink,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 11.5,
                      color: SaathiColors.inkMuted,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
