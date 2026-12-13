import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/theme/app_theme_extensions.dart';

/// Shimmer skeleton placeholder list shown during the initial 5-second fetch,
/// matching Wireframe 2 (Loading State) in both Light and Dark themes.
class NoticeSkeletonList extends StatelessWidget {
  const NoticeSkeletonList({super.key, this.itemCount = 6});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final semanticColors = context.semanticColors;

    return Shimmer.fromColors(
      key: const ValueKey<String>('notice_skeleton_list'),
      baseColor: semanticColors.shimmerBase,
      highlightColor: semanticColors.shimmerHighlight,
      child: ListView.separated(
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.symmetric(
          horizontal: spacing.lg,
          vertical: spacing.md,
        ),
        itemCount: itemCount,
        separatorBuilder: (_, _) => SizedBox(height: spacing.md),
        itemBuilder: (context, index) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Container(
                width: spacing.iconBoxSize + spacing.sm,
                height: spacing.iconBoxSize + spacing.sm,
                decoration: BoxDecoration(
                  color: semanticColors.shimmerBase,
                  borderRadius: BorderRadius.circular(spacing.radiusMd),
                ),
              ),
              SizedBox(width: spacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Container(
                      height: spacing.md + 2,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: semanticColors.shimmerBase,
                        borderRadius: BorderRadius.circular(spacing.radiusSm),
                      ),
                    ),
                    SizedBox(height: spacing.sm),
                    FractionallySizedBox(
                      widthFactor: index.isEven ? 0.62 : 0.48,
                      child: Container(
                        height: spacing.md,
                        decoration: BoxDecoration(
                          color: semanticColors.shimmerBase,
                          borderRadius: BorderRadius.circular(spacing.radiusSm),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
