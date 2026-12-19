import 'package:material_ui/material_ui.dart';

import '../../../../design_system/tokens/app_colors.dart';
import '../../../../design_system/tokens/app_sizes.dart';
import '../../../../design_system/typography/app_typography.dart';
import '../models/subject_item.dart';
import 'subject_icon_tile.dart';
import 'subject_percent_pill.dart';
import 'subject_progress_bar.dart';

// TODO(design-system): confirm 18px subject card radius in AppRadius
const BorderRadius _cardRadius = BorderRadius.all(Radius.circular(18));

// Figma "06 · Subjects" card-relative geometry (350x70).
const double subjectCardHeight = 70;
const double _tileCenterX = 32.17;
const double _tileCenterY = 41.9;
const double _tileLeft = _tileCenterX - (subjectIconTileSize / 2);
const double _tileTop = _tileCenterY - (subjectIconTileSize / 2);
const double _textLeft = 73;
const double _textRightClearance = 102;
const double _titleTop = 9;
const double _subtitleTop = 34;
const double _progressTop = 55;
const double _pillLeft = 254;
const double _pillHeight = 28;
const double _pillTop = (subjectCardHeight - _pillHeight) / 2;
const double _chevronCenterX = 326;
const double _chevronBoxSize = AppSizes.icon20;
const double _chevronLeft = _chevronCenterX - (_chevronBoxSize / 2);
const double _chevronTop = (subjectCardHeight - _chevronBoxSize) / 2;

/// Subject row card matching Figma "06 · Subjects" (350x70, r18).
class SubjectCard extends StatelessWidget {
  const SubjectCard({
    super.key,
    required this.item,
    required this.title,
    required this.subtitle,
    this.onTap,
    this.tileKey,
    this.titleKey,
    this.subtitleKey,
    this.progressTrackKey,
    this.progressFillKey,
    this.percentPillKey,
  });

  final SubjectItem item;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;
  final Key? tileKey;
  final Key? titleKey;
  final Key? subtitleKey;
  final Key? progressTrackKey;
  final Key? progressFillKey;
  final Key? percentPillKey;

  @override
  Widget build(BuildContext context) {
    final titleStyle = item.isMalayalamScript
        ? AppTypography.malayalamBody
        : AppTypography.headingCard;
    final subtitleStyle = AppTypography.labelMetadata.copyWith(
      color: AppColors.textSecondary,
    );

    return Semantics(
      button: true,
      enabled: onTap != null,
      excludeSemantics: true,
      label: '$title, $subtitle, ${item.percent}%',
      child: Material(
        color: item.cardColor,
        borderRadius: _cardRadius,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          borderRadius: _cardRadius,
          child: SizedBox(
            height: subjectCardHeight,
            width: double.infinity,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  left: _tileLeft,
                  top: _tileTop,
                  child: SubjectIconTile(
                    tileKey: tileKey,
                    assetPath: item.iconAsset,
                  ),
                ),
                Positioned(
                  left: _textLeft,
                  right: _textRightClearance,
                  top: _titleTop,
                  child: Text(
                    title,
                    key: titleKey,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: titleStyle,
                  ),
                ),
                Positioned(
                  left: _textLeft,
                  right: _textRightClearance,
                  top: _subtitleTop,
                  child: Text(
                    subtitle,
                    key: subtitleKey,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: subtitleStyle,
                  ),
                ),
                Positioned(
                  left: _textLeft,
                  top: _progressTop,
                  child: SubjectProgressBar(
                    percent: item.percent,
                    trackKey: progressTrackKey,
                    fillKey: progressFillKey,
                  ),
                ),
                Positioned(
                  left: _pillLeft,
                  top: _pillTop,
                  child: SubjectPercentPill(
                    key: percentPillKey,
                    percent: item.percent,
                  ),
                ),
                const Positioned(
                  left: _chevronLeft,
                  top: _chevronTop,
                  child: ExcludeSemantics(
                    child: SizedBox(
                      width: _chevronBoxSize,
                      height: _chevronBoxSize,
                      // TODO(design-system): confirm chevron color (#1D305B vs AppColors.textBrand #102450)
                      child: Icon(
                        Icons.chevron_right,
                        size: AppSizes.icon20,
                        color: AppColors.textBrand,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
