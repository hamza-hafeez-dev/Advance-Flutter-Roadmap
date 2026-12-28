// FutureProvider :-


// FutureProvider Is Used To Handle Asynchronous Data.
// It Allows Us To Fetch Data From APIs, Databases, Or Other Sources.
//
// It Automatically Manages:
// 1. Loading State
// 2. Data State
// 3. Error State
//
// We Use FutureProvider When We Need To Get Data Once
// Instead Of Listening To Continuous Changes.


// IMPORTANT SYNTAX :-
//
// final providerName = FutureProvider<DataType>((ref) async {
//   return await someFunction();
// });


// PRACTICAL EXAMPLE :-


// Future Function
// This Function Simulates Fetching User Data.

Future<String> getUserName() async {
  await Future.delayed(const Duration(seconds: 2));

  return 'Hamza';
}


// FutureProvider
//
// FutureProvider Calls The Function And Provides Its Result.

final userNameProvider = FutureProvider<String>((ref) async {
  return await getUserName();
});


// USING FUTUREPROVIDER IN UI :-
//
// ConsumerWidget Gives Us Access To ref.
// ref.watch Listens To Provider Changes.

class UserPage extends ConsumerWidget {
  const UserPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userName = ref.watch(userNameProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('FutureProvider Example'),
      ),

      body: Center(
        child: userName.when(

          // While Data Is Loading
          loading: () => const CircularProgressIndicator(),

          // When Data Is Available
          data: (name) => Text('Welcome $name'),

          // When An Error Occurs
          error: (error, stackTrace) => Text('Error: $error'),
        ),
      ),
    );
  }
}


// IMPORTANT POINTS :-
//
// 1. FutureProvider Is Used For One-Time Async Operations.
// 2. It Automatically Handles Loading, Data, And Error States.
// 3. ref.watch Rebuilds The UI When The Future State Changes.
// 4. Use .when() To Handle Different Async States.
//
//
// SIMPLE RULE :-
//
// Use FutureProvider When You Need To Fetch Data Asynchronously
// And Display Loading, Success, Or Error States In Your UI.
