import 'package:flutter/material.dart';

import '../constants/app_assets.dart';

class NoorvaGuideFigure extends StatelessWidget {
  const NoorvaGuideFigure({
    super.key,
    this.alignment = Alignment.bottomCenter,
    required this.height,
  });

  final Alignment alignment;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignment,
      child: Image.asset(
        AppAssets.guideCharacter,
        height: height,
        fit: BoxFit.fitHeight,
        filterQuality: FilterQuality.high,
        errorBuilder: (context, error, stackTrace) {
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
