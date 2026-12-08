// Local And Global State :-
//
// In Flutter, State Is The Data That Can Change
// While The User Is Using Our Application.
//
// We Can Manage State In Two Common Ways:
//
// 1. Local State
// 2. Global State
//
// Local State Is Used Inside A Specific Widget.
// Global State Is Shared Between Different Widgets
// Or Screens Of The Application.


// 1. LOCAL STATE :-
//
// Local State Is Data That Is Only Needed
// Inside One Widget Or A Small Part Of The App.
//
// We Usually Manage Local State Using setState().
//
// EXAMPLES :-
//
// Password Visibility.
// Checkbox Value.
// Selected Tab.
// Counter Value.
// Expand Or Collapse Widget.
//
// BASIC SYNTAX :-
//
// setState(() {
//   variable = newValue;
// });
//
// setState() Tells Flutter That The State Has Changed
// And The Widget Needs To Rebuild.


// PRACTICAL EXAMPLE :-
// Password Visibility Using Local State.

class PasswordScreen extends StatefulWidget {
  const PasswordScreen({super.key});

  @override
  State<PasswordScreen> createState() => _PasswordScreenState();
}

class _PasswordScreenState extends State<PasswordScreen> {

  // Local State Variable

  bool isPasswordVisible = false;

  // Toggle Password Visibility

  void togglePassword() {
    setState(() {
      isPasswordVisible = !isPasswordVisible;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text('Local State'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: TextField(
          obscureText: !isPasswordVisible,

          decoration: InputDecoration(
            hintText: 'Enter Password',

            suffixIcon: IconButton(
              onPressed: togglePassword,

              icon: Icon(
                isPasswordVisible
                    ? Icons.visibility
                    : Icons.visibility_off,
              ),
            ),
          ),
        ),
      ),
    );
  }
}


// HOW LOCAL STATE WORKS :-
//
// 1. isPasswordVisible Stores The Current Value.
// 2. Initially, The Password Is Hidden.
// 3. User Presses The Visibility Button.
// 4. togglePassword() Changes The Value.
// 5. setState() Notifies Flutter About The Change.
// 6. Flutter Rebuilds The Widget.
// 7. The Updated Password Visibility Appears.
//
// The State Is Local Because Only This Widget
// Needs To Access And Manage It.


// 2. GLOBAL STATE :-
//
// Global State Is Data That Needs To Be Shared
// Between Different Widgets Or Screens.
//
// Instead Of Creating Separate Variables
// In Every Screen, We Manage Shared Data
// In One Common Place.
//
// EXAMPLES :-
//
// Logged-In User Information.
// Shopping Cart Products.
// App Theme.
// Language Selection.
// User Profile Data.
//
// We Can Manage Global State Using:
//
// Provider.
// Riverpod.
// Bloc.
// Other State Management Solutions.


// 3. GLOBAL STATE USING PROVIDER :-
//
// Provider Is A Popular State Management Package.
//
// It Allows Multiple Widgets To Access
// And Listen To The Same State.
//
// We Usually Use ChangeNotifier To Store
// Shared Data And Notify Widgets When It Changes.
//
// FIRST, ADD PROVIDER IN pubspec.yaml:
//
// dependencies:
//   flutter:
//     sdk: flutter
//   provider: ^6.1.5
//
// Then Run:
//
// flutter pub get
//
// Use The Current Compatible Version If A Newer
// Version Is Available.


// STEP 1: CREATE A GLOBAL STATE CLASS :-
//
// ChangeNotifier Stores Shared Data.
// notifyListeners() Notifies Listening Widgets
// Whenever The Data Changes.

class CartProvider extends ChangeNotifier {

  // Global State Variable

  int cartCount = 0;

  // Add Product

  void addToCart() {
    cartCount++;
    notifyListeners();
  }

  // Remove Product

  void removeFromCart() {

    if (cartCount > 0) {
      cartCount--;
      notifyListeners();
    }
  }
}


// STEP 2: CONNECT PROVIDER WITH THE APP :-
//
// ChangeNotifierProvider Makes CartProvider
// Available To Its Child Widgets.
//
// Usually, We Register It Above MaterialApp
// So Different Screens Can Access The Same State.

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => CartProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ProductScreen(),
    );
  }
}


