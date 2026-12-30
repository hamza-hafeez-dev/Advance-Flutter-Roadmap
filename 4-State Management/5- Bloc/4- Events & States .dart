// Events And States :-


// Events And States Are The Two Main Concepts Of BLoC.
//
// Events Represent Actions That Happen In Our Application.
//
// States Represent The Current Data Or Condition Of Our UI.
//
// BLoC Receives Events, Processes Them And Emits New States.
//
//
// 1. EVENTS :-
//
//
// An Event Represents An Action Performed By The User
// Or Something That Happens Inside The Application.
//
// Events Are Sent From The UI To BLoC.
//
//
// COMMON EVENTS :-
//
//
// Increment Counter
// Decrement Counter
// Login Button Pressed
// Fetch Users
// Delete User
// Update Profile
//
//
// CREATING EVENTS :-
//
//
// We Usually Create A Separate Event Class
// For Each Action.
//
//
// Example:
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
// CounterEvent -> Parent Event Class.
//
// IncrementEvent -> Represents Increment Action.
//
// DecrementEvent -> Represents Decrement Action.
//
//
// 2. STATES :-
//
//
// A State Represents The Current Condition Of The UI.
//
// BLoC Emits A New State When Something Changes.
//
// UI Listens To These States And Updates Accordingly.
//
//
// COMMON STATES :-
//
//
// Initial -> Default Application State.
//
// Loading -> Data Is Being Loaded.
//
// Success -> Operation Completed Successfully.
//
// Error -> Something Went Wrong.
//
//
// CREATING STATES :-
//
//
// Example:
//
//
// abstract class CounterState {}
//
//
// class CounterInitial extends CounterState {
//
//   final int count;
//
//   CounterInitial(this.count);
//
// }
//
//
// class CounterUpdated extends CounterState {
//
//   final int count;
//
//   CounterUpdated(this.count);
//
// }
//
//
// Here:
//
// CounterState -> Parent State Class.
//
// CounterInitial -> Represents Initial State.
//
// CounterUpdated -> Represents Updated Counter Value.
//
//
// 3. EVENTS VS STATES :-
//
//
// EVENT:
//
// Tells BLoC What Happened.
//
// Sent From UI To BLoC.
//
// Example:
//
// IncrementEvent
//
//
//
// STATE:
//
// Tells UI What The Current Condition Is.
//
// Emitted From BLoC To UI.
//
// Example:
//
// CounterUpdated(1)
//
//
//
// 4. HOW EVENTS AND STATES WORK TOGETHER :-
//
//
// 1. User Presses A Button.
//
// 2. UI Sends An Event To BLoC.
//
// 3. BLoC Receives That Event.
//
// 4. BLoC Processes The Event.
//
// 5. BLoC Emits A New State.
//
// 6. UI Receives The New State.
//
// 7. UI Updates Automatically.
//
//
// FLOW :-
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
//  | Updates UI
//  v
// UI
//
//
// 5. PRACTICAL EXAMPLE :-
//
//
// Let's Create A Simple Counter Using BLoC.
//
//
// STEP 1: ADD PACKAGE
//
//
// flutter pub add flutter_bloc
//
//
// STEP 2: CREATE EVENTS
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
// STEP 3: CREATE STATES
//
//
// counter_state.dart
//
//
// abstract class CounterState {}
//
//
// class CounterInitial extends CounterState {
//
//   final int count;
//
//   CounterInitial(this.count);
//
// }
//
//
// STEP 4: CREATE BLoC
//
//
// counter_bloc.dart
//
//
// import 'package:flutter_bloc/flutter_bloc.dart';
//
// import 'counter_event.dart';
// import 'counter_state.dart';
//
//
// class CounterBloc extends Bloc<CounterEvent, CounterInitial> {
//
//   CounterBloc() : super(CounterInitial(0)) {
//
//     // Handle Increment Event
//     on<IncrementEvent>((event, emit) {
//
//       emit(CounterInitial(state.count + 1));
//
//     });
//
//
//     // Handle Decrement Event
//     on<DecrementEvent>((event, emit) {
//
//       emit(CounterInitial(state.count - 1));
//
//     });
//
//   }
//
// }
//
//
// STEP 5: USE BLoC IN UI
//
//
// counter_page.dart
//
//
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
//
// import 'counter_bloc.dart';
// import 'counter_event.dart';
// import 'counter_state.dart';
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
//         child: BlocBuilder<CounterBloc, CounterInitial>(
//
//           builder: (context, state) {
//
//             return Column(
//
//               mainAxisAlignment: MainAxisAlignment.center,
//
//               children: [
//
//                 // Display Current Counter Value
//                 Text(
//                   'Count: ${state.count}',
//                   style: const TextStyle(fontSize: 30),
//                 ),
//
//
//                 const SizedBox(height: 20),
//
//
//                 // Increment Button
//                 ElevatedButton(
//
//                   onPressed: () {
//
//                     context.read<CounterBloc>().add(
//                       IncrementEvent(),
//                     );
//
//                   },
//
//                   child: const Text('Increment'),
//
//                 ),
//
//
//                 // Decrement Button
//                 ElevatedButton(
//
//                   onPressed: () {
//
//                     context.read<CounterBloc>().add(
//                       DecrementEvent(),
//                     );
//
//                   },
//
//                   child: const Text('Decrement'),
//
//                 ),
//
//               ],
//
//             );
//
//           },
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
// NOTE:
//
// The CounterBloc Must Be Provided Above CounterPage
// Using BlocProvider.
//
//
// 6. IMPORTANT POINTS :-
//
//
// 1. Events Are Sent From UI To BLoC.
//
// 2. States Are Emitted From BLoC To UI.
//
// 3. BLoC Uses Events To Decide What To Do.
//
// 4. emit() Is Used To Send A New State.
//
// 5. BlocBuilder Listens To State Changes.
//
// 6. States Should Be Treated As Immutable Objects.
//
// 7. BLoC Can Receive Different Events
//    And Emit Different States.
//
//
// SIMPLE RULE :-
//
//
// Event -> What Happened?
//
// BLoC -> What Should Happen?
//
// State -> What Is The Current Result?
//
// UI -> Displays The Current State.
