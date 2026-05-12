import 'package:flutter/material.dart';

class HeroDetailScreen extends StatelessWidget {
  final String tag;

  const HeroDetailScreen({
    super.key,
    required this.tag,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hero Details'),
      ),
      body: Center(
        child: Hero(
          tag: tag,
          child: Material(
            color: Colors.transparent,
            child: Container(
              width: 320,
              height: 320,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.deepPurple,
                borderRadius: BorderRadius.circular(40),
              ),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.flutter_dash,
                    size: 120,
                    color: Colors.white,
                  ),
                  SizedBox(height: 20),
                  Text(
                    'Hero Transition',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(20),
                    child: Text(
                      'Same tag use cheythath kond card smooth aayi next page il valuthayi varum.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}