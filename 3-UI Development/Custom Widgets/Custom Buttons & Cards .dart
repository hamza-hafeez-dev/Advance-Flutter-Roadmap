// Custom Buttons & Cards :-


// Custom Buttons And Cards Help Us Create Reusable UI Components.
// We Can Change Their Text, Colors And Actions Using Parameters.

import 'package:flutter/material.dart';


// CUSTOM BUTTON :-


// Creating A Reusable Button.

class CustomButton extends StatelessWidget {

  final String title;
  final Color color;
  final VoidCallback onPressed;

  const CustomButton({
    super.key,
    required this.title,
    required this.color,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {

    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: const EdgeInsets.symmetric(
          horizontal: 30,
          vertical: 15,
        ),
      ),

      onPressed: onPressed,
      child: Text(title),
    );
  }
}


// CUSTOM CARD :-


// Creating A Reusable Card.

class CustomCard extends StatelessWidget {

  final String title;
  final String description;

  const CustomCard({
    super.key,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {

    return Card(
      elevation: 4,

      child: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(description),
          ],
        ),
      ),
    );
  }
}


// USING CUSTOM BUTTONS AND CARDS :-


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text('Custom Widgets'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            CustomCard(
              title: 'Flutter Development',
              description: 'Learn Flutter And Build Mobile Apps.',
            ),

            const SizedBox(height: 20),

            CustomButton(
              title: 'Get Started',
              color: Colors.blue,
              onPressed: () {
                print('Button Pressed');
              },
            ),
          ],
        ),
      ),
    );
  }
}


// IMPORTANT POINTS :-


// 1. Use Parameters To Customize Buttons And Cards.

// 2. Use VoidCallback To Handle Button Actions.

// 3. Use StatelessWidget For Reusable UI Components.

// 4. Create A Separate Widget Instead Of Repeating Code.

// 5. Use Padding And Styling To Improve UI.


 // SIMPLE RULE :-

// Create Once And Reuse Anywhere.
// Parameters Make Custom Widgets Flexible.
