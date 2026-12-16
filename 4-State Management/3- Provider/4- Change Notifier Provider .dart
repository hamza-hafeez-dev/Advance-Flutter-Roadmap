// ChangeNotifierProvider In Flutter :-
//
// ChangeNotifierProvider Is Used To Share A ChangeNotifier
// Object With Multiple Widgets.
//
// It Listens For Changes In That Object And Automatically
// Updates The Widgets That Depend On It.
//
// WHY DO WE USE ChangeNotifierProvider?
//
// - To Share State Between Widgets.
// - To Avoid Passing Data Through Multiple Constructors.
// - To Separate State Logic From UI.
// - To Automatically Update Listening Widgets.
//
//
// 1. UNDERSTANDING ChangeNotifierProvider
//
// ChangeNotifierProvider Has Two Main Responsibilities:
//
// ChangeNotifier -> Manages State And Notifies About Changes.
// ChangeNotifierProvider -> Provides That State To Widgets.
//
//
// 2. CREATE A PROVIDER CLASS
//
// First, Create A Class That Extends ChangeNotifier.
// We Will Use A Counter Example.

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CounterProvider extends ChangeNotifier {
  int count = 0;

  // Increase Counter Value.
  void increment() {
    count++;

    // Notify Widgets That The Value Has Changed.
    notifyListeners();
  }

  // Decrease Counter Value.
  void decrement() {
    count--;

    notifyListeners();
  }

  // Reset Counter Value.
  void reset() {
    count = 0;

    notifyListeners();
  }
}


// 3. REGISTER ChangeNotifierProvider
//
// We Need To Register Our Provider Above The Widgets
// That Need Access To It.
//
// Here, We Register It Above MaterialApp.

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => CounterProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CounterScreen(),
    );
  }
}


// 4. ACCESS PROVIDER DATA
//
// We Can Access The Provider Using context.watch().
// It Listens For Changes And Rebuilds The Widget.

class CounterScreen extends StatelessWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final counter = context.watch<CounterProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('ChangeNotifierProvider'),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Count: ${counter.count}',
              style: const TextStyle(
                fontSize: 30,
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                // read() Calls The Method Without Listening.
                context.read<CounterProvider>().increment();
              },
              child: const Text('Increment'),
            ),

            ElevatedButton(
              onPressed: () {
                context.read<CounterProvider>().decrement();
              },
              child: const Text('Decrement'),
            ),

            ElevatedButton(
              onPressed: () {
                context.read<CounterProvider>().reset();
              },
              child: const Text('Reset'),
            ),
          ],
        ),
      ),
    );
  }
}


// 5. USING CONSUMER
//
// Consumer Listens To Provider Changes.
// It Rebuilds Only Its Builder Area When State Changes.
//
// This Helps Keep Unrelated UI Out Of The Rebuild.

class CounterValue extends StatelessWidget {
  const CounterValue({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<CounterProvider>(
      builder: (context, counter, child) {
        return Text(
          'Count: ${counter.count}',
          style: const TextStyle(fontSize: 25),
        );
      },
    );
  }
}


// 6. IMPORTANT ChangeNotifierProvider PROPERTIES
//
// create:
// -> Creates A New Provider Object.
// -> Use It When ChangeNotifierProvider Owns The Object.
//
// Example:
//
// ChangeNotifierProvider(
//   create: (context) => CounterProvider(),
//   child: const MyApp(),
// )
//
//
// ChangeNotifierProvider.value:
// -> Provides An Existing Provider Object.
// -> Use It When You Already Have An Object To Share.
//
// Example:
//
// ChangeNotifierProvider.value(
//   value: existingCounterProvider,
//   child: const MyApp(),
// )
//
// IMPORTANT:
// Do Not Use create To Provide An Existing Object.
// Use .value For Existing Objects To Avoid Incorrect Disposal.


// 7. USING MULTIPLE ChangeNotifierProvider
//
// We Can Register Multiple Providers Using MultiProvider.
//
// Example:
//
// MultiProvider(
//   providers: [
//     ChangeNotifierProvider(
//       create: (context) => CounterProvider(),
//     ),
//
//     ChangeNotifierProvider(
//       create: (context) => UserProvider(),
//     ),
//   ],
//   child: const MyApp(),
// )
//
//
// 8. IMPORTANT POINTS
//
// - Extend ChangeNotifier To Create A Provider Class.
// - Call notifyListeners() After Updating State.
// - Use create To Create A New Provider Object.
// - Use .value To Provide An Existing Object.
// - Use watch() When A Widget Needs Updates.
// - Use read() To Call Methods Without Listening.
// - Use Consumer To Rebuild A Specific Part Of The UI.
//
//
// SIMPLE RULE :-
//
// ChangeNotifier Manages The State.
// ChangeNotifierProvider Shares The State.
// notifyListeners() Notifies Listening Widgets.
//
// This Is How We Use ChangeNotifierProvider
// To Manage And Share State In Flutter.
