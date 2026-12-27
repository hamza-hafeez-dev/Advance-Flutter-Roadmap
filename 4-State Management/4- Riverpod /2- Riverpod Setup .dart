// Riverpod Setup :-


// Before Using Riverpod, We Need To Install And Configure It
// In Our Flutter Project.
//
// Riverpod Requires A Package To Work With Flutter.
//
// We Follow These Steps To Set It Up:
//
// 1. Install Riverpod Package.
// 2. Import Riverpod Package.
// 3. Add ProviderScope.
// 4. Create Our First Provider.
// 5. Access Provider Data Inside A Widget.



// STEP 1 : INSTALLING RIVERPOD :-


// Open Your Terminal And Run This Command:
//
// flutter pub add flutter_riverpod
//
// This Command Automatically Adds The Latest Compatible
// Riverpod Package To Your pubspec.yaml File.
//
//
// OR
//
// We Can Manually Add It In pubspec.yaml:
//
// dependencies:
//   flutter:
//     sdk: flutter
//   flutter_riverpod: ^3.5.0
//
// After Adding The Package, Run:
//
// flutter pub get
//
// Note :- The Version Above Is Based On The Current
// Riverpod Documentation. Prefer The Version Added
// Automatically By Flutter Pub Add.



// STEP 2 : IMPORTING RIVERPOD :-


// After Installing The Package, Import It
// Into The Dart File Where We Want To Use Riverpod.


import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';



// STEP 3 : ADDING PROVIDERSCOPE :-


// ProviderScope Is Required To Use Riverpod In Flutter.
//
// It Creates A Place Where Riverpod Stores
// And Manages Provider States.
//
// We Must Wrap Our Main Application With ProviderScope.
//
//
// IMPORTANT :-
//
// ProviderScope Should Be Added Above Our Root App,
// Not Inside An Individual Screen.


void main() {
  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}



// STEP 4 : CREATING OUR FIRST PROVIDER :-


// A Provider Is Used To Provide Data
// That Can Be Accessed By Different Widgets.
//
// We Usually Create Providers Outside Our Widget Classes.
//
//
// SYNTAX :-
//
// final providerName = Provider<DataType>((ref) {
//   return value;
// });
//
//
// CREATING A STRING PROVIDER :-


final nameProvider = Provider<String>((ref) {
  return 'Hamza';
});



// STEP 5 : USING CONSUMERWIDGET :-


// ConsumerWidget Is Used When A Widget Needs
// To Access Data From Riverpod.
//
// It Works Like StatelessWidget,
// But It Also Provides A WidgetRef Object.
//
// WidgetRef Allows Us To Access Providers
// Inside The Widget.


class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    // Accessing Data From Provider.
    final name = ref.watch(nameProvider);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Riverpod Setup'),
        ),
        body: Center(
          child: Text(
            'Hello $name',
            style: const TextStyle(
              fontSize: 24,
            ),
          ),
        ),
      ),
    );
  }
}



// UNDERSTANDING IMPORTANT COMPONENTS :-


// 1. flutter_riverpod
//
// This Is The Package We Install To Use Riverpod
// In Our Flutter Application.
//
//
// 2. ProviderScope
//
// It Enables Riverpod And Stores Provider States.
//
//
// 3. Provider
//
// It Provides Data That Other Widgets Can Access.
//
//
// 4. ConsumerWidget
//
// It Allows A Widget To Access Riverpod Providers.
//
//
// 5. WidgetRef
//
// It Helps Widgets Interact With Providers.
//
//
// 6. ref.watch()
//
// It Reads Provider Data And Listens For Changes.
//
// When The Provider Changes, The Related Widget Rebuilds.



// IMPORTANT RULES :-


// 1. Always Add ProviderScope Above Your Root App.
//
// 2. Create Providers Outside Widget Classes.
//
// 3. Use ConsumerWidget When A Widget Needs Riverpod.
//
// 4. Use ref.watch() When UI Depends On Provider Data.
//
// 5. Do Not Create A Separate ProviderScope For Every Screen.



// SIMPLE SUMMARY :-


// flutter_riverpod -> Package Used In Flutter.
//
// ProviderScope -> Enables Riverpod In The App.
//
// Provider -> Provides Data.
//
// ConsumerWidget -> Allows Widgets To Access Providers.
//
// WidgetRef -> Connects Widgets With Providers.
//
// ref.watch() -> Reads And Listens To Provider Changes.
