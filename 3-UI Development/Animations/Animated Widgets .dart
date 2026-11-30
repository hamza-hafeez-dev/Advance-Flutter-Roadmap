import 'package:flutter/material.dart';


// Animated Widgets :-


// Flutter Provides Different Widgets To Create Animations.
//
// These Widgets Help Us Add Movement, Transitions,
// And Visual Effects To Our App.
//
// We Can Use Them To Animate Widgets Without
// Writing Every Animation Step Manually.
//
//
// IMPORTANT ANIMATED WIDGETS :-
//
// Hero
// AnimatedSwitcher
// AnimatedCrossFade
// TweenAnimationBuilder
// RotationTransition
// ScaleTransition
// FadeTransition
// SlideTransition
//
//


// 1. HERO WIDGET :-


// Hero Creates A Smooth Animation Between Two Screens.
//
// It Is Commonly Used For Image Or Widget Transitions.
//
// Both Hero Widgets Must Have The Same Tag.


// SCREEN 1 :-

Hero(
  tag: 'profile-image',

  child: Image.network(
    'https://example.com/profile.png',
    width: 100,
    height: 100,
  ),
);


// SCREEN 2 :-

Hero(
  tag: 'profile-image',

  child: Image.network(
    'https://example.com/profile.png',
    width: 300,
    height: 300,
  ),
);


// Use Navigator To Move Between Both Screens.
// Flutter Automatically Animates The Hero Widget.


// 2. ANIMATED SWITCHER :-


// AnimatedSwitcher Animates When Its Child Changes.
//
// It Is Useful For Switching Text, Icons Or Containers.
//
// Use Different Keys When You Want Flutter To
// Recognize Two Children As Different Widgets.

AnimatedSwitcher(
  duration: const Duration(milliseconds: 500),

  transitionBuilder: (child, animation) {
    return FadeTransition(
      opacity: animation,
      child: child,
    );
  },

  child: const Text(
    'Welcome',
    key: ValueKey('welcome'),
  ),
);


// 3. ANIMATED CROSS FADE :-


// AnimatedCrossFade Smoothly Switches Between Two Widgets.
//
// It Uses A Fade And Size Animation.

AnimatedCrossFade(
  duration: const Duration(milliseconds: 500),

  firstChild: Container(
    width: 150,
    height: 150,
    color: Colors.blue,
  ),

  secondChild: Container(
    width: 150,
    height: 150,
    color: Colors.green,
  ),

  crossFadeState: CrossFadeState.showFirst,
);


// 4. TWEEN ANIMATION BUILDER :-


// TweenAnimationBuilder Animates A Value Between Two Values.
//
// We Don't Need To Create An AnimationController.
//
// Tween Defines The Starting And Ending Values.

TweenAnimationBuilder<double>(
  tween: Tween<double>(
    begin: 0,
    end: 200,
  ),

  duration: const Duration(seconds: 2),

  builder: (context, value, child) {
    return Container(
      width: value,
      height: value,
      color: Colors.orange,
    );
  },
);


// 5. ROTATION TRANSITION :-


// RotationTransition Rotates A Widget.
//
// It Uses An Animation<double> To Control Rotation.
//
// The Value 0.0 Means No Rotation.
// The Value 1.0 Means One Full Rotation.

RotationTransition(
  turns: const AlwaysStoppedAnimation(0.25),

  child: const Icon(
    Icons.refresh,
    size: 60,
  ),
);


// 6. SCALE TRANSITION :-


// ScaleTransition Changes The Size Of A Widget.
//
// It Uses An Animation<double>.

ScaleTransition(
  scale: const AlwaysStoppedAnimation(1.5),

  child: const Icon(
    Icons.star,
    size: 50,
  ),
);


// 7. FADE TRANSITION :-


// FadeTransition Changes The Opacity Of A Widget.
//
// 0.0 -> Invisible.
// 1.0 -> Fully Visible.

FadeTransition(
  opacity: const AlwaysStoppedAnimation(0.5),

  child: Container(
    width: 100,
    height: 100,
    color: Colors.red,
  ),
);


// 8. SLIDE TRANSITION :-


// SlideTransition Moves A Widget From One Position To Another.
//
// Offset(0, 0)    -> Original Position.
// Offset(1, 0)    -> Move Right.
// Offset(-1, 0)   -> Move Left.
// Offset(0, 1)    -> Move Down.
// Offset(0, -1)   -> Move Up.

SlideTransition(
  position: const AlwaysStoppedAnimation(
    Offset(1, 0),
  ),

  child: const Text('Flutter Animation'),
);


// IMPORTANT NOTES :-
//
// 1. Hero Is Used For Animations Between Screens.
// 2. AnimatedSwitcher Animates When Its Child Changes.
// 3. AnimatedCrossFade Switches Between Two Widgets.
// 4. TweenAnimationBuilder Animates Values Automatically.
// 5. RotationTransition Rotates A Widget.
// 6. ScaleTransition Changes Widget Size.
// 7. FadeTransition Changes Widget Opacity.
// 8. SlideTransition Moves A Widget.
//
//
// IMPORTANT :-
//
// Transition Widgets Usually Need An Animation<double>
// Or An Animation<Offset> To Control Their Animation.
//
// AlwaysStoppedAnimation Is Useful For Static Examples.
// For Running Animations, Use AnimationController
// Or Another Animation Source.
//
//
// SIMPLE RULE :-
//
// Use Animated Widgets To Add Smooth Movement And
// Transitions To Your Flutter UI.
