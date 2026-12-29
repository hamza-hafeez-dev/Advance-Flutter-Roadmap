// Riverpod Best Practices :-


// These Practices Help Us Write Clean, Maintainable,
// And Easy-To-Manage Flutter Applications With Riverpod.


// 1. KEEP PROVIDERS OUTSIDE WIDGET CLASSES :-
//
// Define Providers At The Top Level.
// This Makes Them Easy To Reuse Across Your App.

final userNameProvider = Provider<String>((ref) {
  return 'Hamza';
});


// 2. USE ref.watch TO LISTEN TO CHANGES :-
//
// Use ref.watch Inside build() When UI Depends On Provider Data.
// The Widget Rebuilds When The Provider Changes.

class UserPage extends ConsumerWidget {
  const UserPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userName = ref.watch(userNameProvider);

    return Scaffold(
      body: Center(
        child: Text(userName),
      ),
    );
  }
}


// 3. USE ref.read FOR ACTIONS :-
//
// Use ref.read Inside Button Callbacks.
// It Reads Provider Data Without Listening For Changes.

class CounterPage extends ConsumerWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            ref.read(counterProvider.notifier).increment();
          },
          child: const Text('Increment'),
        ),
      ),
    );
  }
}


// 4. USE ref.listen FOR SIDE EFFECTS :-
//
// Use ref.listen For Actions Like:
// Showing SnackBars, Dialogs, Or Navigation.

ref.listen(counterProvider, (previous, next) {
  if (next == 10) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Counter Reached 10')),
    );
  }
});


// 5. KEEP BUSINESS LOGIC OUT OF UI :-
//
// Put State Changes And Business Logic Inside Notifier Classes.
// Keep Widgets Focused On Displaying Data.

class Counter extends Notifier<int> {
  @override
  int build() => 0;

  void increment() {
    state++;
  }
}

final counterProvider = NotifierProvider<Counter, int>(Counter.new);


// 6. USE ASYNCVALUE FOR ASYNC DATA :-
//
// Use AsyncValue To Handle Loading, Data, And Error States.
// Avoid Managing These States Manually.

final userProvider = FutureProvider<String>((ref) async {
  return 'Hamza';
});


// 7. USE FAMILY WHEN DATA NEEDS PARAMETERS :-
//
// Family Helps Create Provider Instances Based On Arguments.

final productProvider =
    FutureProvider.family<String, int>((ref, productId) async {
  return 'Product $productId';
});


// 8. USE AUTODISPOSE FOR TEMPORARY STATE :-
//
// AutoDispose Cleans Up Provider State When It Is No Longer Used.

final searchProvider = FutureProvider.autoDispose<String>((ref) async {
  return 'Search Results';
});


// 9. AVOID UNNECESSARY WATCHING :-
//
// Watch Only The Data That Your Widget Actually Needs.
// Use select() When You Need Only One Part Of A Larger State.

final userAgeProvider = Provider<int>((ref) {
  return 22;
});


// 10. USE PROVIDER SCOPE AT THE APP ROOT :-
//
// ProviderScope Makes Riverpod Providers Available
// Throughout Your Flutter Application.
//
// void main() {
//   runApp(
//     const ProviderScope(
//       child: MyApp(),
//     ),
//   );
// }


// IMPORTANT POINTS :-
//
// 1. Use ref.watch For UI Updates.
// 2. Use ref.read For Actions And One-Time Reads.
// 3. Use ref.listen For Side Effects.
// 4. Keep Business Logic Inside Notifiers.
// 5. Use AsyncValue For Async Operations.
// 6. Use Family When Providers Need Parameters.
// 7. Use AutoDispose For Temporary Provider State.
// 8. Avoid Unnecessary Widget Rebuilds.
//
//
// SIMPLE RULE :-
//
// Keep Providers Reusable, Business Logic Separate,
// And Widgets Focused On UI.
