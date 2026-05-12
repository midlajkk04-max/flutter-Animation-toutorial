import 'package:flutter/material.dart';

class FadeSlideScaleRotationScreen extends StatefulWidget {
  const FadeSlideScaleRotationScreen({super.key});

  @override
  State<FadeSlideScaleRotationScreen> createState() =>
      _FadeSlideScaleRotationScreenState();
}

class _FadeSlideScaleRotationScreenState
    extends State<FadeSlideScaleRotationScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> fadeAnimation;
  late Animation<Offset> slideAnimation;
  late Animation<double> scaleAnimation;
  late Animation<double> rotationAnimation;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );

    fadeAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(controller);

    slideAnimation = Tween<Offset>(
      begin: const Offset(-1, 0),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: controller,
        curve: Curves.easeInOut,
      ),
    );

    scaleAnimation = Tween<double>(
      begin: 0.5,
      end: 1.0,
    ).animate(controller);

    rotationAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(controller);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void play() {
    controller.forward();
  }

  void reverse() {
    controller.reverse();
  }

  void repeat() {
    controller.repeat(reverse: true);
  }

  void stop() {
    controller.stop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Fade Slide Scale Rotation'),
      ),
      body: Center(
        child: FadeTransition(
          opacity: fadeAnimation,
          child: SlideTransition(
            position: slideAnimation,
            child: ScaleTransition(
              scale: scaleAnimation,
              child: RotationTransition(
                turns: rotationAnimation,
                child: Container(
                  width: 170,
                  height: 170,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.orange,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: const Icon(
                    Icons.star,
                    color: Colors.white,
                    size: 70,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: Wrap(
          spacing: 12,
          alignment: WrapAlignment.center,
          children: [
            ElevatedButton(onPressed: play, child: const Text('Play')),
            ElevatedButton(onPressed: reverse, child: const Text('Reverse')),
            ElevatedButton(onPressed: repeat, child: const Text('Repeat')),
            ElevatedButton(onPressed: stop, child: const Text('Stop')),
          ],
        ),
      ),
    );
  }
}