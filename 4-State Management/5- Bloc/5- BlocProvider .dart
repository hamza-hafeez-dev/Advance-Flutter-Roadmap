// BlocProvider :-


// BlocProvider Is A Widget Provided By The Flutter BLoC Package.
//
// It Is Used To Create And Provide A BLoC Or Cubit Instance
// To Its Child Widgets.
//
// It Makes BLoC Available Throughout A Part Of Our Widget Tree.
//
//
// WHY DO WE USE BlocProvider :-
//
//
// 1. To Provide BLoC To Multiple Widgets.
// 2. To Avoid Creating Multiple BLoC Instances.
// 3. To Access BLoC From Different Screens.
// 4. To Manage BLoC Lifecycle Automatically.
// 5. To Keep Our Code Clean And Organized.
//
//
// 1. BASIC SYNTAX :-
//
//
// BlocProvider(
//   create: (context) => YourBloc(),
//   child: YourWidget(),
// )
//
//
// Here:
//
// create -> Creates A New BLoC Instance.
//
// context -> Helps Access The Current Widget Tree.
//
// child -> Widget That Can Access The Provided BLoC.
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
// 3. CREATE A COUNTER BLoC :-
//
//
// counter_bloc.dart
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
//     emit(state + 1);
//   }
//
//   // Decrease Counter
//   void decrement() {
//     emit(state - 1);
//   }
//
// }
//
//
// 4. PROVIDE CUBIT USING BlocProvider :-
//
//
// main.dart
//
//
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
//
// import 'counter_bloc.dart';
//
//
// void main() {
//
//   runApp(
//
//     BlocProvider(
//       create: (context) => CounterCubit(),
//       child: const MyApp(),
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
//       debugShowCheckedModeBanner: false,
//       home: CounterPage(),
//     );
//
//   }
//
// }
//
//
// Here:
//
// BlocProvider Creates CounterCubit.
//
// CounterCubit Is Available To MyApp
// And Its Child Widgets.
//
//
// 5. ACCESS CUBIT IN UI :-
//
//
// counter_page.dart
//
//
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
//
// import 'counter_bloc.dart';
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
//         title: const Text('BlocProvider Example'),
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
//                   'Count: $count',
//                   style: const TextStyle(fontSize: 30),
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
// Here:
//
// context.read<CounterCubit>()
// Accesses The Provided Cubit.
//
// increment() Calls The Cubit's Method.
//
// BlocBuilder Listens To State Changes
// And Rebuilds The UI.
//
//
// 6. PROVIDING BLoC TO MULTIPLE SCREENS :-
//
//
// We Can Provide A BLoC At A Higher Level
// So Multiple Screens Can Access The Same Instance.
//
//
// Example:
//
//
// BlocProvider(
//   create: (context) => CounterCubit(),
//   child: MaterialApp(
//     home: const HomePage(),
//   ),
// )
//
//
// Both HomePage And Its Child Screens
// Can Access The Same CounterCubit.
//
//
// 7. BlocProvider.value :-
//
//
// Sometimes We Already Have A BLoC Instance
// And Want To Provide That Existing Instance
// To Another Part Of The Widget Tree.
//
//
// In This Case, We Use BlocProvider.value.
//
//
// Example:
//
//
// BlocProvider.value(
//   value: context.read<CounterCubit>(),
//   child: const SecondPage(),
// )
//
//
// IMPORTANT:
//
// BlocProvider.value Does Not Create A New Instance.
//
// It Provides An Existing BLoC Or Cubit Instance.
//
// It Also Does Not Automatically Close That Instance.
//
// The Original Provider Is Responsible For Closing It.
//
//
// 8. AUTOMATIC BLoC CLOSING :-
//
//
// When We Use The create Property:
//
//
// BlocProvider(
//   create: (context) => CounterCubit(),
//   child: const CounterPage(),
// )
//
//
// BlocProvider Automatically Closes The Cubit
// When It Is No Longer Needed.
//
//
// We Usually Do Not Need To Call close() Manually.
//
//
// 9. BlocProvider VS BlocProvider.value :-
//
//
// BlocProvider:
//
// 1. Creates A New BLoC Or Cubit Instance.
// 2. Automatically Closes The Instance.
// 3. Used When We Need A New Instance.
//
//
// BlocProvider.value:
//
// 1. Uses An Existing BLoC Or Cubit Instance.
// 2. Does Not Automatically Close The Instance.
// 3. Used When Sharing An Existing Instance.
//
//
// 10. IMPORTANT POINTS :-
//
//
// 1. BlocProvider Makes BLoC Available To Child Widgets.
//
// 2. It Can Provide Both BLoC And Cubit.
//
// 3. Use create When Creating A New Instance.
//
// 4. Use value When Providing An Existing Instance.
//
// 5. Child Widgets Can Access BLoC Using context.read().
//
// 6. BlocBuilder Can Listen To State Changes.
//
// 7. BlocProvider Manages The Lifecycle Of Instances
//    Created Through Its create Property.
//
//
// SIMPLE RULE :-
//
//
// BlocProvider -> Provides BLoC Or Cubit.
//
// create -> Creates A New Instance.
//
// value -> Provides An Existing Instance.
//
// context.read() -> Accesses The Provided Instance.
//
// BlocBuilder -> Listens To State Changes.