// STEP 3: ACCESS GLOBAL STATE :-
//
// context.watch<CartProvider>()
// Listens To State Changes And Rebuilds
// The Widget When notifyListeners() Is Called.
//
// context.read<CartProvider>()
// Accesses The Provider Without Listening.
// Useful Inside Button Callbacks.

class ProductScreen extends StatelessWidget {
  const ProductScreen({super.key});

  @override
  Widget build(BuildContext context) {

    // Listen To Cart State

    final cart = context.watch<CartProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Shopping App'),

        actions: [

          // Cart Count Updates Automatically

          Padding(
            padding: const EdgeInsets.all(16),

            child: Center(
              child: Text(
                'Cart: ${cart.cartCount}',
              ),
            ),
          ),
        ],
      ),

      body: Center(
        child: ElevatedButton(
          onPressed: () {

            // Update Global State

            context.read<CartProvider>().addToCart();
          },

          child: const Text('Add To Cart'),
        ),
      ),
    );
  }
}


// STEP 4: ACCESS THE SAME STATE IN ANOTHER SCREEN :-
//
// Different Screens Can Access The Same Provider.
// We Do Not Need To Pass The Cart Count Manually.

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {

    // Listen To The Same Global State

    final cart = context.watch<CartProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Cart'),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Text(
              'Total Products: ${cart.cartCount}',
              style: const TextStyle(fontSize: 22),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                context.read<CartProvider>().removeFromCart();
              },

              child: const Text('Remove Product'),
            ),
          ],
        ),
      ),
    );
  }
}


// HOW GLOBAL STATE WORKS :-
//
// 1. CartProvider Stores The Cart Count.
// 2. ChangeNotifierProvider Makes It Available
//    To The Application's Child Widgets.
// 3. ProductScreen Reads And Updates The Cart Count.
// 4. addToCart() Changes The Value.
// 5. notifyListeners() Notifies Listening Widgets.
// 6. ProductScreen And CartScreen Rebuild
//    When They Are Listening To The Changed State.
//
// Both Screens Use The Same CartProvider Instance.


// 4. LOCAL STATE VS GLOBAL STATE :-
//
// LOCAL STATE:
//
// Used Inside One Widget Or A Small UI Section.
// Usually Managed Using setState().
// Does Not Need To Be Shared.
//
// GLOBAL STATE:
//
// Shared Between Multiple Widgets Or Screens.
// Managed Using A State Management Solution.
// Useful When Different Parts Of The App
// Need Access To The Same Data.


// 5. WHEN TO USE LOCAL OR GLOBAL STATE :-
//
// USE LOCAL STATE WHEN:
//
// 1. Data Is Only Needed In One Widget.
// 2. UI Changes Are Simple.
// 3. Other Screens Do Not Need This Data.
//
// Examples:
// Password Visibility.
// Checkbox.
// Selected Tab.
//
//
// USE GLOBAL STATE WHEN:
//
// 1. Multiple Widgets Need The Same Data.
// 2. Data Is Shared Between Different Screens.
// 3. You Want To Manage Shared Data In One Place.
//
// Examples:
// Authentication.
// Shopping Cart.
// App Theme.
// User Profile.


// 6. IMPORTANT POINTS :-
//
// Local State Does Not Mean A Global Variable.
// Global State Does Not Mean A Dart global Variable.
//
// Local And Global Describe How Widely
// The State Is Used In The Application.
//
// setState() Is Suitable For Simple Local State.
//
// Provider, Riverpod And Bloc Can Manage Shared State.
//
// Do Not Use Global State For Every Variable.
// Keep State Where It Is Actually Needed.
//
// Global State Does Not Automatically Save Data
// After The App Is Closed. Persistent Storage
// Is Needed When Data Must Survive App Restarts.


// SIMPLE RULE :-
//
// Local State  -> Data Used In One Widget.
// Global State -> Data Shared Across Widgets.
//
// setState()  -> Simple Local State.
// Provider    -> Shared State Management.
// Riverpod    -> Flexible State Management.
// Bloc        -> Event And State Based Management.
