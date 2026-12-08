// Ephemeral State And App State :-


// In Flutter, We Manage State Based On Where The Data Is Needed.


// 1. Ephemeral State :-
// Ephemeral State Is Used For Temporary Data Inside A Single Widget.
// It Is Usually Managed With setState().


// Example: Counter

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  int count = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Count: $count'),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  count++;
                });
              },
              child: const Text('Increment'),
            ),
          ],
        ),
      ),
    );
  }
}


// 2. App State :-
// App State Is Data Shared Between Different Widgets Or Screens.
// We Can Manage It Using Provider, Riverpod Or Bloc.


// Example: Cart State Using Provider

class CartProvider extends ChangeNotifier {
  int cartCount = 0;

  void addToCart() {
    cartCount++;
    notifyListeners();
  }
}


// Add Provider In main.dart

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => CartProvider(),
      child: const MyApp(),
    ),
  );
}


// Use App State In Any Screen

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Watch Listens For Changes And Updates The UI.

    final cart = context.watch<CartProvider>();

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Cart Items: ${cart.cartCount}'),

            ElevatedButton(
              onPressed: () {
                // Read Calls The Method Without Listening.

                context.read<CartProvider>().addToCart();
              },
              child: const Text('Add To Cart'),
            ),
          ],
        ),
      ),
    );
  }
}


// IMPORTANT DIFFERENCE :-


// Ephemeral State:
// Used For Temporary UI Data.
// Example: Counter, Password Visibility, Selected Tab.


// App State:
// Used For Data Shared Across The App.
// Example: Cart Items, User Information, App Settings.


// SIMPLE RULE :-
// Use Ephemeral State For One Widget.
// Use App State When Multiple Parts Of The App Need The Same Data.
