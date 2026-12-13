import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../design_system/components/app_page_scaffold.dart';
import '../../../../design_system/theme/app_theme.dart';
import '../../../../design_system/tokens/app_colors.dart';
import '../../../../design_system/tokens/app_spacing.dart';
import '../../../authentication/presentation/controllers/auth_controller.dart';

class AccountDeletionScreen extends ConsumerStatefulWidget {
  const AccountDeletionScreen({super.key});

  @override
  ConsumerState<AccountDeletionScreen> createState() =>
      _AccountDeletionScreenState();
}

class _AccountDeletionScreenState extends ConsumerState<AccountDeletionScreen> {
  final TextEditingController _otpController = TextEditingController();
  bool _confirmed = false;
  late final String _idempotencyKey =
      'del-${DateTime.now().toUtc().millisecondsSinceEpoch}';

  @override
  void dispose() {
    _otpController.dispose();
    super.dispose();
  }

  Future<void> _onDelete() async {
    await ref
        .read(authControllerProvider.notifier)
        .submitAccountDeletion(
          reauthChallengeId: 'reauth-pending',
          reauthOtp: _otpController.text,
          idempotencyKey: _idempotencyKey,
        );
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authControllerProvider);
    final receipt = authState.deletionReceipt;

    return AppPageScaffold(
      title: 'Account Deletion Request',
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (receipt != null) ...[
              Text(
                receipt.retentionNotice ??
                    'Deletion request accepted (${receipt.receiptId}).',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ] else ...[
              Text(
                'Request permanent account deletion',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'Deleting your account revokes active sessions and queues removal of protected learning data per policy.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: AppSpacing.md),
              CheckboxListTile(
                value: _confirmed,
                onChanged: (value) =>
                    setState(() => _confirmed = value ?? false),
                title: const Text(
                  'I understand this action cannot be undone once processed.',
                ),
                controlAffinity: ListTileControlAffinity.leading,
              ),
              const SizedBox(height: AppSpacing.sm),
              TextField(
                controller: _otpController,
                keyboardType: TextInputType.number,
                maxLength: 6,
                decoration: const InputDecoration(
                  labelText: 'Reauthentication OTP',
                ),
              ),
              if (authState.errorMessage != null) ...[
                const SizedBox(height: AppSpacing.sm),
                Text(
                  authState.errorMessage!,
                  style: Theme.of(context).textTheme.bodyMedium
                      ?.copyWith(color: AppColors.error),
                ),
              ],
              const SizedBox(height: AppSpacing.lg),
              ElevatedButton(
                style: AppTheme.destructiveButtonStyle,
                onPressed: (!_confirmed || authState.isSubmitting)
                    ? null
                    : _onDelete,
                child: Text(
                  authState.isSubmitting
                      ? 'Submitting...'
                      : 'Submit Deletion Request',
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
