// Reusable Widgets :-


// Reusable Widgets Allow Us To Use The Same Widget
// In Multiple Places Without Writing The Same Code Again.

// They Make Our Code Clean, Short And Easy To Maintain.


// CREATING A REUSABLE WIDGET :-


// We Can Create A Separate Class By Extending StatelessWidget.


import 'package:flutter/material.dart';


// Reusable Button Widget.

class CustomButton extends StatelessWidget {

  final String title;
  final VoidCallback onPressed;

  const CustomButton({
    super.key,
    required this.title,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {

    return ElevatedButton(
      onPressed: onPressed,
      child: Text(title),
    );
  }
}


// USING REUSABLE WIDGET :-


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text('Reusable Widgets'),
      ),

      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          CustomButton(
            title: 'Login',
            onPressed: () {
              print('Login Button Pressed');
            },
          ),

          CustomButton(
            title: 'Register',
            onPressed: () {
              print('Register Button Pressed');
            },
          ),
        ],
      ),
    );
  }
}


// EXPLANATION :-


// CustomButton Is Our Reusable Widget.

// title Passes Different Text To The Button.

// onPressed Passes Different Functions.

// We Can Use The Same Widget Multiple Times
// With Different Values.


// IMPORTANT RULES :-


// 1. Use StatelessWidget For Widgets Without Internal State.

// 2. Use StatefulWidget When The Widget Manages Its Own State.

// 3. Use Parameters To Make Widgets Reusable.

// 4. Use Required When A Value Must Be Provided.

// 5. Keep Reusable Widgets Small And Focused.


// SIMPLE RULE :-


// Create Once, Use Multiple Times.

// Reusable Widgets Reduce Code Repetition
// And Make Flutter Projects Easier To Manage.
