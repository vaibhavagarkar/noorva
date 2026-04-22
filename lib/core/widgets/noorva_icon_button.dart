import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../theme/app_colors.dart';

class NoorvaIconButton extends StatelessWidget {
  const NoorvaIconButton({
    super.key,
    this.icon,
    this.assetPath,
    this.onTap,
    this.buttonSize = 52,
    this.iconSize = 26,
  }) : assert(icon != null || assetPath != null);

  final IconData? icon;
  final String? assetPath;
  final VoidCallback? onTap;
  final double buttonSize;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: Ink(
          width: buttonSize,
          height: buttonSize,
          decoration: BoxDecoration(
            color: AppColors.panelElevated,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.border, width: 0.7),
          ),
          child: Center(
            child: assetPath != null
                ? SvgPicture.asset(assetPath!, width: iconSize, height: iconSize)
                : Icon(icon, color: AppColors.textPrimary, size: iconSize),
          ),
        ),
      ),
    );
  }
}
