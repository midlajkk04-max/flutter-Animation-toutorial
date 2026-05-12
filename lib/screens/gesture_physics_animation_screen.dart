import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';

class GesturePhysicsAnimationScreen extends StatefulWidget {
  const GesturePhysicsAnimationScreen({super.key});

  @override
  State<GesturePhysicsAnimationScreen> createState() =>
      _GesturePhysicsAnimationScreenState();
}

class _GesturePhysicsAnimationScreenState
    extends State<GesturePhysicsAnimationScreen>
    with SingleTickerProviderStateMixin {
  Offset dragPosition = Offset.zero;
  bool isTapped = false;
  bool isLongPressed = false;

  late AnimationController springController;
  late Animation<double> springAnimation;

  @override
  void initState() {
    super.initState();

    springController = AnimationController.unbounded(
      vsync: this,
    );

    springAnimation = springController;
  }

  @override
  void dispose() {
    springController.dispose();
    super.dispose();
  }

  void startSpringAnimation() {
    final spring = SpringDescription.withDampingRatio(
      mass: 1,
      stiffness: 120,
      ratio: 0.5,
    );

    final simulation = SpringSimulation(
      spring,
      0,
      180,
      0,
    );

    springController.animateWith(simulation);
  }

  void resetSpring() {
    springController.value = 0;
  }

  @override
  Widget build(BuildContext context) {
    final double size = isLongPressed
        ? 180
        : isTapped
            ? 150
            : 120;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Gesture + Physics Animation'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Tap, Long Press, Drag this box',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 40),

          Center(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  isTapped = !isTapped;
                });
              },
              onLongPress: () {
                setState(() {
                  isLongPressed = true;
                });
              },
              onLongPressUp: () {
                setState(() {
                  isLongPressed = false;
                });
              },
              onPanUpdate: (details) {
                setState(() {
                  dragPosition += details.delta;
                });
              },
              onPanEnd: (details) {
                setState(() {
                  dragPosition = Offset.zero;
                });
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 400),
                curve: Curves.elasticOut,
                transform: Matrix4.translationValues(
                  dragPosition.dx,
                  dragPosition.dy,
                  0,
                ),
                width: size,
                height: size,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isLongPressed
                      ? Colors.orange
                      : isTapped
                          ? Colors.pink
                          : Colors.deepPurple,
                  borderRadius: BorderRadius.circular(isTapped ? 50 : 24),
                ),
                child: const Text(
                  'Touch Me',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 70),

          AnimatedBuilder(
            animation: springAnimation,
            child: Container(
              width: 90,
              height: 90,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                'Spring',
                style: TextStyle(color: Colors.white),
              ),
            ),
            builder: (context, child) {
              return Transform.translate(
                offset: Offset(springAnimation.value, 0),
                child: child,
              );
            },
          ),

          const SizedBox(height: 30),

          Wrap(
            spacing: 12,
            alignment: WrapAlignment.center,
            children: [
              ElevatedButton(
                onPressed: startSpringAnimation,
                child: const Text('Spring Animation'),
              ),
              ElevatedButton(
                onPressed: resetSpring,
                child: const Text('Reset Spring'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}