// BLoC VS CUBIT :-


// BLoC And Cubit Are Both State Management Solutions
// Provided By The Flutter BLoC Package.
//
// Both Help Us Manage State And Update The UI
// When Data Changes.
//
// The Main Difference Is How They Handle State Changes.
//
//
// 1. CUBIT :-
//
//
// Cubit Is A Simple Way To Manage State.
//
// It Does Not Use Events.
//
// Instead, We Create Methods Inside Cubit
// And Call Those Methods Directly From The UI.
//
//
// CUBIT FLOW :-
//
//
// UI
//  |
//  | Calls Method
//  v
// Cubit
//  |
//  | Emits New State
//  v
// UI Updates
//
//
// 2. BLoC :-
//
//
// BLoC Uses Events To Handle User Actions.
//
// UI Sends Events To BLoC.
//
// BLoC Receives Events, Processes Them
// And Emits New States.
//
//
// BLoC FLOW :-
//
//
// UI
//  |
//  | Sends Event
//  v
// BLoC
//  |
//  | Processes Event
//  v
// New State
//  |
//  v
// UI Updates
//
//
// IMPORTANT DIFFERENCES :-
//
//
// CUBIT:
//
// 1. Does Not Use Events.
// 2. Uses Methods To Handle Actions.
// 3. Easier To Understand And Implement.
// 4. Requires Less Code.
// 5. Best For Simple State Management.
//
//
// BLoC:
//
// 1. Uses Events And States.
// 2. UI Sends Events To BLoC.
// 3. BLoC Processes Events.
// 4. Provides More Control Over Event Handling.
// 5. Useful For Complex Application Logic.
//
//
// CUBIT EXAMPLE :-
//
//
// First, We Need To Create A Cubit Class.
//
//
// import 'package:flutter_bloc/flutter_bloc.dart';
//
//
// class CounterCubit extends Cubit<int> {
//
//   // Initial State Is 0
//   CounterCubit() : super(0);
//
//   // Increase Counter
//   void increment() {
//     emit(state + 1);
//   }
//
//   // Decrease Counter
//   void decrement() {
//     emit(state - 1);
//   }
// }
//
//
// USING CUBIT IN UI :-
//
//
// BlocProvider(
//   create: (context) => CounterCubit(),
//   child: const CounterPage(),
// )
//
//
// BlocBuilder<CounterCubit, int>(
//   builder: (context, count) {
//
//     return Column(
//       children: [
//
//         Text('Count: $count'),
//
//         ElevatedButton(
//           onPressed: () {
//             context.read<CounterCubit>().increment();
//           },
//           child: const Text('Increment'),
//         ),
//
//         ElevatedButton(
//           onPressed: () {
//             context.read<CounterCubit>().decrement();
//           },
//           child: const Text('Decrement'),
//         ),
//
//       ],
//     );
//   },
// )
//
//
// BLoC EXAMPLE :-
//
//
// First, We Need To Create Events.
//
//
// abstract class CounterEvent {}
//
// class IncrementEvent extends CounterEvent {}
//
// class DecrementEvent extends CounterEvent {}
//
//
// NOW CREATE BLoC CLASS :-
//
//
// import 'package:flutter_bloc/flutter_bloc.dart';
//
//
// class CounterBloc extends Bloc<CounterEvent, int> {
//
//   // Initial State Is 0
//   CounterBloc() : super(0) {
//
//     // Handle Increment Event
//     on<IncrementEvent>((event, emit) {
//       emit(state + 1);
//     });
//
//     // Handle Decrement Event
//     on<DecrementEvent>((event, emit) {
//       emit(state - 1);
//     });
//
//   }
// }
//
//
// USING BLoC IN UI :-
//
//
// BlocProvider(
//   create: (context) => CounterBloc(),
//   child: const CounterPage(),
// )
//
//
// BlocBuilder<CounterBloc, int>(
//   builder: (context, count) {
//
//     return Column(
//       children: [
//
//         Text('Count: $count'),
//
//         ElevatedButton(
//           onPressed: () {
//             context.read<CounterBloc>().add(IncrementEvent());
//           },
//           child: const Text('Increment'),
//         ),
//
//         ElevatedButton(
//           onPressed: () {
//             context.read<CounterBloc>().add(DecrementEvent());
//           },
//           child: const Text('Decrement'),
//         ),
//
//       ],
//     );
//   },
// )
//
//
// WHICH ONE SHOULD WE USE :-
//
//
// USE CUBIT WHEN:
//
// 1. State Management Is Simple.
// 2. You Have Basic UI Interactions.
// 3. You Want Less Boilerplate Code.
// 4. You Don't Need Event-Based Handling.
//
//
// USE BLoC WHEN:
//
// 1. Application Logic Is Complex.
// 2. You Have Multiple User Actions.
// 3. You Need Event-Based Handling.
// 4. You Want More Control Over Events.
// 5. You Need To Manage Complex Application Flows.
//
//
// IMPORTANT NOTE :-
//
//
// Both Cubit And BLoC Use The Same Core Idea:
//
// They Receive Actions, Manage State
// And Emit New States.
//
// The Main Difference Is:
//
// Cubit -> Uses Methods To Change State.
//
// BLoC -> Uses Events To Change State.
//
//
// SIMPLE RULE :-
//
//
// Simple Logic -> Cubit.
//
// Complex Event-Based Logic -> BLoC.
//
//
// Remember:
//
// Both Are Good State Management Solutions.
// Choose According To Your Application Requirements.
