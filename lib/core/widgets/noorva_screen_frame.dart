import 'package:flutter/material.dart';

class NoorvaScreenFrame extends StatelessWidget {
  const NoorvaScreenFrame({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth.clamp(320.0, 520.0);
            return Center(
              child: SizedBox(width: width, child: child),
            );
          },
        ),
      ),
    );
  }
}
