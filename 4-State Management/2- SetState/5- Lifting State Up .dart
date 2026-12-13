// Lifting State Up :-


// Lifting State Up Means Moving State From A Child Widget
// To Its Common Parent Widget.
//
// We Use This Approach When Multiple Widgets Need
// To Access Or Update The Same Data.
//
// Instead Of Managing Separate State In Every Child,
// We Keep The Shared State In Their Parent Widget.
//
//
// WHY DO WE USE LIFTING STATE UP :-
//
// 1. To Share Data Between Widgets.
// 2. To Avoid Duplicate State.
// 3. To Keep Data In One Place.
// 4. To Update Multiple Widgets Together.
// 5. To Make Widget Communication Easier.



// 1. UNDERSTANDING THE CONCEPT :-


// Imagine We Have Two Child Widgets.
//
// Child Widget A -> Updates A Counter.
// Child Widget B -> Displays The Counter.
//
// Both Widgets Need The Same Counter Value.
//
// We Move The Counter State To Their Parent Widget.
//
//
// PARENT WIDGET
//      |
//      |------ Child Widget A (Updates Counter)
//      |
//      |------ Child Widget B (Displays Counter)
//
//
// The Parent Manages The State And Shares It With Children.



// 2. BASIC SYNTAX :-


// We Use setState() In The Parent Widget.
//
// We Pass Data To Child Widgets Through Constructors.
//
// We Pass Functions To Children Using Callbacks.
//
//
// Parent Widget :-
//
// int counter = 0;
//
// void incrementCounter() {
//   setState(() {
//     counter++;
//   });
// }
//
//
// Child Widget :-
//
// final int counter;
// final VoidCallback onIncrement;
//
//
// The Child Calls onIncrement() To Update Parent State.



// 3. PRACTICAL EXAMPLE :-
//
// In This Example, We Have Two Child Widgets.
//
// One Child Updates The Counter.
// The Other Child Displays The Updated Value.


import 'package:flutter/material.dart';

class ParentScreen extends StatefulWidget {
  const ParentScreen({super.key});

  @override
  State<ParentScreen> createState() => _ParentScreenState();
}

class _ParentScreenState extends State<ParentScreen> {

  // Shared State Managed By Parent.

  int counter = 0;


  // Updating Parent State.

  void incrementCounter() {

    setState(() {
      counter++;
    });

  }


  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text('Lifting State Up'),
      ),

      body: Center(

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // Passing Counter To Display Widget.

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



// 4. COUNTER DISPLAY WIDGET :-


// This Widget Receives Counter Data From Parent.
//
// It Does Not Manage Its Own Counter State.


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



// 5. COUNTER BUTTON WIDGET :-


// This Widget Receives A Callback From Parent.
//
// When The Button Is Pressed,
// It Calls The Parent's Function.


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



// 6. HOW IT WORKS :-
//
// 1. Parent Creates The Counter Variable.
// 2. Parent Passes Counter To CounterDisplay.
// 3. Parent Passes incrementCounter() To CounterButton.
// 4. User Presses The Button.
// 5. Child Calls The Parent Callback.
// 6. Parent Updates Counter Using setState().
// 7. Flutter Rebuilds The Parent And Its Child Widgets.
// 8. CounterDisplay Shows The Updated Value.
//
//
// IMPORTANT :-
//
// The Child Does Not Directly Change The Parent Variable.
// It Requests The Parent To Update The State.



// 7. ANOTHER PRACTICAL EXAMPLE :-
//
// Managing A Selected Item From Multiple Widgets.
//
// Parent Manages The Selected Fruit.
// Child Widgets Can Change Or Display It.


class FruitScreen extends StatefulWidget {
  const FruitScreen({super.key});

  @override
  State<FruitScreen> createState() => _FruitScreenState();
}

class _FruitScreenState extends State<FruitScreen> {

  // Shared State.

  String selectedFruit = 'Apple';


  // Updating Selected Fruit.

  void selectFruit(String fruit) {

    setState(() {
      selectedFruit = fruit;
    });

  }


  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text('Select Fruit'),
      ),

      body: Center(

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // Displaying Selected Fruit.

            Text(
              'Selected: $selectedFruit',
              style: const TextStyle(
                fontSize: 25,
              ),
            ),

            const SizedBox(height: 20),

            // Passing Callback To Child.

            FruitSelector(
              onSelect: selectFruit,
            ),

          ],
        ),
      ),
    );
  }
}



// CHILD WIDGET :-


class FruitSelector extends StatelessWidget {

  final ValueChanged<String> onSelect;

  const FruitSelector({
    super.key,
    required this.onSelect,
  });


  @override
  Widget build(BuildContext context) {

    return Column(
      children: [

        ElevatedButton(
          onPressed: () {
            onSelect('Banana');
          },
          child: const Text('Select Banana'),
        ),

        ElevatedButton(
          onPressed: () {
            onSelect('Mango');
          },
          child: const Text('Select Mango'),
        ),

        ElevatedButton(
          onPressed: () {
            onSelect('Orange');
          },
          child: const Text('Select Orange'),
        ),

      ],
    );

  }
}



// 8. IMPORTANT CONCEPTS :-
//
//
// Passing Data Down :-
//
// Parent Passes Data To Child Through Constructors.
//
//
// Passing Callbacks Up :-
//
// Child Calls A Function Provided By Parent.
//
//
// Common Parent :-
//
// Shared State Should Be Managed By The Lowest
// Common Ancestor Of The Widgets That Need It.
//
//
// StatelessWidget :-
//
// Child Widgets Can Receive Updated Data
// Without Managing Their Own State.
//
//
// StatefulWidget :-
//
// Parent Uses setState() To Update Shared State.



// 9. WHEN TO USE LIFTING STATE UP :-
//
//
// - When Multiple Child Widgets Need The Same Data.
//
// - When One Widget Updates Data And Another Displays It.
//
// - When Sibling Widgets Need To Communicate.
//
// - When You Want To Avoid Duplicate State.
//
// - When Shared State Is Small And Easy To Manage.
//
//
// AVOID IT WHEN :-
//
// - State Is Only Needed Inside One Widget.
//
// - Data Needs To Be Shared Across Many Unrelated Screens.
//
// - Widget Communication Becomes Too Complex.
//
//
// For Larger Applications, We Can Use
// Provider, Riverpod Or Bloc.



// SUMMARY :-
//
// Lifting State Up Means Moving Shared State
// From Child Widgets To Their Common Parent.
//
// Parent Manages The State Using setState().
//
// Parent Passes Data Down Through Constructors.
//
// Children Send Updates Back Through Callbacks.
//
// Always Keep Shared State In The Lowest Common
// Ancestor Of The Widgets That Need It.
