// Types Of State In Flutter :-
//
// In Flutter, State Is The Data That Can Change
// During The Usage Of Our Application.
//
// We Usually Divide State Into Two Main Types:
//
// 1. Ephemeral State ( Local State )
// 2. App State ( Shared State )
//
// Understanding These Types Helps Us Choose
// The Right Way To Manage Data In Our Application.


// 1. EPHEMERAL STATE ( LOCAL STATE ) :-
//
// Local State Is Used Inside A Single Widget
// Or A Small Part Of The Application.
//
// It Does Not Need To Be Shared With Other Screens.
//
// EXAMPLES :-
//
// Counter Value.
// Password Visibility.
// Checkbox Selection.
// Selected Tab.
// Expanded Or Collapsed Widget.
//
// We Can Manage Local State Using setState().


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

  // Change Password Visibility

  void togglePassword() {
    setState(() {
      isPasswordVisible = !isPasswordVisible;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text('Password Visibility'),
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


// HOW IT WORKS :-
//
// 1. isPasswordVisible Stores The Visibility State.
// 2. Initially, The Password Is Hidden.
// 3. User Presses The Visibility Button.
// 4. togglePassword() Changes The Boolean Value.
// 5. setState() Tells Flutter To Rebuild The Widget.
// 6. The Password Visibility Updates On The Screen.
//
// This Is Local State Because It Is Only Used
// Inside The PasswordScreen.


// 2. APP STATE ( SHARED STATE ) :-
//
// App State Is Data That Needs To Be Shared
// Between Multiple Widgets Or Screens.
//
// It Is Also Called Shared Or Global State.
//
// EXAMPLES :-
//
// Logged-In User Information.
// Shopping Cart Products.
// App Theme Mode.
// Language Selection.
// User Profile Data.
//
// We Usually Use State Management Solutions
// Like Provider, Riverpod Or Bloc To Manage App State.


// UNDERSTANDING SHARED STATE :-
//
// Imagine We Have A Shopping App.
//
// We Add A Product On The Product Screen.
// The Same Product Should Appear In The Cart Screen.
//
// Both Screens Need Access To The Same Data.
//
// This Is A Good Example Of App State.


// SIMPLE SHARED STATE EXAMPLE :-
//
// ChangeNotifier Allows Us To Notify Widgets
// When Our Shared Data Changes.

import 'package:flutter/material.dart';

class CartProvider extends ChangeNotifier {

  // Shared State Variable

  int cartCount = 0;

  // Add Product To Cart

  void addToCart() {
    cartCount++;

    // Notify Listening Widgets

    notifyListeners();
  }

  // Remove Product From Cart

  void removeFromCart() {

    if (cartCount > 0) {
      cartCount--;
      notifyListeners();
    }
  }
}


// NOTE :-
//
// CartProvider Is A Shared State Class.
// ChangeNotifier Notifies Listening Widgets
// Whenever Its Data Changes.
//
// This Example Shows The Shared State Logic.
// Provider Package Is Needed To Connect It
// With Widgets Using context.watch() Or Consumer.


// 3. LOCAL STATE VS APP STATE :-
//
// LOCAL STATE :-
//
// Used Inside A Single Widget.
// Usually Managed With setState().
// Does Not Need To Be Shared.
//
// APP STATE :-
//
// Shared Between Multiple Widgets Or Screens.
// Managed Using State Management Solutions.
// Useful For Data Used Across The Application.


// 4. WHEN TO USE WHICH STATE :-
//
// Use Local State When :-
//
// 1. Data Is Only Needed In One Widget.
// 2. Data Does Not Need To Be Shared.
// 3. UI Changes Are Simple.
//
// Examples:
// Password Visibility, Checkbox, Counter.
//
//
// Use App State When :-
//
// 1. Multiple Widgets Need The Same Data.
// 2. Data Must Be Available Across Screens.
// 3. Application Data Needs Central Management.
//
// Examples:
// Authentication, Shopping Cart, Theme.

// 5. IMPORTANT POINTS :-
//
// Local State And App State Are Not Different
// Types Of Dart Variables.
//
// They Describe Where State Is Used
// And How Widely It Needs To Be Shared.
//
// Not Every Variable Needs A State Management Package.
//
// Use setState() For Simple Local State.
//
// Use Provider, Riverpod Or Bloc When Shared
// State Needs To Be Managed Across Widgets.
//
// Choose State Management Based On
// Your Application's Requirements.


// SIMPLE RULE :-
//
// Local State -> Used Inside A Small Part Of The App.
//
// App State -> Shared Across Multiple Widgets Or Screens.
//
// setState() -> Manages Simple Local State.
//
// Provider / Riverpod / Bloc -> Manage Shared State.
