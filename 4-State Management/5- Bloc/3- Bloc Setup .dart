// BLoC Setup :-


// Before Using BLoC In Our Flutter Project,
// We Need To Add The Flutter BLoC Package.
//
// This Package Provides Tools To Manage State
// Using BLoC And Cubit.
//
//
// 1. ADD BLoC PACKAGE :-
//
//
// Open Your Terminal And Run:
//
//
// flutter pub add flutter_bloc
//
//
// This Command Adds The Flutter BLoC Package
// To Your Project Automatically.
//
//
// 2. MANUAL PACKAGE SETUP :-
//
//
// You Can Also Add The Package Manually
// Inside Your pubspec.yaml File.
//
//
// dependencies:
//   flutter:
//     sdk: flutter
//   flutter_bloc: ^9.1.1
//
//
// After Adding The Package, Run:
//
//
// flutter pub get
//
//
// 3. IMPORT BLoC PACKAGE :-
//
//
// Import The Package In Your Dart File:
//
//
// import 'package:flutter_bloc/flutter_bloc.dart';
//
//
// 4. CREATE BLoC FOLDER STRUCTURE :-
//
//
// Keep Your BLoC Files Organized
// By Creating A Separate Folder.
//
//
// lib/
//   main.dart
//
//   bloc/
//     counter/
//       counter_bloc.dart
//       counter_event.dart
//
//
// 5. CREATE COUNTER EVENTS :-
//
//
// Events Represent Actions Performed By The User.
//
// Create A File Named counter_event.dart.
//
//
// counter_event.dart
//
//
// abstract class CounterEvent {}
//
//
// class IncrementEvent extends CounterEvent {}
//
//
// class DecrementEvent extends CounterEvent {}
//
//
// Here:
//
// CounterEvent Is The Parent Event Class.
//
// IncrementEvent Represents An Increment Action.
//
// DecrementEvent Represents A Decrement Action.
//
//
// 6. CREATE COUNTER BLoC :-
//
//
// Create A File Named counter_bloc.dart.
//
//
// counter_bloc.dart
//
//
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'counter_event.dart';
//
//
// class CounterBloc extends Bloc<CounterEvent, int> {
//
//   // Initial State Is 0
//   CounterBloc() : super(0) {
//
//     // Handle Increment Event
//     on<IncrementEvent>((event, emit) {
//
//       emit(state + 1);
//
//     });
//
//
//     // Handle Decrement Event
//     on<DecrementEvent>((event, emit) {
//
//       emit(state - 1);
//
//     });
//
//   }
// }
//
//
// Here:
//
// CounterEvent -> Events Accepted By BLoC.
//
// int -> Data Type Of State.
//
// super(0) -> Sets The Initial State To 0.
//
// on<IncrementEvent> -> Handles Increment Event.
//
// on<DecrementEvent> -> Handles Decrement Event.
//
// emit() -> Sends A New State To The UI.
//
// state -> Represents The Current State.
//
//
// 7. PROVIDE BLoC TO THE APPLICATION :-
//
//
// Open Your main.dart File.
//
//
// main.dart
//
//
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'bloc/counter/counter_bloc.dart';
//
//
// void main() {
//
//   runApp(
//
//     BlocProvider(
//
//       // Create Counter BLoC
//       create: (context) => CounterBloc(),
//
//       child: const MyApp(),
//
//     ),
//
//   );
//
// }
//
//
// class MyApp extends StatelessWidget {
//
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//
//     return const MaterialApp(
//
//       debugShowCheckedModeBanner: false,
//       home: CounterPage(),
//
//     );
//
//   }
//
// }
//
//
// BlocProvider Makes The BLoC Available
// To Its Child Widgets.
//
//
// 8. USE BLoC IN THE UI :-
//
//
// Create A CounterPage Widget.
//
//
// class CounterPage extends StatelessWidget {
//
//   const CounterPage({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//
//     return Scaffold(
//
//       appBar: AppBar(
//         title: const Text('BLoC Counter'),
//       ),
//
//       body: Center(
//
//         child: Column(
//
//           mainAxisAlignment: MainAxisAlignment.center,
//
//           children: [
//
//             // Listen To State Changes
//             BlocBuilder<CounterBloc, int>(
//
//               builder: (context, count) {
//
//                 return Text(
//
//                   'Count: $count',
//
//                   style: const TextStyle(
//                     fontSize: 30,
//                     fontWeight: FontWeight.bold,
//                   ),
//
//                 );
//
//               },
//
//             ),
//
//
//             const SizedBox(height: 20),
//
//
//             // Increment Button
//             ElevatedButton(
//
//               onPressed: () {
//
//                 context.read<CounterBloc>().add(
//                   IncrementEvent(),
//                 );
//
//               },
//
//               child: const Text('Increment'),
//
//             ),
//
//
//             // Decrement Button
//             ElevatedButton(
//
//               onPressed: () {
//
//                 context.read<CounterBloc>().add(
//                   DecrementEvent(),
//                 );
//
//               },
//
//               child: const Text('Decrement'),
//
//             ),
//
//           ],
//
//         ),
//
//       ),
//
//     );
//
//   }
//
// }
//
//
// 9. IMPORTANT BLoC COMPONENTS :-
//
//
// BlocProvider:
//
// Provides A BLoC Instance To Its Child Widgets.
//
//
// BlocBuilder:
//
// Listens To State Changes And Rebuilds The UI.
//
//
// BlocListener:
//
// Listens To State Changes For One-Time Actions.
//
// Example:
// Showing SnackBar Or Navigating To Another Page.
//
//
// BlocConsumer:
//
// Combines BlocBuilder And BlocListener.
//
// Useful When We Need Both UI Updates
// And One-Time Actions.
//
//
// context.read():
//
// Accesses BLoC Without Listening To State Changes.
//
// Commonly Used To Send Events.
//
//
// context.watch():
//
// Accesses BLoC And Listens To State Changes.
//
//
// 10. HOW EVERYTHING WORKS :-
//
//
// 1. Add The flutter_bloc Package.
// 2. Create Event Classes.
// 3. Create A BLoC Class.
// 4. Define The Initial State.
// 5. Handle Events Using on<Event>().
// 6. Emit New States Using emit().
// 7. Provide BLoC Using BlocProvider.
// 8. Listen To States Using BlocBuilder.
// 9. Send Events Using context.read().add().
//
//
// SIMPLE RULE :-
//
//
// Event -> Represents A User Action.
//
// BLoC -> Handles The Event.
//
// emit() -> Sends A New State.
//
// BlocProvider -> Provides BLoC To Widgets.
//
// BlocBuilder -> Updates UI When State Changes.
