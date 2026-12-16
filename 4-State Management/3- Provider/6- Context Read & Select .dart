// context.read() And context.select() In Provider :-
//
// Provider Gives Us Different Ways To Access State.
// Two Useful Methods Are:
//
// 1. context.read()
// 2. context.select()
//
// context.read() -> Accesses Provider Without Listening.
// context.select() -> Listens To A Specific Part Of State.
//
//
// 1. CREATE A PROVIDER CLASS
//
// We Will Use A User Example To Understand Both Methods.

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class UserProvider extends ChangeNotifier {
  String name = 'Hamza';
  int age = 22;
  bool isOnline = false;

  void updateName(String newName) {
    name = newName;
    notifyListeners();
  }

  void updateAge() {
    age++;
    notifyListeners();
  }

  void toggleOnline() {
    isOnline = !isOnline;
    notifyListeners();
  }
}


// 2. SET UP PROVIDER
//
// Register UserProvider Above The Widgets
// That Need Access To It.

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => UserProvider(),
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
      home: UserScreen(),
    );
  }
}


// 3. UNDERSTANDING context.read()
//
// context.read() Gets Provider Data Without Listening.
// It Does Not Rebuild The Widget When State Changes.
//
// We Usually Use It Inside Button Callbacks
// To Call Provider Methods.
//
// SYNTAX:
//
// context.read<ProviderClass>().methodName();
//
// EXAMPLE:

class UserScreen extends StatelessWidget {
  const UserScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('context.read Example'),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                // Call Provider Method Without Listening.
                context.read<UserProvider>().updateAge();
              },
              child: const Text('Increase Age'),
            ),

            ElevatedButton(
              onPressed: () {
                context.read<UserProvider>().toggleOnline();
              },
              child: const Text('Toggle Online'),
            ),
          ],
        ),
      ),
    );
  }
}


// 4. UNDERSTANDING context.select()
//
// context.select() Listens To A Specific Value
// From The Provider Instead Of The Entire Object.
//
// The Widget Rebuilds Only When The Selected Value Changes.
//
// SYNTAX:
//
// final value = context.select<ProviderClass, DataType>(
//   (provider) => provider.property,
// );
//
// EXAMPLE:

class UserNameWidget extends StatelessWidget {
  const UserNameWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final name = context.select<UserProvider, String>(
      (provider) => provider.name,
    );

    return Text(
      'Name: $name',
      style: const TextStyle(fontSize: 25),
    );
  }
}

// This Widget Only Listens To The Name Property.
// Changes To Age Or Online Status Do Not Rebuild It.


// 5. PRACTICAL EXAMPLE WITH MULTIPLE VALUES
//
// We Can Use context.select() To Listen
// To Different Properties In Separate Widgets.

class UserAgeWidget extends StatelessWidget {
  const UserAgeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final age = context.select<UserProvider, int>(
      (provider) => provider.age,
    );

    return Text(
      'Age: $age',
      style: const TextStyle(fontSize: 25),
    );
  }
}

class UserStatusWidget extends StatelessWidget {
  const UserStatusWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final isOnline = context.select<UserProvider, bool>(
      (provider) => provider.isOnline,
    );

    return Text(
      isOnline ? 'Online' : 'Offline',
      style: const TextStyle(fontSize: 25),
    );
  }
}


// 6. COMPLETE SCREEN
//
// These Widgets Listen To Their Own Selected Values.
// Updating One Property Does Not Rebuild Every Widget.

class UserDetailsScreen extends StatelessWidget {
  const UserDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Read And Select'),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const UserNameWidget(),
            const UserAgeWidget(),
            const UserStatusWidget(),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                context.read<UserProvider>().updateName('Ali');
              },
              child: const Text('Change Name'),
            ),

            ElevatedButton(
              onPressed: () {
                context.read<UserProvider>().updateAge();
              },
              child: const Text('Increase Age'),
            ),

            ElevatedButton(
              onPressed: () {
                context.read<UserProvider>().toggleOnline();
              },
              child: const Text('Toggle Status'),
            ),
          ],
        ),
      ),
    );
  }
}


// 7. DIFFERENCE BETWEEN read() AND select()
//
// context.read():
// - Gets Provider Data Without Listening.
// - Does Not Rebuild The Widget.
// - Best For Calling Methods In Callbacks.
//
// context.select():
// - Listens To A Specific Property.
// - Rebuilds When That Selected Value Changes.
// - Helps Avoid Unnecessary Rebuilds.
//
// IMPORTANT:
// context.read() Should Not Be Used To Display
// Data That Must Update When Provider State Changes.
//
// context.select() Is Best When A Widget
// Only Needs One Or A Few Provider Values.
//
//
// SIMPLE RULE :-
//
// read()   -> Access Data Without Listening.
// select() -> Listen To Specific Data.
//
// Use read() For Actions And select() For UI Updates.
