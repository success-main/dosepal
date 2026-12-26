import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/database/app_database.dart';
import '../../../core/localization/app_strings.dart';
import '../../../core/providers/app_providers.dart';
import '../../../core/theme/dosepal_spacing.dart';
import '../../../core/time/timezone_helper.dart';
import '../../../core/widgets/dosepal_ui_kit.dart';
import '../../auth/domain/validators.dart';

class EditProfileScreen extends ConsumerStatefulWidget {
  const EditProfileScreen({super.key});

  @override
  ConsumerState<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends ConsumerState<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emergencyNameCtrl = TextEditingController();
  final _emergencyPhoneCtrl = TextEditingController();
  final _providerCtrl = TextEditingController();
  final _pharmacyCtrl = TextEditingController();

  String _language = 'en';
  String _timezone = 'UTC';
  String _ageRange = AppStrings.ageRanges[2];
  bool _loaded = false;
  bool _saving = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emergencyNameCtrl.dispose();
    _emergencyPhoneCtrl.dispose();
    _providerCtrl.dispose();
    _pharmacyCtrl.dispose();
    super.dispose();
  }

  void _populate(UserProfile profile) {
    if (_loaded) return;
    _loaded = true;
    _nameCtrl.text = profile.fullName;
    _emergencyNameCtrl.text = profile.emergencyContactName ?? '';
    _emergencyPhoneCtrl.text = profile.emergencyContactPhone ?? '';
    _providerCtrl.text = profile.healthcareProvider ?? '';
    _pharmacyCtrl.text = profile.pharmacyDetails ?? '';
    _language = profile.preferredLanguage;
    _timezone = TimezoneHelper.isValidTimezone(profile.timezone)
        ? profile.timezone
        : TimezoneHelper.currentTimezoneId;
    if (profile.ageRange != null &&
        AppStrings.ageRanges.contains(profile.ageRange)) {
      _ageRange = profile.ageRange!;
    }
  }

  Future<void> _save(UserProfile existing) async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final user = ref.read(sessionProvider).user;
    if (user == null) return;

    setState(() => _saving = true);
    try {
      final now = DateTime.now().toUtc();
      await ref.read(dosePalDaoProvider).upsertProfileAndEnqueue(
            UserProfilesCompanion(
              uid: Value(existing.uid),
              email: Value(existing.email),
              fullName: Value(_nameCtrl.text.trim()),
              dateOfBirthIso: Value(existing.dateOfBirthIso),
              ageRange: Value(existing.dateOfBirthIso == null ? _ageRange : null),
              preferredLanguage: Value(_language),
              timezone: Value(_timezone),
              emergencyContactName: Value(
                _emergencyNameCtrl.text.trim().isEmpty
                    ? null
                    : _emergencyNameCtrl.text.trim(),
              ),
              emergencyContactPhone: Value(
                _emergencyPhoneCtrl.text.trim().isEmpty
                    ? null
                    : _emergencyPhoneCtrl.text.trim(),
              ),
              healthcareProvider: Value(
                _providerCtrl.text.trim().isEmpty
                    ? null
                    : _providerCtrl.text.trim(),
              ),
              pharmacyDetails: Value(
                _pharmacyCtrl.text.trim().isEmpty
                    ? null
                    : _pharmacyCtrl.text.trim(),
              ),
              isLocalOfflineOnly: Value(existing.isLocalOfflineOnly),
              onboardingCompleted: Value(existing.onboardingCompleted),
              createdAt: Value(existing.createdAt),
              updatedAt: Value(now),
            ),
            enqueueSync: user.isCloudAuthenticated,
          );
      if (user.isCloudAuthenticated) {
        await ref.read(syncStatusProvider.notifier).syncNow();
      }
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Profile updated.')),
        );
        context.pop();
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final profileAsync = ref.watch(activeProfileProvider);
    final profile = profileAsync.asData?.value;

    return Scaffold(
      appBar: AppBar(title: const Text('Edit Profile')),
      body: SafeArea(
        child: profile == null
            ? const Center(child: CircularProgressIndicator())
            : Builder(
                builder: (context) {
                  _populate(profile);
                  return SingleChildScrollView(
                    padding: const EdgeInsets.all(DosePalSpacing.md),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 600),
                        child: DosePalCard(
                          padding: const EdgeInsets.all(DosePalSpacing.xl),
                          child: Form(
                            key: _formKey,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                TextFormField(
                                  controller: _nameCtrl,
                                  validator: Validators.requiredName,
                                  decoration: const InputDecoration(
                                    labelText: 'Full name',
                                  ),
                                ),
                                const SizedBox(height: DosePalSpacing.md),
                                if (profile.dateOfBirthIso == null) ...[
                                  DropdownButtonFormField<String>(
                                    initialValue: _ageRange,
                                    decoration: const InputDecoration(
                                      labelText: 'Age range',
                                    ),
                                    items: AppStrings.ageRanges
                                        .map(
                                          (r) => DropdownMenuItem(
                                            value: r,
                                            child: Text(r),
                                          ),
                                        )
                                        .toList(),
                                    onChanged: (v) {
                                      if (v != null) {
                                        setState(() => _ageRange = v);
                                      }
                                    },
                                  ),
                                  const SizedBox(height: DosePalSpacing.md),
                                ],
                                DropdownButtonFormField<String>(
                                  initialValue: _language,
                                  decoration: const InputDecoration(
                                    labelText: 'Preferred language',
                                  ),
                                  items: AppStrings.supportedLanguages
                                      .map(
                                        (l) => DropdownMenuItem(
                                          value: l.code,
                                          child: Text(
                                            '${l.label} (${l.nativeLabel})',
                                          ),
                                        ),
                                      )
                                      .toList(),
                                  onChanged: (v) {
                                    if (v != null) {
                                      setState(() => _language = v);
                                    }
                                  },
                                ),
                                const SizedBox(height: DosePalSpacing.md),
                                Builder(
                                  builder: (context) {
                                    final options =
                                        AppStrings.timezoneOptionsIncluding(
                                      _timezone,
                                    );
                                    final selectedTz =
                                        options.contains(_timezone)
                                            ? _timezone
                                            : TimezoneHelper.currentTimezoneId;
                                    return DropdownButtonFormField<String>(
                                      key: ValueKey('edit_tz_$selectedTz'),
                                      initialValue: options.contains(selectedTz)
                                          ? selectedTz
                                          : options.first,
                                      decoration: const InputDecoration(
                                        labelText: 'Time zone',
                                      ),
                                      items: options
                                          .map(
                                            (tz) => DropdownMenuItem(
                                              value: tz,
                                              child: Text(tz),
                                            ),
                                          )
                                          .toList(),
                                      onChanged: (v) {
                                        if (v != null) {
                                          setState(() => _timezone = v);
                                        }
                                      },
                                    );
                                  },
                                ),
                                const SizedBox(height: DosePalSpacing.md),
                                TextFormField(
                                  controller: _emergencyNameCtrl,
                                  decoration: const InputDecoration(
                                    labelText: 'Emergency contact name (optional)',
                                  ),
                                ),
                                const SizedBox(height: DosePalSpacing.md),
                                TextFormField(
                                  controller: _emergencyPhoneCtrl,
                                  keyboardType: TextInputType.phone,
                                  validator: Validators.optionalPhone,
                                  decoration: const InputDecoration(
                                    labelText: 'Emergency contact phone (optional)',
                                  ),
                                ),
                                const SizedBox(height: DosePalSpacing.md),
                                TextFormField(
                                  controller: _providerCtrl,
                                  decoration: const InputDecoration(
                                    labelText: 'Healthcare provider (optional)',
                                  ),
                                ),
                                const SizedBox(height: DosePalSpacing.md),
                                TextFormField(
                                  controller: _pharmacyCtrl,
                                  decoration: const InputDecoration(
                                    labelText: 'Pharmacy details (optional)',
                                  ),
                                ),
                                const SizedBox(height: DosePalSpacing.xl),
                                FilledButton(
                                  onPressed:
                                      _saving ? null : () => _save(profile),
                                  child: Text(_saving ? 'Saving...' : 'Save Changes'),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
