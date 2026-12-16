// Provider Best Practices :-


// Provider Helps Us Manage State In Flutter Applications.
//
// Following Good Practices Keeps Our Code Clean,
// Easy To Maintain And Better Organized.


// 1. KEEP PROVIDERS SMALL :-
//
// Each Provider Should Manage One Main Responsibility.
//
// Avoid Managing Unrelated Data In A Single Provider.

class CounterProvider extends ChangeNotifier {
  int count = 0;

  void increment() {
    count++;
    notifyListeners();
  }

  void decrement() {
    count--;
    notifyListeners();
  }
}


// 2. KEEP BUSINESS LOGIC INSIDE PROVIDERS :-
//
// Avoid Writing State Management Logic Directly Inside Widgets.
// Keep It Inside The Provider.

class UserProvider extends ChangeNotifier {
  String name = 'Hamza';

  void updateName(String newName) {
    name = newName;
    notifyListeners();
  }
}


// 3. USE READ FOR ACTIONS :-
//
// Use context.read() When You Only Need To Call A Method.
// It Does Not Subscribe The Widget To Changes.

ElevatedButton(
  onPressed: () {
    context.read<CounterProvider>().increment();
  },
  child: const Text('Increment'),
);


// 4. USE WATCH FOR LISTENING :-
//
// Use context.watch() When UI Depends On Provider Data.
// The Widget Rebuilds When The Provider Notifies Listeners.

class CounterText extends StatelessWidget {
  const CounterText({super.key});

  @override
  Widget build(BuildContext context) {
    final count = context.watch<CounterProvider>().count;

    return Text('Count: $count');
  }
}


// 5. USE SELECT WHEN NEEDED :-
//
// Use context.select() When You Only Need One Specific Value.
// It Helps Avoid Rebuilds Caused By Unrelated Changes.

class UserName extends StatelessWidget {
  const UserName({super.key});

  @override
  Widget build(BuildContext context) {
    final name = context.select<UserProvider, String>(
      (provider) => provider.name,
    );

    return Text(name);
  }
}


// 6. AVOID UNNECESSARY notifyListeners() :-
//
// Call notifyListeners() Only When State Actually Changes.
// Avoid Calling It Without A Reason.

class ProfileProvider extends ChangeNotifier {
  String name = 'Hamza';

  void updateName(String newName) {
    if (name == newName) return;

    name = newName;
    notifyListeners();
  }
}


// 7. REGISTER PROVIDERS AT THE RIGHT LEVEL :-
//
// Register Providers Above The Widgets That Need Them.
// Use MultiProvider When Your App Has Multiple Providers.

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


// 8. USE CONSUMER FOR SMALLER REBUILD AREAS :-
//
// Consumer Rebuilds Its Builder Area When The Provider Changes.
// Keep Unrelated UI Outside Consumer.

class CounterScreen extends StatelessWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const Text('My Counter'),

          Consumer<CounterProvider>(
            builder: (context, provider, child) {
              return Text('Count: ${provider.count}');
            },
          ),

          ElevatedButton(
            onPressed: () {
              context.read<CounterProvider>().increment();
            },
            child: const Text('Increment'),
          ),
        ],
      ),
    );
  }
}


// 9. HANDLE ASYNC OPERATIONS PROPERLY :-
//
// Keep API Calls And Other Async Logic Inside Providers.
// Track Loading And Error States So The UI Can Respond.

class DataProvider extends ChangeNotifier {
  bool isLoading = false;
  String? errorMessage;
  List<String> items = [];

  Future<void> loadData() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      // Replace This With Your Actual API Call.

      await Future.delayed(const Duration(seconds: 2));

      items = ['Flutter', 'Dart', 'Provider'];
    } catch (error) {
      errorMessage = 'Something Went Wrong';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}


// 10. DISPOSE RESOURCES PROPERLY :-
//
// If Your Provider Creates Controllers, Streams Or Other Resources,
// Release Them Inside dispose().

class SearchProvider extends ChangeNotifier {
  final TextEditingController controller = TextEditingController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}


// 11. USE CHANGE NOTIFIER PROVIDER CORRECTLY :-
//
// Use create When Provider Should Create And Manage Its Instance.
//
// Use ChangeNotifierProvider.value When Providing An Existing Instance.
// Do Not Use .value To Create A New Provider Instance.


// CREATING A NEW INSTANCE :-

ChangeNotifierProvider(
  create: (context) => CounterProvider(),
  child: const MyApp(),
);


// PROVIDING AN EXISTING INSTANCE :-

// ChangeNotifierProvider.value(
//   value: existingCounterProvider,
//   child: const MyApp(),
// )


// IMPORTANT POINTS :-
//
// 1. Keep Each Provider Focused On One Responsibility.
// 2. Keep State And Business Logic Inside Providers.
// 3. Use read() For Actions And watch() For Listening.
// 4. Use select() When Only One Value Is Needed.
// 5. Avoid Unnecessary notifyListeners() Calls.
// 6. Keep Widget Rebuilds Limited To The Required UI.
// 7. Handle Loading And Error States In Async Operations.
// 8. Dispose Controllers And Other Resources Properly.
//
//
// SIMPLE RULE :-
//
// Keep Providers Small, Widgets Simple And State Updates Clear.
// Good Provider Practices Make Flutter Apps Easier To Maintain.
