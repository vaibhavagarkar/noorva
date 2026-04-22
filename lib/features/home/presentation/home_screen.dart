import 'package:flutter/material.dart';

import '../../../core/widgets/noorva_guide_figure.dart';
import '../../../core/widgets/noorva_message_bubble.dart';
import '../../../core/widgets/noorva_priority_card.dart';
import '../../../core/widgets/noorva_prompt_panel.dart';
import '../../../core/widgets/noorva_screen_frame.dart';
import '../../../core/widgets/noorva_top_bar.dart';
import '../../guide/presentation/guide_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _showGuide = false;

  void _openGuide() {
    setState(() {
      _showGuide = true;
    });
  }

  void _goHome() {
    setState(() {
      _showGuide = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return NoorvaScreenFrame(
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 550),
        switchInCurve: Curves.easeOutCubic,
        switchOutCurve: Curves.easeInCubic,
        transitionBuilder: (child, animation) {
          final slide = Tween<Offset>(
            begin: const Offset(0.08, 0),
            end: Offset.zero,
          ).animate(animation);

          return FadeTransition(
            opacity: animation,
            child: SlideTransition(position: slide, child: child),
          );
        },
        child: _showGuide
            ? GuideScreen(key: const ValueKey('guide'), onBackHome: _goHome)
            : _HomeContent(
                key: const ValueKey('home'),
                onOpenGuide: _openGuide,
              ),
      ),
    );
  }
}

class _HomeContent extends StatelessWidget {
  const _HomeContent({super.key, required this.onOpenGuide});

  final VoidCallback onOpenGuide;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final height = constraints.maxHeight;
        final bubbleWidth = width * 0.62;
        final figureHeight = height * 0.60;

        return Padding(
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 14),
          child: Stack(
            children: [
              Column(
                children: [
                  NoorvaTopBar.home(onNotificationsTap: () {}),
                  const SizedBox(height: 34),
                  NoorvaMessageBubble(
                    title: 'Hey Rakesh',
                    message:
                        'You need to look into your weekend marathon training plan',
                    maxWidth: bubbleWidth,
                    alignment: Alignment.center,
                  ),
                ],
              ),
              Positioned(
                right: width * 0.32,
                top: height * 0.285,
                child: _ThoughtBubbles(size: width > 400 ? 18 : 14),
              ),
              Positioned(
                right: -width * 0.01,
                bottom: height * 0.08,
                child: NoorvaGuideFigure(
                  alignment: Alignment.bottomRight,
                  height: figureHeight * 1.04,
                ),
              ),
              Positioned(
                left: 6,
                right: 6,
                bottom: height * 0.19,
                child: const NoorvaPriorityCard(
                  title: 'Help me plan my weekend marathon',
                  body:
                      'A wise choice\u2014preparation shapes endurance. Let us structure your weekend with care.',
                ),
              ),
              Positioned(
                left: 6,
                right: 6,
                bottom: 0,
                child: NoorvaPromptPanel(
                  showGuideChip: true,
                  onGuideTap: onOpenGuide,
                ),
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
        _Bubble(size: size * 1.55),
        SizedBox(height: size * 0.85),
        _Bubble(size: size * 1.02),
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
