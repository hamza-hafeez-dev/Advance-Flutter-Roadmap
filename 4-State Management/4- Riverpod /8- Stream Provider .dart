// StreamProvider :-


// StreamProvider Is Used To Handle Continuous Data Updates.
//
// It Listens To A Stream And Provides New Data Whenever It Changes.
//
// We Commonly Use It For:
// 1. Firebase Firestore Updates
// 2. Authentication State Changes
// 3. Real-Time Database Updates
//
// Unlike FutureProvider, StreamProvider Keeps Listening
// For New Data Instead Of Fetching Data Only Once.


// IMPORTANT SYNTAX :-
//
// final providerName = StreamProvider<DataType>((ref) {
//   return someStream;
// });


// PRACTICAL EXAMPLE :-


// Stream Function
// This Stream Sends A New Number Every Second.

Stream<int> getNumbers() async* {
  for (int i = 1; i <= 5; i++) {
    await Future.delayed(const Duration(seconds: 1));

    yield i;
  }
}


// StreamProvider
//
// It Listens To The Stream And Provides Its Latest Value.

final numberProvider = StreamProvider<int>((ref) {
  return getNumbers();
});


// USING STREAMPROVIDER IN UI :-
//
// ConsumerWidget Gives Us Access To ref.
// ref.watch Listens For Provider Updates.

class NumberPage extends ConsumerWidget {
  const NumberPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final number = ref.watch(numberProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('StreamProvider Example'),
      ),

      body: Center(
        child: number.when(

          // While Waiting For The First Value
          loading: () => const CircularProgressIndicator(),

          // Whenever New Data Arrives
          data: (value) => Text(
            'Number: $value',
            style: const TextStyle(fontSize: 24),
          ),

          // When An Error Occurs
          error: (error, stackTrace) => Text('Error: $error'),
        ),
      ),
    );
  }
}


// IMPORTANT POINTS :-
//
// 1. StreamProvider Listens To A Stream.
// 2. It Updates The UI When New Data Arrives.
// 3. It Handles Loading, Data, And Error States.
// 4. ref.watch Listens For Provider Changes.
// 5. It Is Useful For Real-Time Data Updates.
//
//
// FUTUREPROVIDER VS STREAMPROVIDER :-
//
// FutureProvider -> Fetches Data Once.
// StreamProvider -> Listens For Continuous Updates.
//
//
// SIMPLE RULE :-
//
// Use FutureProvider For One-Time Data Fetching.
// Use StreamProvider When Data Can Change Over Time.
