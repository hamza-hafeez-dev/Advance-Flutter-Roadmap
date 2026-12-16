// MultiProvider :-


// MultiProvider Allows Us To Register Multiple Providers In One Place.
//
// Instead Of Nesting Multiple Providers, We Can Use MultiProvider
// To Keep Our App Structure Clean And Easy To Manage.
//
//
// WITHOUT MULTIPROVIDER :-
//
// ChangeNotifierProvider(
//   create: (context) => CounterProvider(),
//   child: ChangeNotifierProvider(
//     create: (context) => UserProvider(),
//     child: const MyApp(),
//   ),
// )
//
//
// WITH MULTIPROVIDER :-
//
// MultiProvider(
//   providers: [
//     ChangeNotifierProvider(create: (context) => CounterProvider()),
//     ChangeNotifierProvider(create: (context) => UserProvider()),
//   ],
//   child: const MyApp(),
// )
//
//
// SETTING UP MULTIPLE PROVIDERS :-


import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


// FIRST PROVIDER :-
// Manages Counter State.

class CounterProvider extends ChangeNotifier {
  int count = 0;

  void increment() {
    count++;
    notifyListeners();
  }
}


// SECOND PROVIDER :-
// Manages User Information.

class UserProvider extends ChangeNotifier {
  String name = 'Hamza';

  void updateName(String newName) {
    name = newName;
    notifyListeners();
  }
}


// REGISTERING MULTIPLE PROVIDERS :-
// MultiProvider Makes Both Providers Available To The App.

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => CounterProvider(),
        ),

        ChangeNotifierProvider(
          create: (context) => UserProvider(),
        ),
      ],
      child: const MyApp(),
    ),
  );
}


// MAIN APP :-


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}


// USING MULTIPLE PROVIDERS :-
// We Can Access Different Providers Inside The Same Widget.

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    // Listen To Counter And User State Changes.

    final count = context.watch<CounterProvider>().count;
    final name = context.watch<UserProvider>().name;

    return Scaffold(
      appBar: AppBar(
        title: const Text('MultiProvider Example'),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // Display User Name.

            Text('Welcome, $name'),

            const SizedBox(height: 20),

            // Display Counter Value.

            Text(
              'Count: $count',
              style: const TextStyle(fontSize: 24),
            ),

            const SizedBox(height: 20),

            // Update Counter Value.

            ElevatedButton(
              onPressed: () {
                context.read<CounterProvider>().increment();
              },
              child: const Text('Increment'),
            ),

            // Update User Name.

            ElevatedButton(
              onPressed: () {
                context.read<UserProvider>().updateName('Ali');
              },
              child: const Text('Change Name'),
            ),
          ],
        ),
      ),
    );
  }
}


// IMPORTANT POINTS :-
//
// 1. MultiProvider Registers Multiple Providers Together.
// 2. Each Provider Manages Its Own State.
// 3. We Can Access Any Registered Provider Using Its Type.
// 4. context.watch() Listens For Changes.
// 5. context.read() Accesses A Provider Without Listening.
// 6. We Can Add More Providers Whenever Our App Grows.
//
//
// SIMPLE RULE :-
//
// Use MultiProvider When Your App Needs Multiple Providers.
// It Keeps Provider Setup Clean And Easy To Manage.
