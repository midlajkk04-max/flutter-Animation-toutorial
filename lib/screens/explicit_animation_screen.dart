import 'package:flutter/material.dart';

class ExplicitAnimationScreen extends StatefulWidget {
  const ExplicitAnimationScreen({super.key});

  @override
  State<ExplicitAnimationScreen> createState() =>
      _ExplicitAnimationScreenState();
}

class _ExplicitAnimationScreenState extends State<ExplicitAnimationScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> sizeAnimation;
  late Animation<Color?> colorAnimation;
  late Animation<BorderRadius?> radiusAnimation;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );

    sizeAnimation = Tween<double>(
      begin: 120,
      end: 230,
    ).animate(
      CurvedAnimation(
        parent: controller,
        curve: Curves.easeInOut,
      ),
    );

    colorAnimation = ColorTween(
      begin: Colors.blue,
      end: Colors.pink,
    ).animate(controller);

    radiusAnimation = BorderRadiusTween(
      begin: BorderRadius.circular(16),
      end: BorderRadius.circular(80),
    ).animate(controller);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void forward() => controller.forward();

  void reverse() => controller.reverse();

  void repeat() => controller.repeat(reverse: true);

  void stop() => controller.stop();

  void reset() => controller.reset();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Explicit Animation'),
      ),
      body: Center(
        child: AnimatedBuilder(
          animation: controller,
          child: const Icon(
            Icons.favorite,
            color: Colors.white,
            size: 60,
          ),
          builder: (context, child) {
            return Container(
              width: sizeAnimation.value,
              height: sizeAnimation.value,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: colorAnimation.value,
                borderRadius: radiusAnimation.value,
              ),
              child: child,
            );
          },
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: Wrap(
          spacing: 10,
          alignment: WrapAlignment.center,
          children: [
            ElevatedButton(onPressed: forward, child: const Text('forward')),
            ElevatedButton(onPressed: reverse, child: const Text('reverse')),
            ElevatedButton(onPressed: repeat, child: const Text('repeat')),
            ElevatedButton(onPressed: stop, child: const Text('stop')),
            ElevatedButton(onPressed: reset, child: const Text('reset')),
          ],
        ),
      ),
    );
  }
}