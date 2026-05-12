import 'package:flutter/material.dart';

class ImplicitAnimationScreen extends StatefulWidget {
  const ImplicitAnimationScreen({super.key});

  @override
  State<ImplicitAnimationScreen> createState() =>
      _ImplicitAnimationScreenState();
}

class _ImplicitAnimationScreenState extends State<ImplicitAnimationScreen> {
  bool isChanged = false;
  bool showFirst = true;

  void toggleAnimation() {
    setState(() {
      isChanged = !isChanged;
      showFirst = !showFirst;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Implicit Animations'),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 600),
                curve: Curves.easeInOut,
                width: isChanged ? 220 : 130,
                height: isChanged ? 220 : 130,
                padding: EdgeInsets.all(isChanged ? 30 : 10),
                alignment: isChanged ? Alignment.bottomRight : Alignment.center,
                decoration: BoxDecoration(
                  color: isChanged ? Colors.deepPurple : Colors.orange,
                  borderRadius: BorderRadius.circular(isChanged ? 40 : 16),
                ),
                child: const Icon(
                  Icons.flutter_dash,
                  color: Colors.white,
                  size: 50,
                ),
              ),

              const SizedBox(height: 24),

              AnimatedOpacity(
                duration: const Duration(milliseconds: 600),
                opacity: isChanged ? 1.0 : 0.3,
                child: const Text(
                  'AnimatedOpacity Text',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 24),

              AnimatedPadding(
                duration: const Duration(milliseconds: 600),
                padding: EdgeInsets.all(isChanged ? 30 : 5),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  color: Colors.green,
                  child: const Text(
                    'AnimatedPadding',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              AnimatedSwitcher(
                duration: const Duration(milliseconds: 500),
                transitionBuilder: (child, animation) {
                  return ScaleTransition(
                    scale: animation,
                    child: FadeTransition(
                      opacity: animation,
                      child: child,
                    ),
                  );
                },
                child: Text(
                  showFirst ? 'Hello Animation' : 'Switched Widget',
                  key: ValueKey(showFirst),
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 24),

              AnimatedCrossFade(
                duration: const Duration(milliseconds: 600),
                firstChild: const Icon(
                  Icons.light_mode,
                  size: 70,
                  color: Colors.orange,
                ),
                secondChild: const Icon(
                  Icons.dark_mode,
                  size: 70,
                  color: Colors.deepPurple,
                ),
                crossFadeState: showFirst
                    ? CrossFadeState.showFirst
                    : CrossFadeState.showSecond,
              ),

              const SizedBox(height: 32),

              ElevatedButton(
                onPressed: toggleAnimation,
                child: const Text('Start Implicit Animation'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}