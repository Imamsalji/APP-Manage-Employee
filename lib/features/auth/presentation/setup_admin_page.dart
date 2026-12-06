import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/theme/spacing.dart';
import '../../../core/errors/result.dart';
import '../../../core/utils/error_message.dart';
import '../../../core/widgets/app_text_field.dart';
import 'providers/auth_providers.dart';

class SetupAdminPage extends ConsumerStatefulWidget {
  const SetupAdminPage({super.key});

  @override
  ConsumerState<SetupAdminPage> createState() => _SetupAdminPageState();
}

class _SetupAdminPageState extends ConsumerState<SetupAdminPage> {
  final _fullName = TextEditingController();
  final _username = TextEditingController();
  final _password = TextEditingController();
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _fullName.dispose();
    _username.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 460),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text('Setup Admin Awal', style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: AppSpacing.sm),
                  const Text('Buat akun admin pertama untuk mulai menggunakan aplikasi.'),
                  const SizedBox(height: AppSpacing.md),
                  AppTextField(controller: _fullName, label: 'Nama Lengkap'),
                  const SizedBox(height: AppSpacing.sm),
                  AppTextField(controller: _username, label: 'Username'),
                  const SizedBox(height: AppSpacing.sm),
                  AppTextField(controller: _password, label: 'PIN / Password', obscureText: true),
                  if (_error != null) ...[
                    const SizedBox(height: AppSpacing.sm),
                    Text(_error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
                  ],
                  const SizedBox(height: AppSpacing.md),
                  FilledButton(onPressed: _busy ? null : _submit, child: const Text('Buat Admin')),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _submit() async {
    setState(() { _busy = true; _error = null; });
    final result = await ref.read(createFirstAdminUseCaseProvider).execute(
      username: _username.text,
      fullName: _fullName.text,
      password: _password.text,
    );
    if (!mounted) return;
    setState(() { _busy = false; });
    switch (result) {
      case Success():
        ref.invalidate(hasAdminProvider);
        // auto login
        final login = await ref.read(loginUseCaseProvider).execute(username: _username.text, password: _password.text);
        if (!mounted) return;
        if (login case Success(:final value)) {
          ref.read(currentSessionProvider.notifier).setSession(value);
        }
      case Failure(:final error):
        setState(() { _error = userErrorMessage(error); });
    }
  }
}
