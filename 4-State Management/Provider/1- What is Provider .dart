// What Is Provider In Flutter :-
//
// Provider Is A State Management Package In Flutter.
// It Helps Us Share Data Between Different Widgets.
//
// With Provider, We Can Manage State In One Place
// And Access That State From Multiple Widgets.
//
// WHY DO WE USE PROVIDER?
//
// - To Share Data Between Widgets.
// - To Avoid Passing Data Through Many Constructors.
// - To Keep State Logic Separate From UI.
// - To Make Large Apps Easier To Manage.
//
//
// 1. INSTALL PROVIDER
//
// Add Provider To Your pubspec.yaml File:
//
// dependencies:
//   flutter:
//     sdk: flutter
//   provider: ^6.1.5
//
// Then Run:
//
// flutter pub get
//
//
// 2. UNDERSTANDING PROVIDER
//
// Provider Mainly Uses These Important Parts:
//
// ChangeNotifier
// -> Stores Data And Notifies Widgets When Data Changes.
//
// ChangeNotifierProvider
// -> Makes An Object Available To Its Child Widgets.
//
// Consumer
// -> Listens For Changes And Rebuilds Its UI.
//
// context.watch()
// -> Gets Data And Listens For Changes.
//
// context.read()
// -> Gets Data Without Listening For Changes.
//
//
// 3. CREATE A MODEL CLASS
//
// We Usually Create A Separate Class To Manage Our State.
// Here, We Will Create A Simple Counter.

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CounterProvider extends ChangeNotifier {
  int count = 0;

  void increment() {
    count++;

    // Notify Listening Widgets That Data Has Changed.
    notifyListeners();
  }

  void decrement() {
    count--;

    notifyListeners();
  }

  void reset() {
    count = 0;

    notifyListeners();
  }
}


// 4. PROVIDE STATE TO THE APP
//
// ChangeNotifierProvider Makes CounterProvider
// Available To All Its Child Widgets.
//
// We Usually Add It Above MaterialApp.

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


// 5. ACCESS PROVIDER DATA
//
// We Can Use context.watch() To Listen For State Changes.
// Whenever The Count Changes, This Widget Rebuilds.

class CounterScreen extends StatelessWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final counter = context.watch<CounterProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Provider Example'),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Counter Value'),

            Text(
              '${counter.count}',
              style: const TextStyle(
                fontSize: 35,
                fontWeight: FontWeight.bold,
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


// 6. UNDERSTANDING watch() AND read()
//
// context.watch()
// -> Listens For Changes And Rebuilds The Widget.
//
// context.read()
// -> Accesses Provider Without Listening.
// -> Useful Inside Button Callbacks.
//
// Example:
//
// final count = context.watch<CounterProvider>().count;
//
// context.read<CounterProvider>().increment();
//
// IMPORTANT:
// Do Not Use watch() Inside Button Callbacks.
// Use read() When You Only Need To Call A Method.


// 7. USING CONSUMER
//
// Consumer Listens To Provider Changes.
// Only Its Builder Area Needs To Rebuild.
//
// This Is Useful When We Want To Avoid
// Rebuilding The Entire Parent Widget.

class ConsumerExample extends StatelessWidget {
  const ConsumerExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Consumer<CounterProvider>(
          builder: (context, counter, child) {
            return Text(
              'Count: ${counter.count}',
              style: const TextStyle(fontSize: 25),
            );
          },
        ),
      ),
    );
  }
}


// 8. MULTIPLE PROVIDERS
//
// We Can Manage Multiple State Classes
// Using MultiProvider.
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
//       create: (context) => AnotherProvider(),
//     ),
//   ],
//   child: const MyApp(),
// )


// SIMPLE RULE :-
//
// ChangeNotifier -> Manages State.
// notifyListeners() -> Notifies Listening Widgets.
// ChangeNotifierProvider -> Shares State With Widgets.
// context.watch() -> Listens For Changes.
// context.read() -> Accesses State Without Listening.
// Consumer -> Rebuilds A Specific Part Of The UI.
//
// Provider Helps Us Share And Manage State
// Without Passing Data Through Every Widget.
