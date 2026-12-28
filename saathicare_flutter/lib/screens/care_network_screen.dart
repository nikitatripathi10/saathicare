// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:saathicare_client/saathicare_client.dart';

import '../client.dart';
import '../theme/saathi_theme.dart';
import '../widgets/common_widgets.dart';

/// Public Care Network showcasing verified SaathiCare companions
/// plus a registration form so new companions can apply for Admin approval.
class CareNetworkScreen extends StatefulWidget {
  const CareNetworkScreen({super.key, required this.onBookCategory});

  final ValueChanged<ServiceCategory> onBookCategory;

  @override
  State<CareNetworkScreen> createState() => _CareNetworkScreenState();
}

class _CareNetworkScreenState extends State<CareNetworkScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _cityCtrl = TextEditingController();
  final _langCtrl = TextEditingController();
  final _bioCtrl = TextEditingController();

  List<Companion> _companions = [];
  ServiceCategory? _filter;
  ServiceCategory _applySpecialty = ServiceCategory.hospital;
  bool _isLoading = true;
  bool _isSubmitting = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _cityCtrl.dispose();
    _langCtrl.dispose();
    _bioCtrl.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });
    try {
      final list = await client.companion.listVerified();
      if (!mounted) return;
      setState(() {
        _companions = list;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _errorMessage = friendlyErrorMessage(e);
      });
    }
  }

  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _isSubmitting = true;
      _errorMessage = null;
    });
    try {
      await client.companion.register(
        _nameCtrl.text.trim(),
        _cityCtrl.text.trim(),
        _applySpecialty,
        _langCtrl.text.trim(),
        _bioCtrl.text.trim(),
      );
      if (!mounted) return;
      _nameCtrl.clear();
      _cityCtrl.clear();
      _langCtrl.clear();
      _bioCtrl.clear();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Application submitted! Approve it anytime from the Admin Console.',
          ),
          backgroundColor: SaathiColors.tealDark,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => _errorMessage = friendlyErrorMessage(e));
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final visible = _filter == null
        ? _companions
        : _companions.where((c) => c.specialty == _filter).toList();

    return ResponsiveContainer(
      maxWidth: 1080,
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
                        'Verified Care Network',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                          color: SaathiColors.ink,
                          letterSpacing: -0.5,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Browse trusted companions verified by SaathiCare Operations across cities and categories.',
                        style: TextStyle(
                          fontSize: 14.5,
                          color: SaathiColors.inkMuted,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: 'Refresh directory',
                  onPressed: _load,
                  icon: const Icon(Icons.refresh_rounded),
                  color: SaathiColors.tealDark,
                ),
              ],
            ),
            const SizedBox(height: 16),

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  ChoiceChip(
                    label: const Text('All'),
                    selected: _filter == null,
                    onSelected: (_) => setState(() => _filter = null),
                  ),
                  const SizedBox(width: 8),
                  ...kServiceCategories.map((c) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        avatar: Icon(c.icon, size: 15, color: c.color),
                        label: Text(c.shortLabel),
                        selected: _filter == c.category,
                        selectedColor: c.tint,
                        onSelected: (_) => setState(() => _filter = c.category),
                      ),
                    );
                  }),
                ],
              ),
            ),
            const SizedBox(height: 16),

            if (_errorMessage != null) ...[
              ErrorBanner(
                message: _errorMessage!,
                onRetry: _load,
                onDismiss: () => setState(() => _errorMessage = null),
              ),
              const SizedBox(height: 16),
            ],

            if (_isLoading)
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(40),
                  child: Center(
                    child: CircularProgressIndicator(color: SaathiColors.teal),
                  ),
                ),
              )
            else if (visible.isEmpty)
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(32),
                  child: Text(
                    'No verified companions match this filter yet.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: SaathiColors.inkMuted),
                  ),
                ),
              )
            else
              LayoutBuilder(
                builder: (context, constraints) {
                  final cols = constraints.maxWidth >= 820
                      ? 2
                      : 1;
                  final rows = <Widget>[];
                  for (var i = 0; i < visible.length; i += cols) {
                    rows.add(
                      IntrinsicHeight(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            for (var j = 0; j < cols; j++) ...[
                              if (i + j < visible.length)
                                Expanded(
                                  child: _CompanionProfileCard(
                                    companion: visible[i + j],
                                    onBook: () => widget.onBookCategory(
                                      visible[i + j].specialty,
                                    ),
                                  ),
                                )
                              else
                                const Expanded(child: SizedBox()),
                              if (j < cols - 1) const SizedBox(width: 14),
                            ],
                          ],
                        ),
                      ),
                    );
                    if (i + cols < visible.length) {
                      rows.add(const SizedBox(height: 14));
                    }
                  }
                  return Column(children: rows);
                },
              ),

            const SizedBox(height: 28),

            // Apply to become a companion card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text(
                        'Apply to join as a Companion',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: SaathiColors.ink,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'New profiles enter the Admin Console verification queue before appearing publicly.',
                        style: TextStyle(
                          fontSize: 13.5,
                          color: SaathiColors.inkMuted,
                        ),
                      ),
                      const SizedBox(height: 18),
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final wide = constraints.maxWidth >= 600;
                          final nameField = TextFormField(
                            controller: _nameCtrl,
                            decoration: const InputDecoration(
                              labelText: 'Full name',
                              prefixIcon: Icon(Icons.person_outline_rounded),
                            ),
                            validator: (v) => (v ?? '').trim().length < 2
                                ? 'Enter your name.'
                                : null,
                          );
                          final cityField = TextFormField(
                            controller: _cityCtrl,
                            decoration: const InputDecoration(
                              labelText: 'City',
                              prefixIcon: Icon(Icons.location_city_rounded),
                            ),
                            validator: (v) => (v ?? '').trim().length < 2
                                ? 'Enter your city.'
                                : null,
                          );
                          return wide
                              ? Row(
                                  children: [
                                    Expanded(child: nameField),
                                    const SizedBox(width: 14),
                                    Expanded(child: cityField),
                                  ],
                                )
                              : Column(
                                  children: [
                                    nameField,
                                    const SizedBox(height: 14),
                                    cityField,
                                  ],
                                );
                        },
                      ),
                      const SizedBox(height: 14),
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final wide = constraints.maxWidth >= 600;
                          final specField =
                              DropdownButtonFormField<ServiceCategory>(
                            initialValue: _applySpecialty,
                            decoration: const InputDecoration(
                              labelText: 'Primary specialty',
                              prefixIcon: Icon(Icons.work_outline_rounded),
                            ),
                            items: kServiceCategories
                                .map(
                                  (c) => DropdownMenuItem(
                                    value: c.category,
                                    child: Text(c.label),
                                  ),
                                )
                                .toList(),
                            onChanged: (v) {
                              if (v != null) {
                                setState(() => _applySpecialty = v);
                              }
                            },
                          );
                          final langField = TextFormField(
                            controller: _langCtrl,
                            decoration: const InputDecoration(
                              labelText: 'Languages spoken',
                              hintText: 'e.g. English, Hindi, Tamil',
                              prefixIcon: Icon(Icons.translate_rounded),
                            ),
                            validator: (v) => (v ?? '').trim().length < 2
                                ? 'Enter spoken languages.'
                                : null,
                          );
                          return wide
                              ? Row(
                                  children: [
                                    Expanded(child: specField),
                                    const SizedBox(width: 14),
                                    Expanded(child: langField),
                                  ],
                                )
                              : Column(
                                  children: [
                                    specField,
                                    const SizedBox(height: 14),
                                    langField,
                                  ],
                                );
                        },
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: _bioCtrl,
                        maxLines: 2,
                        maxLength: 240,
                        decoration: const InputDecoration(
                          labelText: 'Short bio & experience',
                          hintText: 'How you help families feel calm and supported...',
                        ),
                        validator: (v) => (v ?? '').trim().length < 10
                            ? 'Write at least 10 characters.'
                            : null,
                      ),
                      const SizedBox(height: 8),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: FilledButton.icon(
                          onPressed: _isSubmitting ? null : _register,
                          icon: const Icon(Icons.send_rounded, size: 17),
                          label: Text(
                            _isSubmitting
                                ? 'Submitting...'
                                : 'Submit application',
                          ),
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

class _CompanionProfileCard extends StatelessWidget {
  const _CompanionProfileCard({
    required this.companion,
    required this.onBook,
  });

  final Companion companion;
  final VoidCallback onBook;

  @override
  Widget build(BuildContext context) {
    final avg = companion.ratingCount == 0
        ? null
        : (companion.ratingSum / companion.ratingCount).toStringAsFixed(1);
    final meta = categoryMetaFor(companion.specialty);
    final initials = companion.name
        .split(' ')
        .where((p) => p.isNotEmpty)
        .take(2)
        .map((p) => p[0].toUpperCase())
        .join();

    return HoverLiftCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: meta.tint,
                child: Text(
                  initials,
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    color: meta.color,
                    fontSize: 15,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            companion.name,
                            style: const TextStyle(
                              fontSize: 16.5,
                              fontWeight: FontWeight.w800,
                              color: SaathiColors.ink,
                            ),
                          ),
                        ),
                        const SizedBox(width: 5),
                        const Icon(
                          Icons.verified_rounded,
                          size: 16,
                          color: SaathiColors.teal,
                        ),
                      ],
                    ),
                    Text(
                      companion.city,
                      style: const TextStyle(
                        fontSize: 12.5,
                        color: SaathiColors.inkMuted,
                      ),
                    ),
                  ],
                ),
              ),
              if (avg != null)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFEF3C7),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.star_rounded,
                        size: 14,
                        color: Color(0xFFD97706),
                      ),
                      const SizedBox(width: 3),
                      Text(
                        avg,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF92400E),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              CategoryPill(category: companion.specialty, compact: true),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: SaathiColors.surfaceAlt,
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: SaathiColors.border),
                ),
                child: Text(
                  '${companion.completedVisits} visits completed',
                  style: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: SaathiColors.inkMuted,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            companion.bio,
            style: const TextStyle(
              fontSize: 13.5,
              color: SaathiColors.inkMuted,
              height: 1.44,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              const Icon(
                Icons.translate_rounded,
                size: 14,
                color: SaathiColors.inkSubtle,
              ),
              const SizedBox(width: 5),
              Expanded(
                child: Text(
                  companion.languages,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: SaathiColors.inkSubtle,
                  ),
                ),
              ),
              TextButton(
                onPressed: onBook,
                child: const Text('Book category →'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

