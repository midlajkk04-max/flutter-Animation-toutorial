import 'package:flutter/material.dart';

class TransformAnimationScreen extends StatefulWidget {
  const TransformAnimationScreen({super.key});

  @override
  State<TransformAnimationScreen> createState() =>
      _TransformAnimationScreenState();
}

class _TransformAnimationScreenState extends State<TransformAnimationScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> scaleAnimation;
  late Animation<double> rotateAnimation;
  late Animation<double> moveAnimation;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.5,
    ).animate(controller);

    rotateAnimation = Tween<double>(
      begin: 0,
      end: 6.28,
    ).animate(controller);

    moveAnimation = Tween<double>(
      begin: 0,
      end: 120,
    ).animate(
      CurvedAnimation(
        parent: controller,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void play() {
    controller.repeat(reverse: true);
  }

  void stop() {
    controller.stop();
  }

  void reset() {
    controller.reset();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Transform Animations'),
      ),
      body: Center(
        child: AnimatedBuilder(
          animation: controller,
          child: Container(
            width: 120,
            height: 120,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.deepPurple,
              borderRadius: BorderRadius.circular(24),
            ),
            child: const Text(
              'Box',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
              ),
            ),
          ),
          builder: (context, child) {
            return Transform(
              transform: Matrix4.identity()
                ..translate(moveAnimation.value)
                ..rotateZ(rotateAnimation.value)
                ..scale(scaleAnimation.value),
              alignment: Alignment.center,
              child: child,
            );
          },
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: Wrap(
          spacing: 12,
          alignment: WrapAlignment.center,
          children: [
            ElevatedButton(onPressed: play, child: const Text('Play')),
            ElevatedButton(onPressed: stop, child: const Text('Stop')),
            ElevatedButton(onPressed: reset, child: const Text('Reset')),
          ],
        ),
      ),
    );
  }
}