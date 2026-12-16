// ProxyProvider :-


// ProxyProvider Allows One Provider To Use Data From Another Provider.
//
// We Use It When One Provider Depends On Another Provider.
//
// For Example :-
//
// UserProvider Stores User Information.
// GreetingProvider Uses User Information To Create A Greeting.
//
//
// BASIC SYNTAX :-
//
// ProxyProvider<SourceProvider, DependentProvider>(
//   update: (context, source, previous) {
//     return DependentProvider(source);
//   },
// )
//
// SourceProvider -> Provider We Depend On.
// DependentProvider -> Provider That Uses Its Data.
// previous -> Previous Instance Of The Dependent Provider.


// FIRST PROVIDER :-
// Stores User Information.

class UserProvider extends ChangeNotifier {
  String name = 'Hamza';

  void updateName(String newName) {
    name = newName;
    notifyListeners();
  }
}


// SECOND CLASS :-
// Uses User Information To Create A Greeting.

class Greeting {
  final String message;

  Greeting(this.message);
}


// SETTING UP PROXYPROVIDER :-


void main() {
  runApp(
    MultiProvider(
      providers: [

        // Register The Source Provider First.

        ChangeNotifierProvider(
          create: (context) => UserProvider(),
        ),

        // ProxyProvider Uses Data From UserProvider.

        ProxyProvider<UserProvider, Greeting>(
          update: (context, user, previous) {
            return Greeting('Welcome, ${user.name}!');
          },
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


// USING PROXYPROVIDER DATA :-


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    // Listen To The Dependent Provider.

    final greeting = context.watch<Greeting>();

    // Read The Source Provider.

    final user = context.read<UserProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('ProxyProvider Example'),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // Display The Updated Greeting.

            Text(
              greeting.message,
              style: const TextStyle(fontSize: 22),
            ),

            const SizedBox(height: 20),

            // Update The Source Provider.

            ElevatedButton(
              onPressed: () {
                user.updateName('Ali');
              },
              child: const Text('Change Name'),
            ),
          ],
        ),
      ),
    );
  }
}


// HOW IT WORKS :-
//
// 1. UserProvider Stores The User Name.
// 2. ProxyProvider Reads Data From UserProvider.
// 3. It Creates An Updated Greeting Object.
// 4. When UserProvider Notifies Listeners, ProxyProvider Updates.
// 5. The Widget Listening To Greeting Gets The New Value.
//
//
// IMPORTANT POINTS :-
//
// 1. Register The Source Provider Before Its ProxyProvider.
// 2. ProxyProvider Updates When Its Source Provider Changes.
// 3. The update Callback Returns The New Dependent Value.
// 4. Use ProxyProvider When One Provider Depends On Another.
//
//
// PROXYPROVIDER WITH CHANGE NOTIFIER :-
//
// If The Dependent Provider Also Needs To Notify Its Own Listeners,
// Use ChangeNotifierProxyProvider Instead.
//
// It Is Useful When The Dependent Provider Has Its Own Mutable State.
//
//
// SIMPLE RULE :-
//
// ProxyProvider -> Creates A Value Using Another Provider's Data.
//
// ChangeNotifierProxyProvider -> Updates A ChangeNotifier
// That Depends On Another Provider.
