// What Is State Management :-
//
// State Is The Data That Can Change During App Usage.
//
// State Management Is The Way We Handle And Update
// This Data In Our Flutter Application.
//
// Whenever State Changes, The UI May Need To Update.
//
// EXAMPLES OF STATE :-
//
// Login Status       -> Logged In Or Logged Out.
// Counter Value      -> 0, 1, 2, 3...
// Shopping Cart      -> Added Or Removed Products.
// Theme Mode         -> Light Or Dark.
// API Data           -> Loading, Success Or Error.
//
//
// UNDERSTANDING STATE :-
//
// Let's Take A Simple Counter Example.
//
// We Have A Counter Value And A Button.
// Whenever The User Presses The Button,
// The Counter Value Increases.
//
// The Counter Value Is Our State.


// 1. WITHOUT STATE MANAGEMENT :-
//
// We Can Use Normal Variables To Store Data.
// But Changing A Normal Variable Does Not
// Automatically Update The Flutter UI.

class CounterExample extends StatelessWidget {

  CounterExample({super.key});

  int count = 0;

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Text('Count: $count'),

            ElevatedButton(
              onPressed: () {
                count++;
              },
              child: const Text('Increase'),
            ),

          ],
        ),
      ),
    );
  }
}

// PROBLEM :-
//
// The Variable Changes But The UI Does Not Update.
// Flutter Needs To Know When It Should Rebuild The Widget.


// 2. USING setState() :-
//
// setState() Is A Built-In Flutter Method.
// It Updates The State Of A StatefulWidget
// And Tells Flutter To Rebuild Its UI.
//
// setState() Is Useful For Managing Local State
// Inside A Single Widget.

class CounterWithSetState extends StatefulWidget {

  const CounterWithSetState({super.key});

  @override
  State<CounterWithSetState> createState() =>
      _CounterWithSetStateState();
}

class _CounterWithSetStateState extends State<CounterWithSetState> {

  int count = 0;

  void increaseCounter() {

    setState(() {
      count++;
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

            Text(
              'Count: $count',
              style: const TextStyle(fontSize: 25),
            ),

            ElevatedButton(
              onPressed: increaseCounter,
              child: const Text('Increase'),
            ),

          ],
        ),
      ),
    );
  }
}

// HOW IT WORKS :-
//
// 1. count Stores The Current Value.
// 2. User Presses The Increase Button.
// 3. increaseCounter() Is Called.
// 4. setState() Updates The count Variable.
// 5. Flutter Rebuilds The Widget.
// 6. The Updated Value Appears On The Screen.


// 3. TYPES OF STATE :-
//
// Flutter Applications Commonly Have Two Main
// Types Of State:
//
//
// LOCAL STATE :-
//
// State That Is Used Inside A Single Widget
// Or A Small Part Of The Application.
//
// EXAMPLES :-
//
// Password Visibility.
// Selected Tab.
// Checkbox Value.
// Counter Inside One Screen.
//
// We Can Usually Manage Local State Using setState().


// SHARED / APP STATE :-
//
// State That Is Used By Multiple Widgets
// Or Different Screens Of The Application.
//
// EXAMPLES :-
//
// User Login Information.
// Shopping Cart Products.
// App Theme.
// User Profile Data.
//
// For Shared State, We Can Use State Management
// Solutions Like Provider, Riverpod And Bloc.


// 4. WHY DO WE NEED STATE MANAGEMENT :-
//
// As Our Application Grows, Managing State
// Using setState() Everywhere Can Become Difficult.
//
// State Management Helps Us To:
//
// 1. Manage Data In One Place.
// 2. Share Data Between Different Widgets.
// 3. Keep UI And Business Logic Organized.
// 4. Update UI When Data Changes.
// 5. Make Code Easier To Maintain And Test.


// 5. POPULAR STATE MANAGEMENT SOLUTIONS :-
//
// setState :-
//
// Built-In Flutter Method.
// Best For Simple Local State.
//
//
// Provider :-
//
// Uses ChangeNotifier To Manage And Share State.
// Useful For Small And Medium Applications.
//
//
// Riverpod :-
//
// Provides A Flexible Way To Manage State.
// Supports Different Types Of Providers.
//
//
// Bloc :-
//
// Uses Events And States To Manage Application Logic.
// Useful For Applications With Complex State Flows.


// 6. WHEN TO USE WHICH SOLUTION :-
//
// setState   -> Simple Widget-Level State.
// Provider   -> Shared State In Multiple Widgets.
// Riverpod   -> Flexible And Scalable State Management.
// Bloc       -> Structured And Complex State Logic.


// IMPORTANT POINTS TO REMEMBER :-
//
// State Is Data That Can Change During App Usage.
//
// UI Should Reflect The Current State.
//
// setState() Rebuilds A StatefulWidget After State Changes.
//
// Local State Is Used In A Small Part Of The App.
//
// Shared State Is Used Across Multiple Widgets Or Screens.
//
// State Management Helps Keep Large Applications Organized.


// SIMPLE RULE :-
//
// State          -> Data That Changes.
// setState()     -> Updates Local State.
// Provider       -> Shares And Manages State.
// Riverpod       -> Flexible State Management.
// Bloc           -> Manages State Through Events And States.
