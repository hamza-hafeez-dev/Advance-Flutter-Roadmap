// StateNotifierProvider :-


// StateNotifierProvider Is Used To Manage Application State
// By Keeping State Logic Separate From UI.
//
// It Connects A StateNotifier Class With Riverpod.
//
// We Create A Separate Class To Handle State Changes
// And Then Use StateNotifierProvider To Access It.
//
//
// WHY DO WE USE STATENOTIFIERPROVIDER :-
//
// 1. To Manage Mutable Application State.
// 2. To Separate Business Logic From UI.
// 3. To Keep Code Clean And Organized.
// 4. To Share State Between Multiple Widgets.
// 5. To Handle Multiple State Operations In One Class.
//
//
// IMPORTANT :-
//
// StateNotifierProvider Is Part Of Riverpod's Legacy API
// In Riverpod 3.
//
// For New Projects, Use NotifierProvider Instead.



// STEP 1 : IMPORTING PACKAGES :-


// We Need Flutter And Riverpod Packages.
//
// In Riverpod 3, StateNotifierProvider Is Available
// Through The Legacy Import.


import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';



// STEP 2 : UNDERSTANDING STATENOTIFIER :-


// StateNotifier Is A Class Used To Manage State.
//
// We Extend StateNotifier To Create Our Own
// State Management Class.
//
// It Allows Us To:
//
// 1. Store Initial State.
// 2. Update State.
// 3. Create Functions For State Changes.
// 4. Keep Business Logic Outside UI.
//
//
// SYNTAX :-
//
// class MyNotifier extends StateNotifier<DataType> {
//
//   MyNotifier() : super(initialValue);
//
//   void updateState() {
//     state = newValue;
//   }
// }
//
//
// IMPORTANT :-
//
// super() Sets The Initial State.
//
// state Represents The Current State.
//
// We Update State By Assigning A New Value.



// STEP 3 : CREATING A STATENOTIFIER CLASS :-


// Creating A Counter Notifier.
//
// We Will Manage Counter Operations
// Inside This Class.


class CounterNotifier extends StateNotifier<int> {

  // Setting Initial State.
  CounterNotifier() : super(0);


  // Increasing Counter.
  void increment() {
    state++;
  }


  // Decreasing Counter.
  void decrement() {
    state--;
  }


  // Resetting Counter.
  void reset() {
    state = 0;
  }

}



// STEP 4 : CREATING STATENOTIFIERPROVIDER :-


// StateNotifierProvider Connects Our Notifier
// With Riverpod.
//
// It Makes Notifier State Available To Widgets.
//
//
// SYNTAX :-
//
// final providerName = StateNotifierProvider<
//   NotifierClass,
//   StateType
// >((ref) {
//   return NotifierClass();
// });
//
//
// CREATING COUNTER PROVIDER :-


final counterProvider =
    StateNotifierProvider<CounterNotifier, int>((ref) {

  return CounterNotifier();

});


// CounterNotifier -> Our State Management Class.
//
// int -> Data Type Of The State.
//
// ref -> Used To Access Other Providers.
//
// CounterNotifier() -> Creates Our Notifier Instance.



// STEP 5 : ACCESSING STATE :-


// We Use ref.watch() To Access And Listen
// To The Current State.
//
// When State Changes, The Related Widget Rebuilds.
//
//
// SYNTAX :-
//
// final value = ref.watch(providerName);
//
//
// EXAMPLE :-


class CounterValue extends ConsumerWidget {
  const CounterValue({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    // Watching Counter State.
    final count = ref.watch(counterProvider);

    return Text(
      'Counter: $count',
      style: const TextStyle(
        fontSize: 25,
      ),
    );
  }
}



// STEP 6 : UPDATING STATE :-


// We Use ref.read() To Access The Notifier
// Without Listening For State Changes.
//
// We Can Call Notifier Functions Through .notifier.
//
//
// INCREMENT :-
//
// ref.read(counterProvider.notifier).increment();
//
// DECREMENT :-
//
// ref.read(counterProvider.notifier).decrement();
//
// RESET :-
//
// ref.read(counterProvider.notifier).reset();
//
//
//
// IMPORTANT DIFFERENCE :-
//
// ref.watch(counterProvider)
//
// Returns The Current State And Listens For Changes.
//
//
// ref.read(counterProvider.notifier)
//
// Returns The Notifier Instance.
//
// We Use It To Call Functions That Update State.



// STEP 7 : COMPLETE COUNTER APPLICATION :-


// In This Example, We Will:
//
// 1. Display Counter Value.
// 2. Increase Counter.
// 3. Decrease Counter.
// 4. Reset Counter.
//
//
// IMPORTS :-


import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';


// Creating Counter Notifier.


class CounterNotifier extends StateNotifier<int> {

  CounterNotifier() : super(0);


  void increment() {
    state++;
  }


  void decrement() {
    state--;
  }


  void reset() {
    state = 0;
  }

}


// Creating Provider.


final counterProvider =
    StateNotifierProvider<CounterNotifier, int>((ref) {

  return CounterNotifier();

});


// Main Function.


void main() {

  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );

}


// Root Application.


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CounterPage(),
    );

  }

}


