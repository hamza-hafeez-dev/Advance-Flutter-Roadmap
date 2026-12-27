// Provider & ProviderContainer :-


// In Riverpod, Provider And ProviderContainer Work Together
// To Provide And Manage Data.
//
// Provider Defines What Data We Want To Provide.
//
// ProviderContainer Stores And Manages The Actual State
// Of Those Providers.
//
//
// UNDERSTANDING THE CONCEPT :-
//
// Provider -> Defines The Data Or Logic.
//
// ProviderContainer -> Stores The Provider States.
//
// ProviderScope -> Creates A ProviderContainer
//                  And Makes It Available In Flutter.
//
//
// IMPORTANT POINT :-
//
// A Provider Does Not Store Its Own State.
//
// Its State Is Stored Inside ProviderContainer.
//
// This Allows Multiple Widgets To Access
// The Same Provider Data.



// PART 1 : PROVIDER :-


// Provider Is Used To Provide Data To Different Widgets.
//
// We Can Use It To Share Values Without Passing Them
// Manually Through Constructors.
//
// Providers Are Usually Created Outside Widget Classes.
//
//
// SYNTAX :-
//
// final providerName = Provider<DataType>((ref) {
//   return value;
// });
//
//
// CREATING A STRING PROVIDER :-


final nameProvider = Provider<String>((ref) {
  return 'Hamza';
});


// nameProvider -> Provider Name.
// Provider<String> -> Provider Returns String Data.
// ref -> Used To Interact With Other Providers.
// return -> Returns The Value Provided By This Provider.



// CREATING DIFFERENT TYPES OF PROVIDERS :-


// INT PROVIDER :-


final ageProvider = Provider<int>((ref) {
  return 22;
});


// BOOL PROVIDER :-


final isLoggedInProvider = Provider<bool>((ref) {
  return true;
});


// LIST PROVIDER :-


final skillsProvider = Provider<List<String>>((ref) {
  return [
    'Flutter',
    'Dart',
    'Firebase',
  ];
});



// PART 2 : PROVIDERCONTAINER :-


// ProviderContainer Is A Class In Riverpod.
//
// It Stores And Manages The States Of Providers.
//
// We Can Use It To Access Provider Data
// Without Using Flutter Widgets.
//
//
// CREATING A PROVIDERCONTAINER :-


void main() {

  final container = ProviderContainer();

  // Reading Provider Values.
  final name = container.read(nameProvider);
  final age = container.read(ageProvider);

  print(name);
  print(age);

  // Releasing Container Resources.
  container.dispose();
}


// OUTPUT :-
//
// Hamza
// 22
//
//
// IMPORTANT :-
//
// container.read() Gets The Current Provider Value.
//
// container.dispose() Releases The Resources
// Managed By The Container.
//
// Always Dispose A Manually Created Container
// When It Is No Longer Needed.



// PART 3 : HOW PROVIDER AND PROVIDERCONTAINER WORK TOGETHER :-


// 1. We Create A Provider.
// 2. We Create A ProviderContainer.
// 3. Container Stores The Provider State.
// 4. We Use container.read() To Access Its Value.
//
//
// EXAMPLE :-


final cityProvider = Provider<String>((ref) {
  return 'Bahawalpur';
});


void readCity() {

  final container = ProviderContainer();

  final city = container.read(cityProvider);

  print(city);

  container.dispose();
}



// PART 4 : PROVIDERSCOPE :-


// In Flutter Applications, We Normally Do Not
// Create ProviderContainer Manually.
//
// Instead, We Use ProviderScope.
//
// ProviderScope Automatically Creates A ProviderContainer
// And Makes It Available Throughout The Widget Tree.
//
//
// SYNTAX :-
//
// runApp(
//   ProviderScope(
//     child: MyApp(),
//   ),
// );



// PART 5 : ACCESSING PROVIDERS IN FLUTTER :-


// We Can Use ConsumerWidget To Access Provider Data.
//
// WidgetRef Allows Us To Read Or Watch Providers.
//
//
// COMPLETE FLUTTER EXAMPLE :-


import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


// Creating Provider.


final userNameProvider = Provider<String>((ref) {
  return 'Hamza';
});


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


// Home Page.


class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    // Accessing Provider Data.
    final userName = ref.watch(userNameProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Riverpod Example'),
      ),
      body: Center(
        child: Text(
          'Welcome $userName',
          style: const TextStyle(
            fontSize: 24,
          ),
        ),
      ),
    );
  }
}



// PART 6 : PROVIDERCONTAINER VS PROVIDERSCOPE :-


// ProviderContainer :-
//
// A Normal Dart Class.
//
// Stores And Manages Provider States.
//
// Can Be Used Outside Flutter Widgets.
//
// Commonly Used In Pure Dart Applications And Tests.
//
//
// ProviderScope :-
//
// A Flutter Widget.
//
// Creates A ProviderContainer Internally.
//
// Makes Providers Available To The Widget Tree.
//
// Commonly Used At The Root Of Flutter Applications.
//
//
// IMPORTANT DIFFERENCE :-
//
// ProviderContainer -> Manages Provider States.
//
// ProviderScope -> Makes ProviderContainer Available
//                   Inside Flutter Widgets.



// PART 7 : IMPORTANT RULES :-


// 1. Providers Are Usually Declared Outside Widget Classes.
//
// 2. ProviderContainer Stores Provider States.
//
// 3. ProviderScope Creates A Container Automatically.
//
// 4. Use ProviderScope In Flutter Applications.
//
// 5. Use ProviderContainer For Pure Dart Usage And Testing.
//
// 6. Avoid Creating Multiple Containers Unnecessarily.
//
// 7. Each Container Has Its Own Provider State.



// SIMPLE SUMMARY :-


// Provider -> Defines The Data Or Logic.
//
// ProviderContainer -> Stores And Manages Provider States.
//
// ProviderScope -> Creates And Provides A Container
//                  To The Flutter Widget Tree.
//
// ref.watch() -> Reads And Listens To Provider Changes.
//
// container.read() -> Reads Provider Data Outside Widgets.
//
//
// FINAL RULE :-
//
// Provider Defines The Data.
//
// ProviderContainer Manages The Data.
//
// ProviderScope Connects Riverpod With Flutter.
