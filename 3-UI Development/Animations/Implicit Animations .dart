import 'package:flutter/material.dart';


// Implicit Animations :-


// Implicit Animations Automatically Animate Property Changes.
//
// For Example :-
// Changing Width, Height, Color, Padding Or Alignment.
//
// Flutter Handles The Animation For Us.
//
//
// IMPORTANT IMPLICIT ANIMATION WIDGETS :-
//
// AnimatedContainer
// AnimatedOpacity
// AnimatedPadding
// AnimatedAlign
// AnimatedPositioned
// AnimatedDefaultTextStyle
// AnimatedSwitcher
//
//


// 1. ANIMATED CONTAINER :-


// AnimatedContainer Animates Changes In Its Properties.
//
// We Can Animate Width, Height, Color, Padding,
// Margin, Decoration And More.

AnimatedContainer(
  duration: const Duration(seconds: 1),

  width: 200,
  height: 200,

  decoration: BoxDecoration(
    color: Colors.blue,
    borderRadius: BorderRadius.circular(20),
  ),
);


// IMPORTANT PROPERTIES :-
//
// duration -> How Long The Animation Takes.
// curve    -> Controls The Animation Speed.
// width    -> Animates Width Changes.
// height   -> Animates Height Changes.
// color    -> Animates Color Changes.


// 2. PRACTICAL ANIMATED CONTAINER EXAMPLE :-


class ContainerAnimation extends StatefulWidget {
  const ContainerAnimation({super.key});

  @override
  State<ContainerAnimation> createState() =>
      _ContainerAnimationState();
}

class _ContainerAnimationState extends State<ContainerAnimation> {

  // Store The Current Container State.
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Implicit Animation'),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // Animate Container Properties.
            AnimatedContainer(
              duration: const Duration(milliseconds: 500),
              curve: Curves.easeInOut,

              width: isExpanded ? 250 : 120,
              height: isExpanded ? 250 : 120,

              decoration: BoxDecoration(
                color: isExpanded ? Colors.green : Colors.blue,
                borderRadius: BorderRadius.circular(
                  isExpanded ? 30 : 10,
                ),
              ),
            ),

            const SizedBox(height: 30),

            // Change The Container State.
            ElevatedButton(
              onPressed: () {
                setState(() {
                  isExpanded = !isExpanded;
                });
              },
              child: const Text('Animate'),
            ),
          ],
        ),
      ),
    );
  }
}


// 3. ANIMATED OPACITY :-


// AnimatedOpacity Changes The Transparency Of A Widget.
//
// Opacity 1.0 -> Fully Visible.
// Opacity 0.0 -> Completely Invisible.

AnimatedOpacity(
  duration: const Duration(seconds: 1),
  opacity: 0.5,

  child: Container(
    width: 100,
    height: 100,
    color: Colors.red,
  ),
);


// 4. ANIMATED PADDING :-


// AnimatedPadding Animates Changes In Padding.

AnimatedPadding(
  duration: const Duration(milliseconds: 500),
  padding: const EdgeInsets.all(30),

  child: const Text('Hello Flutter'),
);


// 5. ANIMATED ALIGN :-


// AnimatedAlign Moves A Widget To A New Alignment.

AnimatedAlign(
  duration: const Duration(seconds: 1),
  alignment: Alignment.centerRight,

  child: const Icon(
    Icons.star,
    size: 50,
  ),
);


// 6. ANIMATED DEFAULT TEXT STYLE :-


// AnimatedDefaultTextStyle Animates Text Style Changes.

AnimatedDefaultTextStyle(
  duration: const Duration(milliseconds: 500),

  style: const TextStyle(
    fontSize: 25,
    color: Colors.blue,
    fontWeight: FontWeight.bold,
  ),

  child: const Text('Flutter Developer'),
);


// 7. ANIMATED SWITCHER :-


// AnimatedSwitcher Animates When Its Child Widget Changes.
//
// It Is Useful For Changing Text, Icons Or Other Widgets.
//
// Always Give Different Keys To Children When Needed
// So Flutter Can Recognize That The Widget Has Changed.

AnimatedSwitcher(
  duration: const Duration(milliseconds: 500),

  child: const Text(
    'Hello',
    key: ValueKey('hello'),
  ),
);


// 8. ANIMATION CURVES :-


// Curves Control How An Animation Changes Over Time.
//
// COMMON CURVES :-
//
// Curves.linear       -> Constant Speed.
// Curves.easeIn       -> Starts Slowly.
// Curves.easeOut      -> Ends Slowly.
// Curves.easeInOut    -> Starts And Ends Slowly.
// Curves.bounceOut    -> Bouncing Effect.
// Curves.elasticOut   -> Spring-Like Effect.


// EXAMPLE :-

AnimatedContainer(
  duration: const Duration(seconds: 1),
  curve: Curves.bounceOut,

  width: 200,
  height: 200,
  color: Colors.orange,
);


// 9. IMPORTANT NOTES :-
//
// 1. Implicit Animations Start When Their Properties Change.
// 2. Use setState() To Update The Widget Properties.
// 3. Use duration To Control Animation Time.
// 4. Use curve To Control Animation Behaviour.
// 5. Flutter Automatically Handles The Animation.
// 6. Use Explicit Animations When You Need More Control.
//
//
// SIMPLE RULE :-
//
// Change A Widget Property And Flutter Animates It Automatically.
// Use Implicit Animations For Simple And Common UI Animations.
