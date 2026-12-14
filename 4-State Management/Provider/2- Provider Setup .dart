// Provider Setup In Flutter :-
//
// Before Using Provider, We Need To Install It
// And Configure It In Our Flutter Project.
//
// We Will Set Up Provider Step By Step.
//
//
// 1. INSTALL PROVIDER
//
// Open pubspec.yaml And Add Provider Under Dependencies.
//
// dependencies:
//   flutter:
//     sdk: flutter
//   provider: ^6.1.5
//
// Run This Command In Terminal:
//
// flutter pub get
//
// Import Provider In Your Dart File:

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


// 2. CREATE A PROVIDER CLASS
//
// Create A Separate File:
//
// lib/providers/counter_provider.dart
//
// ChangeNotifier Allows Us To Notify Widgets
// Whenever Our State Changes.

class CounterProvider extends ChangeNotifier {
  int count = 0;

  void increment() {
    count++;

    // Notify All Listening Widgets.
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


// 3. REGISTER PROVIDER IN MAIN.DART
//
// ChangeNotifierProvider Makes Our Provider
// Available To Its Child Widgets.
//
// We Usually Register It Above MaterialApp.
//
// lib/main.dart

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


// 4. ACCESS PROVIDER IN A SCREEN
//
// Now We Can Access CounterProvider
// From Any Widget Below ChangeNotifierProvider.
//
// context.watch() Listens For State Changes.
// context.read() Accesses Provider Without Listening.

class CounterScreen extends StatelessWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Listen To Provider Changes.
    final counter = context.watch<CounterProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Provider Setup'),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Count: ${counter.count}',
              style: const TextStyle(fontSize: 30),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                // Call Provider Method Without Listening.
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


// 5. USING MULTIPLE PROVIDERS
//
// If Our App Has Multiple Provider Classes,
// We Can Register Them Using MultiProvider.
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


// 6. IMPORTANT PROVIDER SETUP NOTES
//
// - Keep Provider Classes In A Separate Folder.
// - Register Providers Above The Widgets That Need Them.
// - Use context.watch() When UI Needs To Update.
// - Use context.read() To Call Methods.
// - Call notifyListeners() After Updating State.
// - Avoid Creating The Same Provider Multiple Times
//   Unnecessarily.
//
//
// RECOMMENDED FOLDER STRUCTURE :-
//
// lib/
// |
// ├── main.dart
// |
// ├── providers/
// │   └── counter_provider.dart
// |
// └── screens/
//     └── counter_screen.dart
//
//
// SIMPLE RULE :-
//
// Install Provider.
// Create A ChangeNotifier Class.
// Register It With ChangeNotifierProvider.
// Access It Using context.watch() Or context.read().
//
// Now Provider Is Ready To Manage State In Your App.
