// Tween & Curves :-


// Tween And Curves Are Used To Control Flutter Animations.

// Tween Defines The Starting And Ending Values Of An Animation.
// Curves Defines How An Animation Changes Over Time.

// We Mainly Use Them With AnimationController.


// UNDERSTANDING TWEEN :-


// Tween Means ( In Between ).

// It Defines The Start And End Values Of An Animation.
// Flutter Automatically Calculates The Values Between Them.

// SYNTAX :-


// Tween< double >(
//   begin: StartingValue,
//   end: EndingValue,
// );


// EXAMPLE :-


Tween<double>(
  begin: 0.0,
  end: 300.0,
);


// begin -> Starting Value.
// end   -> Ending Value.

// This Tween Changes A Value From 0.0 To 300.0.


// COMMON TWEEN TYPES :-


// Tween<double>  -> Decimal Values
// Tween<int>     -> Whole Numbers
// ColorTween     -> Color Values
// SizeTween      -> Size Values
// AlignmentTween -> Alignment Values


// UNDERSTANDING CURVES :-


// Curves Controls The Speed And Movement Style Of An Animation.

// Without Curves, Animation Moves At A Constant Speed.

// By Using Curves, We Can Make Animations Look More Natural.


// COMMON CURVES :-


// Curves.linear          -> Constant Speed
// Curves.ease            -> Smooth Start And End
// Curves.easeIn          -> Slow Start
// Curves.easeOut         -> Slow End
// Curves.easeInOut       -> Slow Start And End
// Curves.bounceIn        -> Bounce At Start
// Curves.bounceOut       -> Bounce At End
// Curves.elasticOut      -> Elastic Movement


// USING CURVES WITH ANIMATION :-


// CurvedAnimation(
//   parent: animationController,
//   curve: Curves.easeInOut,
// );


// CurvedAnimation Connects A Curve With An AnimationController.

// parent -> AnimationController.
// curve  -> Animation Movement Style.


// PRACTICAL EXAMPLE :-


// This Example Moves A Container From Left To Right
// Using Tween, CurvedAnimation And AnimationController.


import 'package:flutter/material.dart';

class TweenExample extends StatefulWidget {
  const TweenExample({super.key});

  @override
  State<TweenExample> createState() => _TweenExampleState();
}

class _TweenExampleState extends State<TweenExample>
    with SingleTickerProviderStateMixin {

  late AnimationController controller;

  late Animation<double> animation;

  @override
  void initState() {
    super.initState();

    // Creating AnimationController.

    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    // Applying Tween And Curves.

    animation = Tween<double>(
      begin: 0,
      end: 250,
    ).animate(
      CurvedAnimation(
        parent: controller,
        curve: Curves.easeInOut,
      ),
    );

    // Updating UI When Animation Value Changes.

    controller.addListener(() {
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tween & Curves'),
      ),

      body: Column(
        children: [

          const SizedBox(height: 50),

          // Animated Container.

          Transform.translate(
            offset: Offset(animation.value, 0),

            child: Container(
              height: 100,
              width: 100,
              color: Colors.blue,
            ),
          ),

          const SizedBox(height: 50),

          // Starting Animation.

          ElevatedButton(
            onPressed: () {
              controller.forward();
            },
            child: const Text('Start Animation'),
          ),

          // Reversing Animation.

          ElevatedButton(
            onPressed: () {
              controller.reverse();
            },
            child: const Text('Reverse Animation'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {

    // Always Dispose AnimationController.

    controller.dispose();

    super.dispose();
  }
}


// EXPLANATION OF THE CODE :-


// 1. AnimationController Controls The Animation Duration.

// 2. Tween Defines The Starting And Ending Positions.

// 3. CurvedAnimation Applies A Smooth Movement Curve.

// 4. animate() Connects Tween With CurvedAnimation.

// 5. animation.value Gives The Current Animated Value.

// 6. controller.forward() Starts The Animation.

// 7. controller.reverse() Plays The Animation Backward.

// 8. dispose() Releases AnimationController Resources.


// IMPORTANT VARIATIONS :-


// 1. USING DIFFERENT CURVES :-


// curve: Curves.bounceOut,

// This Makes The Animation Bounce At The End.


// 2. USING COLOR TWEEN :-


// ColorTween(
//   begin: Colors.red,
//   end: Colors.blue,
// );

// This Changes A Color From Red To Blue.


// 3. USING INT TWEEN :-


// IntTween(
//   begin: 0,
//   end: 100,
// );

// This Changes A Value From 0 To 100.


// 4. USING LINEAR CURVE :-


// curve: Curves.linear,

// This Makes The Animation Move At A Constant Speed.


// 5. USING REPEAT ANIMATION :-


// controller.repeat(reverse: true);

// This Repeats The Animation Forward And Backward.


// IMPORTANT DIFFERENCE :-


// Tween          -> Defines Start And End Values.
// Curves         -> Controls Animation Movement Style.
// AnimationController -> Controls Duration And Animation Progress.


// SIMPLE RULE :-


// Tween Defines WHAT Changes.
// Curves Defines HOW It Changes.
// AnimationController Controls WHEN It Changes.
