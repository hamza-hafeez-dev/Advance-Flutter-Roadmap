// What Is setState() :-


// setState() Is A Built-In Flutter Method.
//
// It Is Used To Update The UI When Data Changes.
//
// Whenever We Change A Variable Inside setState(),
// Flutter Rebuilds The Widget To Show The Updated Value.
//
// It Is Mostly Used To Manage Local Widget State.



// UNDERSTANDING setState() :-


// Without setState(), Changing A Variable Does Not
// Automatically Update The UI.
//
// Example :-


int counter = 0;


// Changing The Value Alone Does Not Rebuild The UI.

counter++;


// To Update The UI, We Use setState() Inside A StatefulWidget.
//
// SYNTAX :-


setState(() {
  // Update Your State Variables Here
});



// PRACTICAL EXAMPLE :-
//
// Counter App Using setState().


import 'package:flutter/material.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {

  // Creating A State Variable.

  int counter = 0;


  // Increment Counter.

  void incrementCounter() {

    setState(() {
      counter++;
    });

  }


  // Decrement Counter.

  void decrementCounter() {

    setState(() {
      counter--;
    });

  }


  // Reset Counter.

  void resetCounter() {

    setState(() {
      counter = 0;
    });

  }


  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text('Counter App'),
      ),

      body: Center(

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // Displaying Updated Counter Value.

            Text(
              'Counter: $counter',
              style: const TextStyle(
                fontSize: 30,
              ),
            ),

            const SizedBox(height: 20),

            // Increment Button.

            ElevatedButton(
              onPressed: incrementCounter,
              child: const Text('Increment'),
            ),

            // Decrement Button.

            ElevatedButton(
              onPressed: decrementCounter,
              child: const Text('Decrement'),
            ),

            // Reset Button.

            ElevatedButton(
              onPressed: resetCounter,
              child: const Text('Reset'),
            ),

          ],
        ),

      ),

    );

  }

}



// HOW setState() WORKS :-
//
// 1. User Performs An Action.
// 2. State Variable Gets Updated.
// 3. setState() Notifies Flutter.
// 4. Flutter Calls build() Again.
// 5. UI Shows The Updated Value.
//
//
// IMPORTANT :-
//
// - setState() Can Only Be Used Inside A StatefulWidget's State.
// - It Should Be Used For Local State Management.
// - Keep State Updates Inside Its Callback.
// - Do Not Use setState() After The Widget Is Disposed.
// - Avoid Unnecessary UI Rebuilds.



// WHEN TO USE setState() :-
//
// - Counter Apps.
// - Show / Hide Password.
// - Toggle Buttons.
// - Checkbox Selection.
// - Simple Form UI Changes.
// - Local Loading Indicators.



// SUMMARY :-
//
// setState() Is Used To Update The UI When State Changes.
//
// It Notifies Flutter That The Widget Needs Rebuilding.
//
// Use setState() For Simple And Local State Management.
//
// For Larger Applications, We Can Use Provider,
// Riverpod Or Bloc.