// Counter Page.


class CounterPage extends ConsumerWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    // Watching Counter State.
    final count = ref.watch(counterProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('StateNotifierProvider'),
        centerTitle: true,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // Displaying Counter.
            Text(
              '$count',
              style: const TextStyle(
                fontSize: 45,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            // Counter Buttons.
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                // Decrease Button.
                IconButton(
                  onPressed: () {

                    ref.read(counterProvider.notifier).decrement();

                  },
                  icon: const Icon(Icons.remove),
                ),

                const SizedBox(width: 20),

                // Increase Button.
                IconButton(
                  onPressed: () {

                    ref.read(counterProvider.notifier).increment();

                  },
                  icon: const Icon(Icons.add),
                ),

              ],
            ),

            const SizedBox(height: 15),

            // Reset Button.
            ElevatedButton(
              onPressed: () {

                ref.read(counterProvider.notifier).reset();

              },
              child: const Text('Reset'),
            ),

          ],
        ),
      ),
    );

  }

}



// STEP 8 : MANAGING LIST STATE :-


// StateNotifierProvider Can Also Manage Lists.
//
// We Can Create Functions To Add And Remove Items.
//
// IMPORTANT :-
//
// When Working With Lists, We Should Create A New List
// Instead Of Directly Modifying The Existing List.
//
// This Helps Riverpod Detect State Changes.



class TodoNotifier extends StateNotifier<List<String>> {

  // Initial State.
  TodoNotifier() : super([]);


  // Adding New Todo.
  void addTodo(String todo) {

    state = [
      ...state,
      todo,
    ];

  }


  // Removing Todo.
  void removeTodo(String todo) {

    state = state.where((item) => item != todo).toList();

  }


  // Clearing All Todos.
  void clearTodos() {

    state = [];

  }

}


// Creating Todo Provider.


final todoProvider =
    StateNotifierProvider<TodoNotifier, List<String>>((ref) {

  return TodoNotifier();

});


// USING TODO PROVIDER :-


class TodoPage extends ConsumerWidget {
  const TodoPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    // Watching Todo List.
    final todos = ref.watch(todoProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Todo List'),
      ),

      body: ListView.builder(
        itemCount: todos.length,

        itemBuilder: (context, index) {

          final todo = todos[index];

          return ListTile(
            title: Text(todo),

            trailing: IconButton(
              onPressed: () {

                // Removing Todo.
                ref.read(todoProvider.notifier).removeTodo(todo);

              },
              icon: const Icon(Icons.delete),
            ),
          );

        },
      ),
    );

  }

}



// STEP 9 : IMPORTANT CONCEPTS :-


// STATE :-
//
// Represents The Current Data Managed By Notifier.
//
//
// NOTIFIER :-
//
// A Separate Class That Handles State Logic.
//
//
// PROVIDER :-
//
// Connects Notifier With Riverpod.
//
//
// ref.watch() :-
//
// Reads State And Listens For Changes.
//
//
// ref.read() :-
//
// Reads Data Without Listening.
//
//
// .notifier :-
//
// Gives Access To The Notifier Instance.
//
//
// state = newValue :-
//
// Updates The Current State.



// STEP 10 : STATENOTIFIERPROVIDER VS NOTIFIERPROVIDER :-


// STATENOTIFIERPROVIDER :-
//
// 1. Uses StateNotifier Class.
// 2. Part Of Riverpod Legacy API In Version 3.
// 3. Commonly Found In Older Riverpod Projects.
//
//
// NOTIFIERPROVIDER :-
//
// 1. Uses Riverpod's Notifier Class.
// 2. Recommended For New Riverpod 3 Projects.
// 3. Provides A Modern Way To Manage State.
//
//
// IMPORTANT :-
//
// Both Can Manage State And Keep Business Logic
// Separate From UI.
//
// However, NotifierProvider Is The Recommended
// Approach For New Riverpod Applications.



// IMPORTANT RULES :-


// 1. Extend StateNotifier To Create A Notifier Class.
//
// 2. Pass Initial State Through super().
//
// 3. Create Functions Inside Notifier To Update State.
//
// 4. Use StateNotifierProvider To Connect Notifier
//    With Riverpod.
//
// 5. Use ref.watch() To Listen For State Changes.
//
// 6. Use ref.read(provider.notifier) To Call Notifier Functions.
//
// 7. Prefer Immutable State Updates.
//
// 8. StateNotifierProvider Requires Legacy Import
//    In Riverpod 3.



// SIMPLE SUMMARY :-


// StateNotifier -> Class Used To Manage State.
//
// StateNotifierProvider -> Connects Notifier With Riverpod.
//
// super() -> Sets Initial State.
//
// state -> Represents Current State.
//
// ref.watch() -> Reads And Listens To State.
//
// ref.read() -> Accesses Data Without Listening.
//
// .notifier -> Accesses Notifier Functions.
//
//
//
// FINAL RULE :-
//
// Keep State Logic Inside Notifier Class.
//
// Use StateNotifierProvider To Share That State.
//
// Use ref.watch() To Display State In UI.
//
// Use ref.read() To Perform State Operations.
