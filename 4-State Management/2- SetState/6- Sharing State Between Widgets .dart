// Sharing State Between Widgets :-


// In Flutter, Different Widgets Sometimes Need To Use
// The Same Data.
//
// For Example :-
//
// - One Widget Updates A Counter.
// - Another Widget Displays The Counter.
// - Another Widget Shows The Counter Status.
//
// Instead Of Creating Separate Variables,
// We Share The Same State Between Widgets.
//
// We Can Share State Using :-
//
// 1. Constructors
// 2. Callbacks
// 3. Lifting State Up
// 4. State Management Solutions



// 1. SHARING DATA USING CONSTRUCTORS :-


// We Can Pass Data From A Parent Widget To A Child Widget.
//
// The Parent Sends Data Through The Constructor.
//
// EXAMPLE :-


class UserProfile extends StatelessWidget {

  final String userName;

  const UserProfile({
    super.key,
    required this.userName,
  });

  @override
  Widget build(BuildContext context) {

    return Text('Welcome $userName');

  }
}


// Passing Data From Parent :-


// UserProfile(
//   userName: 'Hamza',
// )


// The Child Widget Receives Data From Its Parent.
//
// This Is Called Passing Data Down.



// 2. SHARING STATE USING CALLBACKS :-


// Sometimes A Child Widget Needs To Update
// Data Managed By Its Parent.
//
// We Can Pass A Function From Parent To Child.
//
// The Child Calls That Function When An Action Happens.
//
// EXAMPLE :-


class UpdateButton extends StatelessWidget {

  final VoidCallback onPressed;

  const UpdateButton({
    super.key,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {

    return ElevatedButton(
      onPressed: onPressed,
      child: const Text('Update'),
    );

  }
}


// The Parent Passes A Function :-
//
// UpdateButton(
//   onPressed: updateData,
// )
//
//
// The Child Calls The Function When The Button Is Pressed.



// 3. COMPLETE PRACTICAL EXAMPLE :-
//
// In This Example :-
//
// Parent Widget Manages The Counter.
// CounterDisplay Shows The Counter.
// CounterButton Updates The Counter.
//
// Both Child Widgets Use The Same Parent State.


import 'package:flutter/material.dart';

class ParentScreen extends StatefulWidget {

  const ParentScreen({super.key});

  @override
  State<ParentScreen> createState() => _ParentScreenState();

}

class _ParentScreenState extends State<ParentScreen> {

  // Shared State.

  int counter = 0;


  // Updating Shared State.

  void incrementCounter() {

    setState(() {
      counter++;
    });

  }


  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text('Sharing State'),
      ),

      body: Center(

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // Passing State To Display Widget.

            CounterDisplay(
              counter: counter,
            ),

            const SizedBox(height: 20),

            // Passing Callback To Button Widget.

            CounterButton(
              onIncrement: incrementCounter,
            ),

          ],
        ),
      ),
    );

  }

}



// CHILD WIDGET 1 :-
//
// Displays The Shared Counter Value.


class CounterDisplay extends StatelessWidget {

  final int counter;

  const CounterDisplay({
    super.key,
    required this.counter,
  });

  @override
  Widget build(BuildContext context) {

    return Text(
      'Counter: $counter',
      style: const TextStyle(
        fontSize: 30,
        fontWeight: FontWeight.bold,
      ),
    );

  }

}



// CHILD WIDGET 2 :-
//
// Calls The Parent Function To Update Counter.


class CounterButton extends StatelessWidget {

  final VoidCallback onIncrement;

  const CounterButton({
    super.key,
    required this.onIncrement,
  });

  @override
  Widget build(BuildContext context) {

    return ElevatedButton(
      onPressed: onIncrement,
      child: const Text('Increment'),
    );

  }

}



// 4. SHARING STATE BETWEEN SIBLING WIDGETS :-


// Sibling Widgets Are Widgets That Have The Same Parent.
//
// For Example :-
//
// Parent
//   |
//   |--- Widget A
//   |
//   |--- Widget B
//
//
// Widget A Can Update Data Through A Parent Callback.
// Widget B Can Receive The Updated Data From Parent.
//
// Both Widgets Use The Same State.



// 5. SHARING DIFFERENT TYPES OF DATA :-


// We Can Share Any Type Of Data Between Widgets.
//
// String :-


String userName = 'Hamza';


// Integer :-


int userAge = 20;


// Boolean :-


bool isLoggedIn = true;


// List :-


List<String> fruits = ['Apple', 'Mango', 'Banana'];


// We Can Pass These Values Through Constructors
// And Update Them Through Callbacks When Needed.



// 6. SHARING STATE IN LARGER APPLICATIONS :-


// Passing Data Through Multiple Widget Levels
// Can Become Difficult In Large Applications.
//
// For Example :-
//
// Parent -> Child -> Grandchild -> Another Widget
//
//
// To Manage Shared State More Easily,
// We Can Use State Management Solutions.
//
// COMMON APPROACHES :-
//
// 1. Provider
// 2. Riverpod
// 3. Bloc
//
//
// These Solutions Help Us Share And Manage State
// Across Different Parts Of An Application.



// 7. IMPORTANT RULES :-


// - Keep Shared State In One Place.
//
// - Pass Data From Parent To Child.
//
// - Use Callbacks To Send Updates From Child To Parent.
//
// - Avoid Creating Duplicate State Variables.
//
// - Use The Lowest Common Parent That Needs To Manage
//   The Shared State.
//
// - Use State Management Solutions When
//   Widget Communication Becomes Complex.



// SUMMARY :-


// Sharing State Allows Multiple Widgets To Use
// The Same Data.
//
// Constructors Pass Data From Parent To Child.
//
// Callbacks Allow Children To Request State Updates.
//
// Lifting State Up Helps Sibling Widgets
// Share The Same State.
//
// For Larger Applications, We Can Use
// Provider, Riverpod Or Bloc.
