import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/theme/spacing.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/errors/result.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../domain/entities/company.dart';
import '../providers/company_provider.dart';

class CompanyProfileForm extends ConsumerStatefulWidget {
  const CompanyProfileForm({super.key, required this.company});

  final Company company;

  @override
  ConsumerState<CompanyProfileForm> createState() => _CompanyProfileFormState();
}

class _CompanyProfileFormState extends ConsumerState<CompanyProfileForm> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _addressController;
  late final TextEditingController _npwpController;
  late final TextEditingController _phoneController;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.company.name);
    _addressController = TextEditingController(text: widget.company.address);
    _npwpController = TextEditingController(text: widget.company.npwp);
    _phoneController = TextEditingController(text: widget.company.phone);
  }

  @override
  void didUpdateWidget(CompanyProfileForm oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!_isSaving) {
      _syncControllers(widget.company);
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _addressController.dispose();
    _npwpController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _syncControllers(Company company) {
    _nameController.text = company.name;
    _addressController.text = company.address;
    _npwpController.text = company.npwp;
    _phoneController.text = company.phone;
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    setState(() => _isSaving = true);
    final result = await ref
        .read(companyProvider.notifier)
        .save(
          widget.company.copyWith(
            name: _nameController.text.trim(),
            address: _addressController.text.trim(),
            npwp: _npwpController.text.trim(),
            phone: _phoneController.text.trim(),
          ),
        );
    if (!mounted) {
      return;
    }
    setState(() => _isSaving = false);

    switch (result) {
      case Success():
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text(AppStrings.saved)));
      case Failure(:final error):
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(error.message)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                AppStrings.companyProfileTitle,
                style: theme.textTheme.titleMedium,
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                AppStrings.companyProfileSubtitle,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              AppTextField(
                controller: _nameController,
                label: AppStrings.companyNameLabel,
                textInputAction: TextInputAction.next,
                validator: (value) => Validators.required(
                  value,
                  message: AppStrings.fieldRequired,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              AppTextField(
                controller: _addressController,
                label: AppStrings.companyAddressLabel,
                maxLines: 3,
              ),
              const SizedBox(height: AppSpacing.md),
              AppTextField(
                controller: _npwpController,
                label: AppStrings.companyNpwpLabel,
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: AppSpacing.md),
              AppTextField(
                controller: _phoneController,
                label: AppStrings.companyPhoneLabel,
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: AppSpacing.lg),
              FilledButton.icon(
                onPressed: _isSaving ? null : _save,
                icon: _isSaving
                    ? const SizedBox.square(
                        dimension: AppSpacing.iconSm,
                        child: CircularProgressIndicator(
                          strokeWidth: AppSpacing.strokeThin,
                        ),
                      )
                    : const Icon(Icons.save_outlined),
                label: const Text(AppStrings.saveProfile),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
