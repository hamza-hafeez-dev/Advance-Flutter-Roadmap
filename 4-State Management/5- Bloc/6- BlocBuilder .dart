// BlocBuilder :-


// BlocBuilder Is A Widget Provided By The Flutter BLoC Package.
//
// It Is Used To Listen To State Changes From A BLoC Or Cubit.
//
// Whenever A New State Is Emitted,
// BlocBuilder Rebuilds Its UI According To That State.
//
//
// WHY DO WE USE BlocBuilder :-
//
//
// 1. To Listen To State Changes.
// 2. To Update UI Automatically.
// 3. To Separate UI From Business Logic.
// 4. To Avoid Manually Calling setState().
// 5. To Display Different UI Based On Current State.
//
//
// 1. BASIC SYNTAX :-
//
//
// BlocBuilder<BlocType, StateType>(
//
//   builder: (context, state) {
//
//     return YourWidget();
//
//   },
//
// )
//
//
// Here:
//
// BlocType -> BLoC Or Cubit Class Name.
//
// StateType -> Type Of State Emitted By BLoC Or Cubit.
//
// builder -> Builds UI According To Current State.
//
// context -> Current Build Context.
//
// state -> Current State Received From BLoC Or Cubit.
//
//
// 2. ADD BLoC PACKAGE :-
//
//
// Run This Command In Your Terminal:
//
//
// flutter pub add flutter_bloc
//
//
// Import The Package:
//
//
// import 'package:flutter_bloc/flutter_bloc.dart';
//
//
// 3. CREATE COUNTER CUBIT :-
//
//
// counter_cubit.dart
//
//
// import 'package:flutter_bloc/flutter_bloc.dart';
//
//
// class CounterCubit extends Cubit<int> {
//
//   // Initial State
//   CounterCubit() : super(0);
//
//   // Increase Counter
//   void increment() {
//
//     emit(state + 1);
//
//   }
//
//   // Decrease Counter
//   void decrement() {
//
//     emit(state - 1);
//
//   }
//
// }
//
//
// Here:
//
// Cubit<int> -> Cubit Manages An Integer State.
//
// super(0) -> Sets Initial State To 0.
//
// state -> Gets Current State.
//
// emit() -> Sends A New State.
//
//
// 4. PROVIDE CUBIT TO THE APPLICATION :-
//
//
// main.dart
//
//
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
//
// import 'counter_cubit.dart';
//
//
// void main() {
//
//   runApp(
//
//     BlocProvider(
//
//       create: (context) => CounterCubit(),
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
//
//       home: CounterPage(),
//
//     );
//
//   }
//
// }
//
//
// BlocProvider Makes CounterCubit Available
// To Its Child Widgets.
//
//
// 5. USING BlocBuilder IN UI :-
//
//
// counter_page.dart
//
//
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
//
// import 'counter_cubit.dart';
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
//
//         title: const Text('BlocBuilder Example'),
//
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
//             // Listen To Counter State
//             BlocBuilder<CounterCubit, int>(
//
//               builder: (context, count) {
//
//                 return Text(
//
//                   'Count: $count',
//
//                   style: const TextStyle(
//
//                     fontSize: 30,
//
//                     fontWeight: FontWeight.bold,
//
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
//             // Increment Counter
//             ElevatedButton(
//
//               onPressed: () {
//
//                 context.read<CounterCubit>().increment();
//
//               },
//
//               child: const Text('Increment'),
//
//             ),
//
//
//             // Decrement Counter
//             ElevatedButton(
//
//               onPressed: () {
//
//                 context.read<CounterCubit>().decrement();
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
// HOW THIS CODE WORKS :-
//
//
// 1. BlocProvider Creates CounterCubit.
//
// 2. BlocBuilder Listens To CounterCubit State.
//
// 3. User Presses Increment Button.
//
// 4. increment() Calls emit().
//
// 5. Cubit Emits A New Counter Value.
//
// 6. BlocBuilder Receives The New State.
//
// 7. Text Widget Rebuilds With The Updated Value.
//
//
// 6. BlocBuilder WITH BLoC :-
//
//
// BlocBuilder Also Works With BLoC.
//
//
// Example:
//
//
// BlocBuilder<CounterBloc, int>(
//
//   builder: (context, count) {
//
//     return Text('Count: $count');
//
//   },
//
// )
//
//
// The Main Difference Is:
//
//
// Cubit -> Uses Methods To Change State.
//
// BLoC -> Uses Events To Change State.
//
//
// BlocBuilder Works With Both.
//
//
// 7. BUILDWHEN PROPERTY :-
//
//
// Sometimes We Only Want To Rebuild UI
// When A Specific Condition Is True.
//
// For This, We Use buildWhen.
//
//
// Example:
//
//
// BlocBuilder<CounterCubit, int>(
//
//   buildWhen: (previous, current) {
//
//     return current > previous;
//
//   },
//
//   builder: (context, count) {
//
//     return Text('Count: $count');
//
//   },
//
// )
//
//
// Here:
//
// previous -> Previous State.
//
// current -> New State.
//
// buildWhen -> Decides Whether UI Should Rebuild.
//
//
// In This Example:
//
// UI Rebuilds Only When Counter Increases.
//
//
// 8. IMPORTANT POINTS :-
//
//
// 1. BlocBuilder Listens To BLoC Or Cubit States.
//
// 2. It Rebuilds UI When A New State Is Emitted.
//
// 3. It Does Not Handle User Actions Directly.
//
// 4. Use context.read() To Access BLoC Or Cubit
//    Without Listening To State Changes.
//
// 5. Use buildWhen To Control UI Rebuilds.
//
// 6. Keep BlocBuilder Around Only The Widgets
//    That Need To React To State Changes.
//
// 7. BlocBuilder Does Not Close BLoC Or Cubit.
//
//
// SIMPLE RULE :-
//
//
// BlocProvider -> Provides BLoC Or Cubit.
//
// BlocBuilder -> Listens To State Changes.
//
// context.read() -> Accesses BLoC Or Cubit.
//
// emit() -> Sends A New State.
//
// New State -> BlocBuilder Rebuilds UI.
