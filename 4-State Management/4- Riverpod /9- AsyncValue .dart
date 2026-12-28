// AsyncValue :-


// AsyncValue Is Used To Handle The Different States
// Of Asynchronous Data In Riverpod.
//
// It Helps Us Manage Three Main States:
//
// 1. Loading -> Data Is Being Fetched.
// 2. Data    -> Data Has Been Successfully Loaded.
// 3. Error   -> Something Went Wrong.
//
// FutureProvider And StreamProvider Both Return AsyncValue.


/*
  IMPORTANT SYNTAX :-

  final result = ref.watch(provider);

  result.when(
    loading: () => ...,
    data: (value) => ...,
    error: (error, stackTrace) => ...,
  );
*/


// PRACTICAL EXAMPLE :-


// FutureProvider

final userProvider = FutureProvider<String>((ref) async {
  await Future.delayed(const Duration(seconds: 2));

  return 'Hamza';
});


// USING ASYNCVALUE IN UI :-
//
// ref.watch Returns An AsyncValue<String>.
// We Use when() To Handle All Three States.

class UserPage extends ConsumerWidget {
  const UserPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final AsyncValue<String> user = ref.watch(userProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('AsyncValue Example'),
      ),

      body: Center(
        child: user.when(

          // While Data Is Loading
          loading: () => const CircularProgressIndicator(),

          // When Data Is Available
          data: (name) => Text(
            'Welcome $name',
            style: const TextStyle(fontSize: 24),
          ),

          // When An Error Occurs
          error: (error, stackTrace) => Text(
            'Error: $error',
          ),
        ),
      ),
    );
  }
}


// OTHER IMPORTANT METHODS :-


// 1. VALUEORNULL
//
// Returns Data If Available.
// Otherwise, Returns null.

final value = user.valueOrNull;


// 2. HASVALUE
//
// Checks Whether Data Is Available.

if (user.hasValue) {
  print('Data Is Available');
}


// 3. ISLOADING
//
// Checks Whether Data Is Loading.

if (user.isLoading) {
  print('Loading...');
}


// 4. HASERROR
//
// Checks Whether An Error Occurred.

if (user.hasError) {
  print('Something Went Wrong');
}


// IMPORTANT POINTS :-
//
// 1. AsyncValue Represents Async Data States.
// 2. It Is Commonly Used With FutureProvider And StreamProvider.
// 3. when() Handles Loading, Data, And Error States.
// 4. It Helps Keep UI Code Clean And Organized.
//
//
// SIMPLE RULE :-
//
// Use AsyncValue To Manage Loading, Success,
// And Error States Of Asynchronous Data In Riverpod.
