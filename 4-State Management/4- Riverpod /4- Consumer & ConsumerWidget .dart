// Consumer & ConsumerWidget :-


// In Riverpod, We Use Consumer And ConsumerWidget
// To Access Providers Inside Flutter Widgets.
//
// Both Allow Us To Use ref.watch() And Listen
// To Changes In Provider Data.
//
// The Main Difference Is How We Use Them.
//
// Consumer -> Used Inside A Specific Part Of A Widget.
//
// ConsumerWidget -> Used When The Entire Widget
//                   Needs Access To Riverpod.
//
//
// WHY DO WE USE THEM :-
//
// 1. To Access Provider Data.
// 2. To Listen For Provider Changes.
// 3. To Rebuild Widgets When Data Changes.
// 4. To Avoid Unnecessary Widget Rebuilds.
// 5. To Keep Our Code Clean And Organized.



// PART 1 : CONSUMER :-


// Consumer Is A Widget Provided By Riverpod.
//
// We Can Use It Inside StatelessWidget Or Other Widgets
// When Only A Specific Part Needs Riverpod.
//
// It Provides A builder Function.
//
// The builder Function Gives Us Three Parameters:
//
// context -> BuildContext.
// ref     -> Used To Access Providers.
// child   -> Optional Widget That Does Not Need To Rebuild.
//
//
// SYNTAX :-
//
// Consumer(
//   builder: (context, ref, child) {
//     return YourWidget();
//   },
// );



// CREATING A PROVIDER :-


final nameProvider = Provider<String>((ref) {
  return 'Hamza';
});



// USING CONSUMER :-


class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text('Consumer Example'),
      ),

      body: Center(

        // Consumer Gives Access To ref.
        child: Consumer(
          builder: (context, ref, child) {

            // Accessing Provider Data.
            final name = ref.watch(nameProvider);

            return Text(
              'Hello $name',
              style: const TextStyle(
                fontSize: 24,
              ),
            );
          },
        ),
      ),
    );
  }
}



// UNDERSTANDING CONSUMER :-


// Consumer Creates A Separate Area
// Where We Can Access Riverpod Providers.
//
// Only The Consumer Area Needs To Rebuild
// When Its Watched Provider Changes.
//
// We Do Not Need To Convert The Entire
// Parent Widget Into ConsumerWidget.
//
//
// IMPORTANT :-
//
// Use Consumer When Only A Small Part
// Of Your Widget Needs Riverpod.



// PART 2 : CONSUMERWIDGET :-


// ConsumerWidget Is A Special Widget Provided By Riverpod.
//
// It Works Like StatelessWidget,
// But It Also Gives Us Access To WidgetRef.
//
// We Can Directly Access Providers
// Inside Its build() Method.
//
//
// SYNTAX :-
//
// class MyWidget extends ConsumerWidget {
//   const MyWidget({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final data = ref.watch(providerName);
//
//     return YourWidget();
//   }
// }



// USING CONSUMERWIDGET :-


class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    // Accessing Provider Data.
    final name = ref.watch(nameProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('ConsumerWidget Example'),
      ),

      body: Center(
        child: Text(
          'Welcome $name',
          style: const TextStyle(
            fontSize: 24,
          ),
        ),
      ),
    );
  }
}



// PART 3 : CONSUMER VS CONSUMERWIDGET :-


// CONSUMER :-
//
// 1. A Widget Used Inside Another Widget.
// 2. Works Inside StatelessWidget And StatefulWidget.
// 3. Provides ref Through Its builder Function.
// 4. Useful When Only A Small Part Needs Riverpod.
//
//
// CONSUMERWIDGET :-
//
// 1. A Widget Class Provided By Riverpod.
// 2. Works Like StatelessWidget.
// 3. Provides ref Directly Inside build().
// 4. Useful When The Entire Widget Needs Riverpod.
//
//
// IMPORTANT DIFFERENCE :-
//
// Consumer -> Access Riverpod Inside A Specific Area.
//
// ConsumerWidget -> Access Riverpod Inside The
//                   Entire Widget Class.



// PART 4 : COMPLETE FLUTTER EXAMPLE :-


// In This Example, We Will Use Both Consumer
// And ConsumerWidget In The Same Application.
//
// First, We Create A Provider.
// Then We Access It Using Both Approaches.



import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


// Creating Provider.


final userNameProvider = Provider<String>((ref) {
  return 'Hamza';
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
      home: HomePage(),
    );
  }
}


// Home Page Using StatelessWidget And Consumer.


class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text('Riverpod Example'),
      ),

      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          // Using Consumer.
          Consumer(
            builder: (context, ref, child) {

              final name = ref.watch(userNameProvider);

              return Text(
                'Hello $name',
                style: const TextStyle(
                  fontSize: 22,
                ),
              );
            },
          ),

          const SizedBox(height: 20),

          // Using Another Widget.
          const ProfileSection(),
        ],
      ),
    );
  }
}


// Profile Section Using ConsumerWidget.


class ProfileSection extends ConsumerWidget {
  const ProfileSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final name = ref.watch(userNameProvider);

    return Text(
      'Profile: $name',
      style: const TextStyle(
        fontSize: 18,
      ),
    );
  }
}



// PART 5 : UNDERSTANDING REF.WATCH() :-


// Both Consumer And ConsumerWidget
// Give Us Access To ref.
//
// We Use ref.watch() To Read Provider Data
// And Listen For Changes.
//
//
// SYNTAX :-
//
// final data = ref.watch(providerName);
//
//
// HOW IT WORKS :-
//
// 1. Widget Watches A Provider.
// 2. Riverpod Tracks That Dependency.
// 3. Provider Data Changes.
// 4. The Related Consumer Or ConsumerWidget Rebuilds.
//
//
// IMPORTANT :-
//
// ref.watch() Is Used When Our UI Depends On Provider Data.



// PART 6 : USING CHILD IN CONSUMER :-


// Consumer Also Provides An Optional child Parameter.
//
// We Can Use It For Widgets That Do Not Need To Rebuild
// When The Watched Provider Changes.
//
//
// EXAMPLE :-


class ConsumerChildExample extends StatelessWidget {
  const ConsumerChildExample({super.key});

  @override
  Widget build(BuildContext context) {

    return Consumer(
      child: const Icon(
        Icons.person,
        size: 40,
      ),

      builder: (context, ref, child) {

        final name = ref.watch(nameProvider);

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [

            Text(name),

            // This Child Is Not Recreated By Consumer.
            child!,
          ],
        );
      },
    );
  }
}



// IMPORTANT RULES :-


// 1. Use Consumer When Only A Specific Part
//    Of Your Widget Needs Riverpod.
//
// 2. Use ConsumerWidget When The Entire Widget
//    Needs Access To Riverpod.
//
// 3. Both Provide Access To ref.watch().
//
// 4. Both Can Listen To Provider Changes.
//
// 5. Consumer Can Be Used Inside StatelessWidget.
//
// 6. ConsumerWidget Does Not Require StatefulWidget.
//
// 7. Use ProviderScope Above Your Root Application.



// SIMPLE SUMMARY :-


// Consumer -> A Widget That Provides Access To ref
//              Inside Its builder Function.
//
// ConsumerWidget -> A Widget Class That Provides
//                   Access To ref Inside build().
//
// ref.watch() -> Reads And Listens To Provider Changes.
//
// child -> An Optional Widget Passed To Consumer
//          That Does Not Need To Rebuild.
//
//
// FINAL RULE :-
//
// Use Consumer For A Specific Part Of The UI.
//
// Use ConsumerWidget When The Whole Widget
// Needs Riverpod.
