import 'package:flutter/material.dart';

import '../constants/app_assets.dart';
import '../theme/app_colors.dart';
import 'noorva_icon_button.dart';

class NoorvaTopBar extends StatelessWidget {
  const NoorvaTopBar({
    super.key,
    required this.leading,
    this.center,
    required this.trailing,
  });

  final Widget leading;
  final Widget? center;
  final Widget trailing;

  factory NoorvaTopBar.home({required VoidCallback onNotificationsTap}) {
    return NoorvaTopBar(
      leading: const NoorvaIconButton(
        assetPath: AppAssets.menuIcon,
        iconSize: 28,
      ),
      trailing: NoorvaIconButton(
        assetPath: AppAssets.notificationIcon,
        onTap: onNotificationsTap,
        iconSize: 28,
      ),
    );
  }

  factory NoorvaTopBar.guide({required VoidCallback onEditTap}) {
    return NoorvaTopBar(
      leading: const NoorvaIconButton(
        assetPath: AppAssets.menuIcon,
        iconSize: 28,
      ),
      center: Container(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.chip,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.lightbulb_outline_rounded,
              color: AppColors.textPrimary,
              size: 21,
            ),
            const SizedBox(width: 10),
            const Text(
              'Noorva Guide',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
      trailing: NoorvaIconButton(
        assetPath: AppAssets.editIcon,
        onTap: onEditTap,
        iconSize: 26,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        leading,
        Expanded(child: Center(child: center ?? const SizedBox.shrink())),
        trailing,
      ],
    );
  }
}
