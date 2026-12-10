// State Management Approaches :-


// State Management Is Used To Manage Data That Changes In Our App.
//
// When Data Changes, We Need To Update The UI Accordingly.
//
// For Example :-
// 1. Counter Value
// 2. Login Status
// 3. User Information
// 4. Shopping Cart
// 5. Theme Mode


// WHY DO WE NEED STATE MANAGEMENT :-
//
// - To Manage App Data.
// - To Update UI When Data Changes.
// - To Share Data Between Widgets.
// - To Keep Code Clean And Organized.
// - To Handle Complex App Logic Easily.



// UNDERSTANDING STATE :-


// State Is The Data That Can Change During App Usage.
//
// For Example :-


int counter = 0;


// Here Counter Is A State Variable.
//
// When Its Value Changes, We May Need To Update The UI.


// TYPES OF STATE :-
//
// 1. Local State
// 2. Shared State
// 3. Global State



// 1. LOCAL STATE :-


// Local State Is Used Inside A Single Widget.
//
// We Usually Manage It Using setState().
//
// Example :-


import 'package:flutter/material.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {

  int counter = 0;

  void incrementCounter() {

    setState(() {
      counter++;
    });

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Text('Counter: $counter'),

            ElevatedButton(
              onPressed: incrementCounter,
              child: const Text('Increment'),
            ),

          ],
        ),
      ),
    );

  }
}


// setState() Tells Flutter To Rebuild The Widget.
//
// It Is Best For Small And Local State.



// 2. SHARED STATE :-


// Shared State Is Used When Multiple Widgets Need The Same Data.
//
// For Example :-
//
// A Shopping Cart Value Used On Different Screens.
//
// Instead Of Passing Data Through Many Widgets,
// We Can Use A State Management Solution.
//
// Common Approaches :-
//
// - Provider
// - Riverpod
// - Bloc



// 3. GLOBAL STATE :-


// Global State Is Data That Can Be Accessed From Different
// Parts Of The Application.
//
// For Example :-
//
// - Logged In User
// - App Theme
// - Shopping Cart
// - Language Settings
//
// Global State Should Be Used Only When Needed.



// COMMON STATE MANAGEMENT APPROACHES :-
//
//
// 1. setState
// 2. Provider
// 3. Riverpod
// 4. Bloc



// 1. setState :-
//
// Built Into Flutter.
// Simple And Easy To Use.
// Best For Local Widget State.
//
// Example :-
//
// setState(() {
//   counter++;
// });
//
//
//
// 2. PROVIDER :-
//
// Uses ChangeNotifier To Manage State.
// Allows Multiple Widgets To Access Shared Data.
// Suitable For Small And Medium Applications.
//
// Common Classes :-
//
// ChangeNotifier
// ChangeNotifierProvider
// Consumer
// context.watch()
// context.read()
//
//
//
// 3. RIVERPOD :-
//
// A Flexible State Management Solution.
// Does Not Depend On BuildContext To Read Providers.
// Supports Different Types Of Providers.
//
// Common Concepts :-
//
// Provider
// StateProvider (Legacy)
// NotifierProvider
// FutureProvider
// StreamProvider
//
//
//
// 4. BLOC :-
//
// Uses Events And States To Manage App Data.
// Keeps Business Logic Separate From UI.
// Suitable For Complex Applications.
//
// Common Concepts :-
//
// Bloc
// Cubit
// Events
// States
// BlocBuilder
// BlocListener
// BlocProvider



// HOW TO CHOOSE A STATE MANAGEMENT APPROACH :-
//
//
//
// setState
// -> For Small And Local UI Changes.
//
// Provider
// -> For Simple Shared State.
//
// Riverpod
// -> For Flexible And Scalable State Management.
//
// Bloc
// -> For Structured And Complex App Logic.



// IMPORTANT RULES :-
//
// 1. Do Not Use Global State For Everything.
//
// 2. Keep Local State Inside Its Widget When Possible.
//
// 3. Use Shared State When Multiple Widgets Need The Same Data.
//
// 4. Keep Business Logic Separate From UI.
//
// 5. Choose A State Management Solution Based On App Requirements.



// SUMMARY :-
//
// State Management Helps Us Control Changing Data In Flutter.
//
// setState Is Best For Local State.
//
// Provider, Riverpod And Bloc Help Manage Shared State.
//
// Choose The Approach That Keeps Your App Simple,
// Organized And Easy To Maintain.
