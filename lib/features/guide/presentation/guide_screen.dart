import 'package:flutter/material.dart';

import '../../../core/widgets/noorva_guide_figure.dart';
import '../../../core/widgets/noorva_message_bubble.dart';
import '../../../core/widgets/noorva_prompt_panel.dart';
import '../../../core/widgets/noorva_top_bar.dart';

class GuideScreen extends StatelessWidget {
  const GuideScreen({super.key, required this.onBackHome});

  final VoidCallback onBackHome;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final height = constraints.maxHeight;

        return Padding(
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 14),
          child: Stack(
            children: [
              Column(
                children: [
                  NoorvaTopBar.guide(onEditTap: onBackHome),
                  const SizedBox(height: 36),
                  NoorvaMessageBubble(
                    message:
                        'I see you are ready for guidance. I will walk with you from here. What should we plan out first?',
                    maxWidth: width * 0.72,
                    alignment: Alignment.center,
                  ),
                ],
              ),
              Positioned(
                right: width * 0.245,
                top: height * 0.255,
                child: _ThoughtBubbles(size: width > 400 ? 18 : 14),
              ),
              Positioned(
                right: -width * 0.01,
                bottom: height * 0.10,
                child: NoorvaGuideFigure(
                  alignment: Alignment.bottomRight,
                  height: height * 0.60,
                ),
              ),
              Positioned(
                left: 6,
                right: 6,
                bottom: 0,
                child: NoorvaPromptPanel(onGuideTap: onBackHome),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _ThoughtBubbles extends StatelessWidget {
  const _ThoughtBubbles({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _Bubble(size: size * 1.58),
        SizedBox(height: size * 0.8),
        _Bubble(size: size * 1.04),
      ],
    );
  }
}

class _Bubble extends StatelessWidget {
  const _Bubble({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            Colors.white.withValues(alpha: 0.18),
            const Color(0xFF2E3138).withValues(alpha: 0.72),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.white.withValues(alpha: 0.12),
            blurRadius: size * 0.35,
            spreadRadius: 0.4,
          ),
        ],
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.26),
          width: 0.8,
        ),
      ),
    );
  }
}
