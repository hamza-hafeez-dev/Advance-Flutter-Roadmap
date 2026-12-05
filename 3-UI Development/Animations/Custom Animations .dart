// Custom Animations :-


// Custom Animations Allow Us To Create Our Own Animations
// Using AnimationController, Tween And AnimatedBuilder.

// IMPORTANT CLASSES :-
//
// AnimationController -> Controls Animation.
// Tween              -> Defines Start And End Values.
// Animation          -> Provides Current Animated Value.
// AnimatedBuilder    -> Updates UI During Animation.


// PRACTICAL EXAMPLE :-


// This Example Changes Container Size And Color
// When We Press The Button.


import 'package:flutter/material.dart';

class CustomAnimation extends StatefulWidget {
  const CustomAnimation({super.key});

  @override
  State<CustomAnimation> createState() => _CustomAnimationState();
}

class _CustomAnimationState extends State<CustomAnimation>
    with SingleTickerProviderStateMixin {

  late AnimationController controller;
  late Animation<double> sizeAnimation;
  late Animation<Color?> colorAnimation;

  @override
  void initState() {
    super.initState();

    // Creating Animation Controller.

    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    // Defining Size Animation.

    sizeAnimation = Tween<double>(
      begin: 100,
      end: 200,
    ).animate(
      CurvedAnimation(
        parent: controller,
        curve: Curves.easeInOut,
      ),
    );

    // Defining Color Animation.

    colorAnimation = ColorTween(
      begin: Colors.blue,
      end: Colors.red,
    ).animate(controller);
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // Updating Container During Animation.

            AnimatedBuilder(
              animation: controller,
              builder: (context, child) {

                return Container(
                  height: sizeAnimation.value,
                  width: sizeAnimation.value,
                  color: colorAnimation.value,
                );
              },
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                controller.forward();
              },
              child: const Text('Start Animation'),
            ),

            ElevatedButton(
              onPressed: () {
                controller.reverse();
              },
              child: const Text('Reverse Animation'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}


// IMPORTANT METHODS :-
//
// forward()  -> Starts Animation.
// reverse()  -> Plays Animation Backward.
// repeat()   -> Repeats Animation.
// stop()     -> Stops Animation.
// reset()    -> Resets Animation.


// SIMPLE RULE :-
//
// AnimationController -> Controls Animation.
// Tween -> Defines Values.
// Curves -> Controls Movement Style.
// AnimatedBuilder -> Updates UI.
