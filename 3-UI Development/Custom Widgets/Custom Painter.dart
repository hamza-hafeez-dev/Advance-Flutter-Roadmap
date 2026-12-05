// CustomPainter :-
//
// CustomPainter Allows Us To Create Our Own Custom Drawings
// Instead Of Using Normal Flutter Widgets.
//
// We Can Draw Circles, Lines, Rectangles, Arcs, Curves,
// Charts, Graphs And Custom Shapes.
//
// It Is Mostly Used When We Need More Control Over UI Design.


// IMPORTANT COMPONENTS :-
//
// CustomPainter -> Creates Custom Drawings.
// CustomPaint   -> Displays Our Custom Drawing.
// Canvas        -> Provides Drawing Methods.
// Paint         -> Controls Color, Style And Thickness.
// Size          -> Provides Width And Height Of Drawing Area.
// Offset        -> Defines X And Y Position.
// Path          -> Creates Custom Shapes.
// shouldRepaint() -> Decides Whether Drawing Needs Updating.


// BASIC SYNTAX :-

class MyPainter extends CustomPainter {

  @override
  void paint(Canvas canvas, Size size) {

    // Drawing Logic Goes Here

  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}


// UNDERSTANDING PAINT :-
//
// Paint Controls How Our Drawing Looks.

final paint = Paint()
  ..color = Colors.blue
  ..style = PaintingStyle.fill
  ..strokeWidth = 5;

// color       -> Sets Drawing Color.
// style       -> fill Or stroke.
// strokeWidth -> Sets Line Thickness.
// strokeCap   -> Controls Line Ending Style.
// strokeJoin  -> Controls How Lines Connect.
//
// PaintingStyle.fill   -> Fills The Shape.
// PaintingStyle.stroke -> Draws Only The Border.


// IMPORTANT CANVAS METHODS :-
//
// canvas.drawLine()   -> Draws A Line.
// canvas.drawCircle() -> Draws A Circle.
// canvas.drawRect()   -> Draws A Rectangle.
// canvas.drawOval()   -> Draws An Oval.
// canvas.drawArc()    -> Draws An Arc.
// canvas.drawPath()   -> Draws Custom Shapes.


// PRACTICAL EXAMPLE :-
// Creating A Custom Circular Progress Indicator.

import 'dart:math' as math;
import 'package:flutter/material.dart';

class ProgressPainter extends CustomPainter {

  final double progress;
  final Color color;

  ProgressPainter({
    required this.progress,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {

    // Step 1: Find Center Of Drawing Area

    final center = Offset(
      size.width / 2,
      size.height / 2,
    );

    // Step 2: Calculate Circle Radius

    final radius = size.width / 2;

    // Step 3: Create Background Paint

    final backgroundPaint = Paint()
      ..color = Colors.grey.shade300
      ..style = PaintingStyle.stroke
      ..strokeWidth = 12;

    // Step 4: Draw Background Circle

    canvas.drawCircle(
      center,
      radius - 10,
      backgroundPaint,
    );

    // Step 5: Create Progress Paint

    final progressPaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 12
      ..strokeCap = StrokeCap.round;

    // Step 6: Define Circle Area

    final rect = Rect.fromCircle(
      center: center,
      radius: radius - 10,
    );

    // Step 7: Draw Progress Arc

    canvas.drawArc(
      rect,
      -math.pi / 2,
      2 * math.pi * progress.clamp(0.0, 1.0),
      false,
      progressPaint,
    );

    // Step 8: Draw Center Circle

    final centerPaint = Paint()
      ..color = color;

    canvas.drawCircle(
      center,
      8,
      centerPaint,
    );
  }

  // Step 9: Check If Redrawing Is Required

  @override
  bool shouldRepaint(covariant ProgressPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.color != color;
  }
}


// DISPLAY CUSTOM DRAWING :-

class HomeScreen extends StatelessWidget {

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text('CustomPainter'),
      ),

      body: Center(
        child: CustomPaint(
          size: const Size(200, 200),

          painter: ProgressPainter(
            progress: 0.75,
            color: Colors.blue,
          ),
        ),
      ),
    );
  }
}


// IMPORTANT DRAWING CONCEPTS :-
//
// Offset(x, y) -> Defines Drawing Position.
// Size(width, height) -> Defines Drawing Area.
// Rect.fromLTWH() -> Creates Rectangle Area.
// Rect.fromCircle() -> Creates Circular Area.
// Path() -> Creates Custom Shapes.
// canvas.save() -> Saves Canvas State.
// canvas.restore() -> Restores Previous Canvas State.
// canvas.translate() -> Moves Canvas.
// canvas.rotate() -> Rotates Canvas.
// canvas.scale() -> Scales Canvas.


// IMPORTANT RULES :-
//
// 1. Extend CustomPainter To Create Custom Drawings.
// 2. Write Drawing Logic Inside paint().
// 3. Use Paint To Control Drawing Style.
// 4. Use Canvas Methods To Draw Shapes.
// 5. Use CustomPaint To Display Your Drawing.
// 6. Use shouldRepaint() To Control Repainting.
// 7. Always Release AnimationController If Used With Animations.


// SIMPLE RULE :-
//
// CustomPainter -> What To Draw.
// Canvas        -> How To Draw.
// Paint         -> How It Looks.
// CustomPaint   -> Where It Appears.
