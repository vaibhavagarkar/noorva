import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../constants/app_assets.dart';
import '../theme/app_colors.dart';

class NoorvaPromptPanel extends StatelessWidget {
  const NoorvaPromptPanel({
    super.key,
    this.showGuideChip = false,
    this.onGuideTap,
  });

  final bool showGuideChip;
  final VoidCallback? onGuideTap;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isCompact = constraints.maxWidth < 340;
        final actionSize = isCompact ? 52.0 : 56.0;
        final gap = isCompact ? 10.0 : 14.0;

        return Container(
          padding: const EdgeInsets.fromLTRB(18, 20, 18, 18),
          decoration: BoxDecoration(
            color: AppColors.panel,
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: AppColors.border, width: 0.8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Ask Noorva Anything',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.textMuted,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  _ActionCircle(
                    assetPath: AppAssets.galleryIcon,
                    size: actionSize,
                  ),
                  if (showGuideChip) ...[
                    SizedBox(width: isCompact ? 10 : 16),
                    Expanded(
                      child: GestureDetector(
                        onTap: onGuideTap,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: isCompact ? 12 : 18,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.chip,
                            borderRadius: BorderRadius.circular(22),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.lightbulb_outline_rounded,
                                color: AppColors.textPrimary,
                                size: isCompact ? 18 : 20,
                              ),
                              SizedBox(width: isCompact ? 8 : 10),
                              Flexible(
                                child: Text(
                                  'Guide',
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: AppColors.textPrimary,
                                    fontWeight: FontWeight.w600,
                                    fontSize: isCompact ? 15 : 16,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 4),
                              Icon(
                                Icons.keyboard_arrow_down_rounded,
                                color: AppColors.textPrimary,
                                size: isCompact ? 22 : 24,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ] else
                    const Spacer(),
                  SizedBox(width: gap),
                  _ActionCircle(
                    assetPath: AppAssets.micIcon,
                    size: actionSize,
                  ),
                  SizedBox(width: gap),
                  _ActionCircle(
                    assetPath: AppAssets.waveformIcon,
                    size: actionSize,
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _ActionCircle extends StatelessWidget {
  const _ActionCircle({
    this.icon,
    this.assetPath,
    required this.size,
  }) : assert(icon != null || assetPath != null);

  final IconData? icon;
  final String? assetPath;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        color: AppColors.chip,
        shape: BoxShape.circle,
      ),
      child: Center(
        child: assetPath != null
            ? SvgPicture.asset(
                assetPath!,
                width: size * 0.72,
                height: size * 0.72,
              )
            : Icon(
                icon,
                color: AppColors.textPrimary,
                size: size * 0.46,
              ),
      ),
    );
  }
}
