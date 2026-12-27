// StateProvider :-


// StateProvider Is Used To Manage Simple And Mutable State.
//
// It Allows Us To Store A Value And Update It
// From Different Widgets.
//
// We Can Use It For:
//
// 1. Counter Values.
// 2. Boolean Values.
// 3. Selected Options.
// 4. Simple Form Values.
//
//
// IMPORTANT :-
//
// StateProvider Is Part Of Riverpod's Legacy API In Riverpod 3.
// For New Projects, Prefer NotifierProvider.



// STEP 1 : IMPORTING PACKAGES :-


import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';



// STEP 2 : CREATING A STATEPROVIDER :-


// SYNTAX :-
//
// final providerName = StateProvider<DataType>((ref) {
//   return initialValue;
// });
//
//
//
// CREATING A COUNTER PROVIDER :-


final counterProvider = StateProvider<int>((ref) {
  return 0;
});


// StateProvider<int> -> Stores Integer Data.
// ref -> Gives Access To Other Providers.
// return 0 -> Initial Value Of The Counter.



// STEP 3 : ACCESSING STATE USING CONSUMERWIDGET :-


// ConsumerWidget Allows Us To Access Providers
// Through Its WidgetRef Parameter.
//
// We Use ref.watch() To Listen For State Changes.


class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    // Watching Counter State.
    final counter = ref.watch(counterProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('StateProvider Example'),
      ),

      body: Center(
        child: Text(
          'Counter: $counter',
          style: const TextStyle(
            fontSize: 28,
          ),
        ),
      ),
    );
  }
}



// STEP 4 : UPDATING STATE :-


// We Use ref.read() To Access The State Without Listening.
//
// We Can Update State Using The .state Property.
//
//
// INCREASING COUNTER :-


void incrementCounter(WidgetRef ref) {

  ref.read(counterProvider.notifier).state++;
}


// DECREASING COUNTER :-


void decrementCounter(WidgetRef ref) {

  ref.read(counterProvider.notifier).state--;
}


// RESETTING COUNTER :-


void resetCounter(WidgetRef ref) {

  ref.read(counterProvider.notifier).state = 0;
}



// STEP 5 : COMPLETE COUNTER APPLICATION :-


// In This Example, We Will Create A Counter App.
//
// We Will:
//
// 1. Display Counter Value.
// 2. Increase Counter.
// 3. Decrease Counter.
// 4. Reset Counter.



final countProvider = StateProvider<int>((ref) {
  return 0;
});


void main() {

  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}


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


class CounterPage extends ConsumerWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    // Watching Counter Value.
    final count = ref.watch(countProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter App'),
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
                    ref.read(countProvider.notifier).state--;
                  },
                  icon: const Icon(Icons.remove),
                ),

                // Increase Button.
                IconButton(
                  onPressed: () {
                    ref.read(countProvider.notifier).state++;
                  },
                  icon: const Icon(Icons.add),
                ),

              ],
            ),

            const SizedBox(height: 15),

            // Reset Button.
            ElevatedButton(
              onPressed: () {
                ref.read(countProvider.notifier).state = 0;
              },
              child: const Text('Reset'),
            ),

          ],
        ),
      ),
    );
  }
}



// STEP 6 : STATEPROVIDER WITH BOOLEAN :-


// StateProvider Can Also Manage Boolean Values.
//
// Example:
//
// We Can Use It To Show Or Hide A Password.


final passwordVisibilityProvider = StateProvider<bool>((ref) {
  return false;
});


// USING BOOLEAN STATE :-


class PasswordPage extends ConsumerWidget {
  const PasswordPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final isVisible = ref.watch(passwordVisibilityProvider);

    return Scaffold(
      body: Center(
        child: IconButton(
          onPressed: () {

            // Changing Password Visibility.
            ref.read(passwordVisibilityProvider.notifier).state =
                !isVisible;
          },

          icon: Icon(
            isVisible ? Icons.visibility : Icons.visibility_off,
          ),
        ),
      ),
    );
  }
}



// STEP 7 : STATEPROVIDER WITH STRING :-


// We Can Also Store And Update String Values.
//
// Example:
//
// Managing Selected Categories.


final categoryProvider = StateProvider<String>((ref) {
  return 'All';
});


// UPDATING STRING STATE :-
//
// ref.read(categoryProvider.notifier).state = 'Technology';
//
// This Changes The Selected Category.



// STEP 8 : IMPORTANT METHODS :-


// ref.watch(provider)
//
// Reads State And Listens For Changes.
//
// The Widget Rebuilds When The State Changes.
//
//
// ref.read(provider)
//
// Reads Current State Without Listening.
//
// Commonly Used Inside Button Callbacks.
//
//
// ref.read(provider.notifier).state
//
// Accesses Or Updates The State Managed By StateProvider.
//
//
// ref.listen(provider, callback)
//
// Listens For State Changes And Performs An Action
// Without Rebuilding The Widget.



// STEP 9 : IMPORTANT RULES :-


// 1. StateProvider Is Designed For Simple Mutable State.
//
// 2. Use ref.watch() To Display State In UI.
//
// 3. Use ref.read() Inside Button Callbacks.
//
// 4. Use .notifier.state To Update State.
//
// 5. StateProvider Is Part Of The Legacy API In Riverpod 3.
//
// 6. Prefer NotifierProvider For New Projects.



// SIMPLE SUMMARY :-


// StateProvider -> Manages Simple Mutable State.
//
// ref.watch() -> Reads And Listens To State.
//
// ref.read() -> Reads State Without Listening.
//
// .notifier.state -> Used To Update State.
//
//
//
// FINAL RULE :-
//
// Use StateProvider To Understand Simple State Management
// In Older Riverpod Projects.
//
// For New Riverpod 3 Projects,
// Prefer NotifierProvider.
