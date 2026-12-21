import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_spacing.dart';
import '../typography/app_typography.dart';
import 'app_icon_button.dart';

// TODO(design-system): promote 19/25 ExtraBold header name to AppTypography
final TextStyle _headerNameStyle = AppTypography.headingScreen.copyWith(
  fontSize: 19,
  height: 25 / 19,
  letterSpacing: 0,
  leadingDistribution: TextLeadingDistribution.even,
  color: AppColors.textPrimary,
);

/// Home screen top header row with student name, subtitle, bell, and avatar.
class AppHomeHeader extends StatelessWidget {
  const AppHomeHeader({
    super.key,
    required this.name,
    required this.subtitle,
    required this.bellSemanticsLabel,
    required this.avatarSemanticsLabel,
    required this.onBellTap,
    required this.onAvatarTap,
    this.nameKey,
    this.subtitleKey,
    this.bellKey,
    this.avatarKey,
  });

  final String name;
  final String subtitle;
  final String bellSemanticsLabel;
  final String avatarSemanticsLabel;
  final VoidCallback? onBellTap;
  final VoidCallback? onAvatarTap;
  final Key? nameKey;
  final Key? subtitleKey;
  final Key? bellKey;
  final Key? avatarKey;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(name, key: nameKey, style: _headerNameStyle),
              const SizedBox(height: AppSpacing.s2),
              Text(
                subtitle,
                key: subtitleKey,
                style: AppTypography.labelDefault.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: AppSpacing.s12),
        AppIconButton(
          key: bellKey,
          icon: Icons.notifications_none,
          semanticLabel: bellSemanticsLabel,
          onPressed: onBellTap,
        ),
        const SizedBox(width: AppSpacing.s8),
        AppIconButton(
          key: avatarKey,
          icon: Icons.person_outline,
          variant: AppIconButtonVariant.filled,
          semanticLabel: avatarSemanticsLabel,
          onPressed: onAvatarTap,
        ),
      ],
    );
  }
}
