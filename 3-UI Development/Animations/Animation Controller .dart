import 'package:flutter/material.dart';


// Animation Controller :-


// AnimationController Gives Us Full Control Over Animations.
//
// We Can Control When An Animation Starts, Stops,
// Repeats, Reverses Or Moves Forward.
//
// Unlike Implicit Animations, We Manage The Animation Manually.
//
//
// IMPORTANT CONCEPTS :-
//
// AnimationController -> Controls The Animation.
// Duration            -> Defines Animation Time.
// Animation<T>        -> Holds The Animated Value.
// Tween               -> Defines Start And End Values.
// CurvedAnimation     -> Controls Animation Speed.
// vsync               -> Helps Manage Animation Frames.
//
//


// 1. BASIC ANIMATION CONTROLLER :-


// AnimationController Must Be Created Inside A StatefulWidget.
//
// Use SingleTickerProviderStateMixin To Provide vsync.
//
// AnimationController Is Usually Created In initState().
// Always Dispose It In dispose().

class BasicAnimation extends StatefulWidget {
  const BasicAnimation({super.key});

  @override
  State<BasicAnimation> createState() => _BasicAnimationState();
}

class _BasicAnimationState extends State<BasicAnimation>
    with SingleTickerProviderStateMixin {

  late AnimationController controller;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // Display The Controller Value.
            AnimatedBuilder(
              animation: controller,
              builder: (context, child) {
                return Text(
                  controller.value.toStringAsFixed(2),
                  style: const TextStyle(fontSize: 30),
                );
              },
            ),

            const SizedBox(height: 20),

            // Start The Animation.
            ElevatedButton(
              onPressed: () {
                controller.forward();
              },
              child: const Text('Start Animation'),
            ),
          ],
        ),
      ),
    );
  }
}


// 2. ANIMATION CONTROLLER METHODS :-


// forward()  -> Runs Animation From Current Value To 1.0.
// reverse()  -> Runs Animation Back To 0.0.
// repeat()   -> Repeats Animation Continuously.
// reset()    -> Resets Animation To 0.0.
// stop()     -> Stops The Animation.
// dispose()  -> Releases Controller Resources.


// EXAMPLES :-
//
// controller.forward();
// controller.reverse();
// controller.repeat();
// controller.reset();
// controller.stop();


// 3. USING TWEEN :-


// AnimationController Normally Gives Values From 0.0 To 1.0.
//
// Tween Changes These Values Into A Range We Want.
//
// Example:
// begin: 0   -> Starting Value.
// end: 200   -> Ending Value.

class TweenAnimationExample extends StatefulWidget {
  const TweenAnimationExample({super.key});

  @override
  State<TweenAnimationExample> createState() =>
      _TweenAnimationExampleState();
}

class _TweenAnimationExampleState extends State<TweenAnimationExample>
    with SingleTickerProviderStateMixin {

  late AnimationController controller;
  late Animation<double> sizeAnimation;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    // Define The Starting And Ending Values.
    sizeAnimation = Tween<double>(
      begin: 50,
      end: 200,
    ).animate(controller);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // AnimatedBuilder Rebuilds When Animation Changes.
            AnimatedBuilder(
              animation: sizeAnimation,
              builder: (context, child) {
                return Container(
                  width: sizeAnimation.value,
                  height: sizeAnimation.value,
                  color: Colors.blue,
                );
              },
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                controller.forward(from: 0);
              },
              child: const Text('Animate Size'),
            ),
          ],
        ),
      ),
    );
  }
}


// 4. CURVED ANIMATION :-


// CurvedAnimation Controls How An Animation Changes Over Time.
//
// It Makes Animations Look More Natural.
//
// Common Curves :-
//
// Curves.linear       -> Constant Speed.
// Curves.easeIn       -> Starts Slowly.
// Curves.easeOut      -> Ends Slowly.
// Curves.easeInOut    -> Starts And Ends Slowly.
// Curves.bounceOut    -> Bouncing Effect.


// EXAMPLE :-

late Animation<double> curvedAnimation;

curvedAnimation = CurvedAnimation(
  parent: controller,
  curve: Curves.easeInOut,
);


// 5. REPEATING ANIMATION :-


// repeat() Runs The Animation Again And Again.
//
// reverse: true Makes It Move Forward And Backward.

controller.repeat(reverse: true);


// 6. ANIMATED BUILDER :-


// AnimatedBuilder Rebuilds A Widget When Animation Changes.
//
// It Helps Us Avoid Rebuilding Unnecessary Widgets.

AnimatedBuilder(
  animation: controller,
  builder: (context, child) {
    return Transform.rotate(
      angle: controller.value * 6.28,
      child: child,
    );
  },

  // This Widget Does Not Need To Rebuild Every Frame.
  child: const Icon(
    Icons.refresh,
    size: 60,
  ),
);


// 7. IMPORTANT CONTROLLER PROPERTIES :-
//
// duration -> Total Animation Time.
// reverseDuration -> Time Taken When Reversing.
// value -> Current Animation Value.
// isAnimating -> Checks If Animation Is Running.
// status -> Current Animation Status.
//
//
// ANIMATION STATUS :-
//
// AnimationStatus.dismissed -> At Starting Point.
// AnimationStatus.forward   -> Moving Forward.
// AnimationStatus.reverse   -> Moving Backward.
// AnimationStatus.completed -> At Ending Point.


// 8. IMPORTANT NOTES :-
//
// 1. AnimationController Is Used For Manual Animation Control.
// 2. Create It Inside initState().
// 3. Use SingleTickerProviderStateMixin For One Controller.
// 4. Use TickerProviderStateMixin When Managing Multiple Controllers.
// 5. Always Call dispose() To Release The Controller.
// 6. Use Tween To Define Animation Values.
// 7. Use CurvedAnimation To Make Movement More Natural.
// 8. Use AnimatedBuilder To Rebuild Animated Widgets Efficiently.
//
//
// SIMPLE RULE :-
//
// AnimationController Controls The Animation.
// Tween Defines The Values.
// AnimatedBuilder Updates The UI.
