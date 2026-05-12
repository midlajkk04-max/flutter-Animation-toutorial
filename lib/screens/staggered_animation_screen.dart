import 'package:flutter/material.dart';

class StaggeredAnimationScreen extends StatefulWidget {
  const StaggeredAnimationScreen({super.key});

  @override
  State<StaggeredAnimationScreen> createState() =>
      _StaggeredAnimationScreenState();
}

class _StaggeredAnimationScreenState extends State<StaggeredAnimationScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  late Animation<double> imageFade;
  late Animation<Offset> titleSlide;
  late Animation<double> priceScale;
  late Animation<double> buttonFade;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );

    imageFade = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(
      CurvedAnimation(
        parent: controller,
        curve: const Interval(
          0.0,
          0.3,
          curve: Curves.easeIn,
        ),
      ),
    );

    titleSlide = Tween<Offset>(
      begin: const Offset(0, 0.5),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: controller,
        curve: const Interval(
          0.3,
          0.6,
          curve: Curves.easeOut,
        ),
      ),
    );

    priceScale = Tween<double>(
      begin: 0.5,
      end: 1,
    ).animate(
      CurvedAnimation(
        parent: controller,
        curve: const Interval(
          0.6,
          0.8,
          curve: Curves.easeInOut,
        ),
      ),
    );

    buttonFade = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(
      CurvedAnimation(
        parent: controller,
        curve: const Interval(
          0.8,
          1.0,
          curve: Curves.easeIn,
        ),
      ),
    );

    controller.forward();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void restart() {
    controller.reset();
    controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Staggered Animation'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FadeTransition(
              opacity: imageFade,
              child: Container(
                width: 180,
                height: 180,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.orange,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: const Icon(
                  Icons.fastfood,
                  size: 80,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 24),
            SlideTransition(
              position: titleSlide,
              child: const Text(
                'Burger Animation',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 14),
            ScaleTransition(
              scale: priceScale,
              child: const Text(
                '₹120',
                style: TextStyle(
                  fontSize: 28,
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 24),
            FadeTransition(
              opacity: buttonFade,
              child: ElevatedButton.icon(
                onPressed: restart,
                icon: const Icon(Icons.refresh),
                label: const Text('Restart Animation'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}