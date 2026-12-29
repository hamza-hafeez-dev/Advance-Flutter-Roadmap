// Family & AutoDispose :-


// FAMILY :-
//
// Family Allows Us To Pass Parameters To A Provider.
// It Creates Separate Provider Instances For Different Parameters.
//
// We Use Family When Data Depends On A Specific Value.
//
// Example:
// Fetch User By ID.
// Fetch Products By Category.
// Search Data By Keyword.


// IMPORTANT SYNTAX :-
//
// final providerName = FutureProvider.family<DataType, ParameterType>(
//   (ref, parameter) async {
//     return await someFunction(parameter);
//   },
// );


// PRACTICAL EXAMPLE :-


// Fetch User By ID

Future<String> getUser(int id) async {
  await Future.delayed(const Duration(seconds: 1));

  return 'User ID: $id';
}


// FutureProvider.family

final userProvider = FutureProvider.family<String, int>((ref, id) async {
  return await getUser(id);
});


// USING FAMILY IN UI :-
//
// Pass The Required ID When Watching The Provider.

class UserPage extends ConsumerWidget {
  const UserPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(userProvider(10));

    return Scaffold(
      body: Center(
        child: user.when(
          loading: () => const CircularProgressIndicator(),
          data: (name) => Text(name),
          error: (error, stackTrace) => Text('Error: $error'),
        ),
      ),
    );
  }
}


// AUTODISPOSE :-
//
// AutoDispose Automatically Cleans Up A Provider
// When It Is No Longer Being Used.
//
// It Helps Avoid Keeping Unnecessary Provider State In Memory.
//
// We Use It For Temporary Data And Screen-Specific State.


// IMPORTANT SYNTAX :-
//
// final providerName = FutureProvider.autoDispose<DataType>(
//   (ref) async {
//     return await someFunction();
//   },
// );


// PRACTICAL EXAMPLE :-


// This Provider Is Disposed When No Longer Used.

final searchProvider = FutureProvider.autoDispose<String>((ref) async {
  await Future.delayed(const Duration(seconds: 2));

  return 'Search Results';
});


// FAMILY WITH AUTODISPOSE :-
//
// We Can Use Both Features Together.
// Family Handles Parameters.
// AutoDispose Handles Cleanup.

final productProvider =
    FutureProvider.autoDispose.family<String, int>((ref, productId) async {
  await Future.delayed(const Duration(seconds: 1));

  return 'Product ID: $productId';
});


// IMPORTANT POINTS :-
//
// 1. Family Allows Us To Pass Parameters To Providers.
// 2. Different Parameters Create Different Provider Instances.
// 3. AutoDispose Cleans Up Unused Provider State.
// 4. Family And AutoDispose Can Be Used Together.
// 5. AutoDispose Does Not Mean Immediate Disposal.
//    Riverpod Waits Until The Provider Is No Longer Used.
//
//
// SIMPLE RULE :-
//
// Use Family When Your Provider Needs Parameters.
// Use AutoDispose When You Want Unused Provider State
// To Be Cleaned Up Automatically.
