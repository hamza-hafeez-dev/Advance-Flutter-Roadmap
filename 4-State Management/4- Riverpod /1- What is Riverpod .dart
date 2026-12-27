// What Is Riverpod :-


// Riverpod Is A State Management Solution In Flutter.
//
// It Helps Us Manage And Share Data Across Different Widgets.
//
// We Use Riverpod To Keep Our Code Clean, Organized & Easy To Maintain.
//
// It Allows Widgets To Access Data Without Passing It
// Manually From One Widget To Another.
//
//
// WHY DO WE USE RIVERPOD :-
//
// 1. To Manage App State.
// 2. To Share Data Between Widgets.
// 3. To Reduce Unnecessary Widget Rebuilds.
// 4. To Separate Business Logic From UI.
// 5. To Make Code Easier To Maintain And Test.
//
//
// RIVERPOD VS SETSTATE :-
//
// setState -> Manages State Inside A Single StatefulWidget.
//
// Riverpod -> Manages State That Can Be Shared Across
//             Multiple Widgets.
//
//
// HOW RIVERPOD WORKS :-
//
// 1. We Create A Provider To Store Or Manage Data.
// 2. We Use ProviderScope To Enable Riverpod In Our App.
// 3. We Use ref.watch() To Listen To Provider Changes.
// 4. When Provider Data Changes, Related Widgets Rebuild.
//
//
// INSTALLING RIVERPOD :-
//
// Add This Dependency In Your pubspec.yaml File:
//
// dependencies:
//   flutter:
//     sdk: flutter
//   flutter_riverpod: ^3.0.0
//
// Run This Command:
//
// flutter pub get
//
//
// IMPORTING RIVERPOD :-


import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';



// STEP 1 : PROVIDERS :-


// A Provider Is Used To Store Or Provide Data.
//
// Other Widgets Can Access This Data Through Its Provider.
//
//
// Creating A Simple Provider :-


final nameProvider = Provider<String>((ref) {
  return 'Hamza';
});



// STEP 2 : PROVIDERSCOPE :-


// ProviderScope Makes Riverpod Available
// Throughout Our Flutter Application.
//
// We Must Wrap Our Root App With ProviderScope.


void main() {
  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}



// STEP 3 : CONSUMERWIDGET :-


// ConsumerWidget Is Used Instead Of StatelessWidget
// When We Need To Access Riverpod Providers.
//
// It Gives Us A ref Object To Read Or Watch Providers.


class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    // Getting Data From Provider.
    final name = ref.watch(nameProvider);

    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Riverpod Example'),
        ),
        body: Center(
          child: Text('Hello $name'),
        ),
      ),
    );
  }
}



// UNDERSTANDING REF :-


// ref Is Used To Interact With Providers.
//
// IMPORTANT REF METHODS :-
//
// ref.watch() -> Listens To Provider Changes.
// ref.read()  -> Gets Provider Value Without Listening.
// ref.listen() -> Listens For Changes And Performs An Action.
//
//
// ref.watch() :-
//
// Used When We Want Our Widget To Rebuild
// Whenever Provider Data Changes.
//
//
// ref.read() :-
//
// Used When We Only Need To Access Provider Data
// Without Listening For Changes.
//
//
// ref.listen() :-
//
// Used For Actions Like Showing SnackBars,
// Dialogs Or Handling Notifications.


// SIMPLE RULE :-
//
// Provider -> Provides Data Or Manages State.
//
// ProviderScope -> Enables Riverpod In The App.
//
// ConsumerWidget -> Allows Widgets To Access Providers.
//
// ref.watch() -> Listens To Provider Changes.
//
// ref.read() -> Reads Data Without Listening.
//
//
// FINAL SUMMARY :-
//
// Riverpod Helps Us Manage Application State
// Without Depending On Widget Structure.
//
// It Makes Sharing Data Between Widgets Easier
// And Keeps UI Code Separate From Business Logic.
//
// We Can Use Riverpod For Small As Well As Large
// Flutter Applications.
