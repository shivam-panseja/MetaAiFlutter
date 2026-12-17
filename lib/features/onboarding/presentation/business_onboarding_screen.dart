import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/errors/app_exception.dart';
import '../../../core/theme/app_theme.dart';
import '../domain/business_profile.dart';
import 'business_profile_providers.dart';

/// Multi-step Business Profile & Onboarding flow.
///
/// Supports both initial onboarding and subsequent profile updates.
class BusinessOnboardingScreen extends ConsumerStatefulWidget {
  const BusinessOnboardingScreen({super.key, this.isEditing = false});

  final bool isEditing;

  @override
  ConsumerState<BusinessOnboardingScreen> createState() =>
      _BusinessOnboardingScreenState();
}

class _BusinessOnboardingScreenState
    extends ConsumerState<BusinessOnboardingScreen> {
  int _currentStep = 0;
  bool _seededFromProfile = false;

  final _step1Key = GlobalKey<FormState>();
  final _step2Key = GlobalKey<FormState>();
  final _step3Key = GlobalKey<FormState>();

  final _nameCtrl = TextEditingController();
  final _categoryCtrl = TextEditingController();
  final _relatedNichesCtrl = TextEditingController();
  final _descriptionCtrl = TextEditingController();
  final _productsCtrl = TextEditingController();
  final _audienceCtrl = TextEditingController();
  final _locationCtrl = TextEditingController();
  final _budgetCtrl = TextEditingController();
  final _competitorsCtrl = TextEditingController();

  final Set<String> _selectedObjectives = {'Brand Awareness'};
  String _selectedTone = 'Professional & Helpful';

  static const _objectiveOptions = [
    'Brand Awareness',
    'Lead Generation',
    'Direct Sales',
    'Community Growth',
    'Product Launch',
    'Creator Collaborations',
  ];

  static const _toneOptions = [
    'Professional & Helpful',
    'Warm & Conversational',
    'Bold & Playful',
    'Minimal & Editorial',
    'Educational & Authoritative',
  ];

  @override
  void dispose() {
    _nameCtrl.dispose();
    _categoryCtrl.dispose();
    _relatedNichesCtrl.dispose();
    _descriptionCtrl.dispose();
    _productsCtrl.dispose();
    _audienceCtrl.dispose();
    _locationCtrl.dispose();
    _budgetCtrl.dispose();
    _competitorsCtrl.dispose();
    super.dispose();
  }

  void _seedIfNeeded(BusinessProfile? profile) {
    if (_seededFromProfile || profile == null) return;
    _seededFromProfile = true;
    _nameCtrl.text = profile.businessName;
    _categoryCtrl.text = profile.businessCategory;
    _relatedNichesCtrl.text = profile.relatedNiches.join(', ');
    _descriptionCtrl.text = profile.description;
    _productsCtrl.text = profile.productsAndServices.join(', ');
    _audienceCtrl.text = profile.targetAudience;
    _locationCtrl.text = profile.targetLocation;
    if (profile.monthlyBudget != null) {
      _budgetCtrl.text = profile.monthlyBudget!.toStringAsFixed(0);
    }
    _competitorsCtrl.text = profile.competitorHandles.join(', ');
    if (profile.marketingObjectives.isNotEmpty) {
      _selectedObjectives
        ..clear()
        ..addAll(profile.marketingObjectives);
    }
    if (_toneOptions.contains(profile.brandTone)) {
      _selectedTone = profile.brandTone;
    }
  }

  List<String> _splitCsv(String input) => input
      .split(',')
      .map((s) => s.trim())
      .where((s) => s.isNotEmpty)
      .toList();

  Future<void> _submit() async {
    if (!(_step3Key.currentState?.validate() ?? true)) return;

    final profile = BusinessProfile(
      id: ref.read(businessProfileProvider).value?.id,
      businessName: _nameCtrl.text.trim(),
      businessCategory: _categoryCtrl.text.trim(),
      relatedNiches: _splitCsv(_relatedNichesCtrl.text),
      description: _descriptionCtrl.text.trim(),
      productsAndServices: _splitCsv(_productsCtrl.text),
      targetAudience: _audienceCtrl.text.trim(),
      targetLocation: _locationCtrl.text.trim(),
      marketingObjectives: _selectedObjectives.toList(),
      monthlyBudget: double.tryParse(_budgetCtrl.text.trim()),
      competitorHandles: _splitCsv(_competitorsCtrl.text)
          .map((h) => h.startsWith('@') ? h.substring(1) : h)
          .toList(),
      brandTone: _selectedTone,
    );

    await ref.read(businessProfileProvider.notifier).save(profile);
    final result = ref.read(businessProfileProvider);
    if (!result.hasError && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Business profile saved')),
      );
      if (widget.isEditing) {
        context.pop();
      } else {
        context.go('/instagram/connect');
      }
    }
  }

  void _onContinue() {
    if (_currentStep == 0 && !(_step1Key.currentState?.validate() ?? false)) {
      return;
    }
    if (_currentStep == 1 && !(_step2Key.currentState?.validate() ?? false)) {
      return;
    }
    if (_currentStep < 2) {
      setState(() => _currentStep += 1);
    } else {
      _submit();
    }
  }

  @override
  Widget build(BuildContext context) {
    final profileAsync = ref.watch(businessProfileProvider);
    _seedIfNeeded(profileAsync.value);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.isEditing ? 'Edit Business Profile' : 'Business Onboarding',
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            if (profileAsync.hasError)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.error.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    profileAsync.error is AppException
                        ? (profileAsync.error as AppException).message
                        : profileAsync.error.toString(),
                    style: const TextStyle(color: AppColors.error, fontSize: 13),
                  ),
                ),
              ),
            Expanded(
              child: Stepper(
                type: StepperType.horizontal,
                currentStep: _currentStep,
                onStepTapped: (step) => setState(() => _currentStep = step),
                controlsBuilder: (context, details) {
                  final isSaving = profileAsync.isLoading;
                  return Padding(
                    padding: const EdgeInsets.only(top: 20),
                    child: Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: isSaving ? null : _onContinue,
                            child: isSaving
                                ? const SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: Colors.white,
                                    ),
                                  )
                                : Text(_currentStep == 2
                                    ? 'Save Business Profile'
                                    : 'Continue'),
                          ),
                        ),
                        if (_currentStep > 0) ...[
                          const SizedBox(width: 12),
                          OutlinedButton(
                            onPressed: isSaving
                                ? null
                                : () => setState(() => _currentStep -= 1),
                            child: const Text('Back'),
                          ),
                        ],
                      ],
                    ),
                  );
                },
                steps: [
                  Step(
                    title: const Text('Business'),
                    isActive: _currentStep >= 0,
                    content: Form(
                      key: _step1Key,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          TextFormField(
                            controller: _nameCtrl,
                            decoration: const InputDecoration(
                              labelText: 'Business name *',
                              hintText: 'e.g., Hearth & Pan Cookware',
                            ),
                            validator: (v) => v == null || v.trim().isEmpty
                                ? 'Business name is required'
                                : null,
                          ),
                          const SizedBox(height: AppSpacing.md),
                          TextFormField(
                            controller: _categoryCtrl,
                            decoration: const InputDecoration(
                              labelText: 'Primary business category *',
                              hintText:
                                  'e.g., Kitchenware Retail (distinct from Recipe Page)',
                              helperText:
                                  'AI uses this to separate product sellers from content pages in related niches.',
                            ),
                            validator: (v) => v == null || v.trim().isEmpty
                                ? 'Category is required'
                                : null,
                          ),
                          const SizedBox(height: AppSpacing.md),
                          TextFormField(
                            controller: _relatedNichesCtrl,
                            decoration: const InputDecoration(
                              labelText: 'Related niches for collabs (comma-separated)',
                              hintText: 'e.g., Recipe Pages, Home Chefs, Food Photography',
                            ),
                          ),
                          const SizedBox(height: AppSpacing.md),
                          TextFormField(
                            controller: _descriptionCtrl,
                            maxLines: 3,
                            decoration: const InputDecoration(
                              labelText: 'Business description *',
                              hintText: 'What your business does and its value proposition',
                            ),
                            validator: (v) => v == null || v.trim().isEmpty
                                ? 'Description is required'
                                : null,
                          ),
                          const SizedBox(height: AppSpacing.md),
                          TextFormField(
                            controller: _productsCtrl,
                            decoration: const InputDecoration(
                              labelText: 'Products & services (comma-separated)',
                              hintText: 'e.g., Cast iron skillets, Chef knives, Dutch ovens',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Step(
                    title: const Text('Audience'),
                    isActive: _currentStep >= 1,
                    content: Form(
                      key: _step2Key,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          TextFormField(
                            controller: _audienceCtrl,
                            maxLines: 2,
                            decoration: const InputDecoration(
                              labelText: 'Target audience *',
                              hintText: 'e.g., Urban home cooks aged 25-45',
                            ),
                            validator: (v) => v == null || v.trim().isEmpty
                                ? 'Target audience is required'
                                : null,
                          ),
                          const SizedBox(height: AppSpacing.md),
                          TextFormField(
                            controller: _locationCtrl,
                            decoration: const InputDecoration(
                              labelText: 'Target geographical location *',
                              hintText: 'e.g., United States & Canada',
                            ),
                            validator: (v) => v == null || v.trim().isEmpty
                                ? 'Target location is required'
                                : null,
                          ),
                          const SizedBox(height: AppSpacing.md),
                          Text(
                            'Marketing objectives',
                            style: Theme.of(context).textTheme.labelLarge,
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: _objectiveOptions.map((obj) {
                              final selected =
                                  _selectedObjectives.contains(obj);
                              return FilterChip(
                                label: Text(obj),
                                selected: selected,
                                onSelected: (val) {
                                  setState(() {
                                    if (val) {
                                      _selectedObjectives.add(obj);
                                    } else if (_selectedObjectives.length > 1) {
                                      _selectedObjectives.remove(obj);
                                    }
                                  });
                                },
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Step(
                    title: const Text('Strategy'),
                    isActive: _currentStep >= 2,
                    content: Form(
                      key: _step3Key,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          TextFormField(
                            controller: _budgetCtrl,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: 'Monthly marketing budget (USD)',
                              hintText: 'e.g., 1500',
                              prefixText: r'$ ',
                            ),
                          ),
                          const SizedBox(height: AppSpacing.md),
                          TextFormField(
                            controller: _competitorsCtrl,
                            decoration: const InputDecoration(
                              labelText: 'Competitor Instagram handles (comma-separated)',
                              hintText: 'e.g., @brandone, @brandtwo',
                            ),
                          ),
                          const SizedBox(height: AppSpacing.md),
                          DropdownButtonFormField<String>(
                            initialValue: _selectedTone,
                            decoration: const InputDecoration(
                              labelText: 'Brand personality & communication tone',
                            ),
                            items: _toneOptions
                                .map((t) => DropdownMenuItem(
                                      value: t,
                                      child: Text(t),
                                    ))
                                .toList(),
                            onChanged: (val) {
                              if (val != null) {
                                setState(() => _selectedTone = val);
                              }
                            },
                          ),
                        ],
                      ),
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
