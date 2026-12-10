// Managing State With setState() :-


// In Flutter, State Means Data That Can Change During App Usage.
//
// We Use setState() To Update State And Refresh The UI.
//
// Whenever State Changes, Flutter Calls The build() Method Again.
//
// setState() Is Best For Managing Local Widget State.



// 1. CREATING A STATE VARIABLE :-


// State Variables Are Usually Created Inside
// The State Class Of A StatefulWidget.


class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {

  int counter = 0;

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}


// counter Is Our State Variable.
// Its Initial Value Is 0.



// 2. UPDATING STATE WITH setState() :-


// We Use setState() Whenever We Want To Change State.
//
// SYNTAX :-


setState(() {
  // Update State Variables Here
});


// EXAMPLE :-


setState(() {
  counter++;
});


// counter Value Increases By 1.
// Flutter Rebuilds The Widget To Display The New Value.



// 3. INCREMENTING AND DECREMENTING STATE :-


// We Can Create Different Functions To Manage State.


void incrementCounter() {
  setState(() {
    counter++;
  });
}


void decrementCounter() {
  setState(() {
    counter--;
  });
}


void resetCounter() {
  setState(() {
    counter = 0;
  });
}


// Each Function Updates The Counter.
// setState() Notifies Flutter About The Changes.



// 4. COMPLETE COUNTER APP :-


// This Example Shows How To Manage State
// Using Multiple Buttons.


import 'package:flutter/material.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {

  // Creating State Variable.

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

            // Displaying Current State.

            Text(
              'Counter: $counter',
              style: const TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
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



// 5. MANAGING BOOLEAN STATE :-


// State Is Not Always A Number.
//
// We Can Also Manage Boolean Values Using setState().
//
// EXAMPLE :-


bool isVisible = false;


// Toggle Visibility.

void toggleVisibility() {
  setState(() {
    isVisible = !isVisible;
  });
}


// Every Time We Call This Function,
// isVisible Changes Between true And false.
//
// We Can Use This To Show Or Hide Widgets.



// 6. UPDATING MULTIPLE VARIABLES :-


// We Can Update Multiple State Variables
// Inside A Single setState() Call.


String userName = 'Hamza';
int userAge = 20;


void updateUser() {

  setState(() {
    userName = 'Ali';
    userAge = 25;
  });

}


// Flutter Rebuilds The Widget After Both Values Are Updated.
//
// We Do Not Need Separate setState() Calls.



// 7. IMPORTANT RULES :-


// - Use setState() Inside A StatefulWidget's State Class.
//
// - Update State Variables Inside setState().
//
// - Do Not Call setState() Inside The build() Method.
//
// - Avoid Calling setState() After The Widget Is Disposed.
//
// - Do Not Call setState() When The Value Has Not Changed.
//
// - Keep State Management Simple And Organized.
//
// - setState() Rebuilds The Current State Object's Widget.
//   It Does Not Rebuild The Entire Application.



// 8. WHEN TO USE setState() :-


// - Counter Applications.
// - Show / Hide Password.
// - Toggle Buttons.
// - Checkbox Selection.
// - Simple Form Changes.
// - Local Loading Indicators.
// - Selected Tab Or Item.



// SUMMARY :-


// setState() Helps Us Manage Changing Data In Flutter.
//
// We Update Variables Inside setState().
//
// Flutter Calls build() Again To Display Updated Data.
//
// Use setState() For Simple Local State Management.
//
// For Shared Or Complex State, We Can Use
// Provider, Riverpod Or Bloc.
