// Consumer And context.watch() In Provider :-
//
// Provider Gives Us Different Ways To Listen For State Changes.
// Two Common Ways Are:
//
// 1. context.watch()
// 2. Consumer
//
// Both Listen To Provider Changes And Update The UI.
// The Main Difference Is Which Part Of The Widget Tree Rebuilds.

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


// 1. CREATE A PROVIDER CLASS
//
// We Will Use A Counter Example.
// ChangeNotifier Allows Us To Notify Widgets About Changes.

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
}


// 2. SET UP PROVIDER
//
// Register CounterProvider Above The Widgets
// That Need Access To It.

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


// 3. USING context.watch()
//
// context.watch() Listens To Provider Changes.
// When The Provider Notifies About A Change,
// The Widget Using watch() Rebuilds.
//
// SYNTAX:
//
// final data = context.watch<ProviderClass>();

class CounterScreen extends StatelessWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Listen To CounterProvider Changes.
    final counter = context.watch<CounterProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('context.watch Example'),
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
          ],
        ),
      ),
    );
  }
}


// 4. USING Consumer
//
// Consumer Also Listens To Provider Changes.
// It Rebuilds Only Its Builder Area When State Changes.
//
// SYNTAX:
//
// Consumer<ProviderClass>(
//   builder: (context, provider, child) {
//     return YourWidget();
//   },
// )

class ConsumerExample extends StatelessWidget {
  const ConsumerExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Consumer Example'),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Consumer<CounterProvider>(
              builder: (context, counter, child) {
                return Text(
                  'Count: ${counter.count}',
                  style: const TextStyle(fontSize: 30),
                );
              },
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                context.read<CounterProvider>().increment();
              },
              child: const Text('Increment'),
            ),
          ],
        ),
      ),
    );
  }
}


// 5. UNDERSTANDING Consumer PARAMETERS
//
// Consumer Has Three Main Parameters:
//
// context  -> Current Build Context.
// provider -> The Object We Are Listening To.
// child    -> An Optional Widget That Does Not Need Rebuilding.
//
// Example:

class ConsumerWithChild extends StatelessWidget {
  const ConsumerWithChild({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<CounterProvider>(
      child: const Text('This Widget Does Not Need Provider Data'),

      builder: (context, counter, child) {
        return Column(
          children: [
            Text('Count: ${counter.count}'),

            // Reuses The Child Widget.
            if (child != null) child,
          ],
        );
      },
    );
  }
}


// 6. DIFFERENCE BETWEEN watch() AND Consumer
//
// context.watch():
// - Listens To Provider Changes.
// - Rebuilds The Widget That Uses watch().
// - Simple To Use Inside build().
//
// Consumer:
// - Also Listens To Provider Changes.
// - Rebuilds Its Builder Area.
// - Useful When Only A Small Part Of UI Needs Updates.
//
//
// 7. WHEN SHOULD WE USE THEM?
//
// Use context.watch():
// - When Most Of The Widget Needs Provider Data.
// - When You Want Simple And Clean Code.
//
// Use Consumer:
// - When Only A Small Part Of The UI Needs Updates.
// - When You Want To Keep Unrelated UI Outside The Rebuild Area.
//
// IMPORTANT:
// Both Can Listen To The Same Provider.
// Choose The One That Keeps Your Widget Code Simple.


// SIMPLE RULE :-
//
// watch() -> Listen And Rebuild The Widget Using It.
// Consumer -> Listen And Rebuild Its Builder Area.
// read() -> Access Provider Without Listening.
//
// Use watch() Or Consumer When Your UI Needs
// To Update Whenever Provider State Changes.
