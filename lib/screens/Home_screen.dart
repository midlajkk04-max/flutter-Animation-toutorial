import 'package:animation_project/until/coustom_page_route.dart';
import 'package:flutter/material.dart';
import '../widgets/menu_card.dart';
import 'explicit_animation_screen.dart';
import 'fade_slide_scale_rotation_screen.dart';
import 'gesture_physics_animation_screen.dart';
import 'hero_animation_screen.dart';
import 'implicit_animation_screen.dart';
import 'staggered_animation_screen.dart';
import 'transform_animation_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void openPage(BuildContext context, Widget page) {
    Navigator.push(
      context,
      CustomPageRoute.slide(page),
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = [
      MenuCard(
        title: 'Implicit Animations',
        subtitle: 'AnimatedContainer, AnimatedOpacity, AnimatedSwitcher',
        icon: Icons.auto_awesome,
        onTap: () => openPage(context, const ImplicitAnimationScreen()),
      ),
      MenuCard(
        title: 'Explicit Animations',
        subtitle: 'AnimationController, Tween, AnimatedBuilder',
        icon: Icons.play_circle_fill,
        onTap: () => openPage(context, const ExplicitAnimationScreen()),
      ),
      MenuCard(
        title: 'Transform Animations',
        subtitle: 'Scale, Rotate, Translate, Matrix4',
        icon: Icons.transform,
        onTap: () => openPage(context, const TransformAnimationScreen()),
      ),
      MenuCard(
        title: 'Fade, Slide, Scale, Rotation',
        subtitle: 'FadeTransition, SlideTransition, ScaleTransition',
        icon: Icons.animation,
        onTap: () => openPage(context, const FadeSlideScaleRotationScreen()),
      ),
      MenuCard(
        title: 'Hero Animation',
        subtitle: 'Image/Card transition using same tag',
        icon: Icons.image,
        onTap: () => openPage(context, const HeroAnimationScreen()),
      ),
      MenuCard(
        title: 'Staggered Animation',
        subtitle: 'Interval, Multiple Tween, Single Controller',
        icon: Icons.view_timeline,
        onTap: () => openPage(context, const StaggeredAnimationScreen()),
      ),
      MenuCard(
        title: 'Gesture + Physics Animation',
        subtitle: 'Tap, Long Press, Drag, Spring feel',
        icon: Icons.touch_app,
        onTap: () => openPage(context, const GesturePhysicsAnimationScreen()),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Animation Lab'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 12),
        children: items,
      ),
    );
  }
}