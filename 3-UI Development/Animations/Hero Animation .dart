// Hero Animation :-


// Hero Animation Is Used To Create A Smooth Transition
// Of A Widget From One Screen To Another.

// It Is Commonly Used For Images, Products And Profile Pictures.

// When We Tap A Widget On One Screen,
// It Smoothly Moves And Changes Its Size On The Next Screen.


// UNDERSTANDING HERO ANIMATION :-


// Hero Animation Works Between Two Screens.

// Both Widgets Must Have The Same Hero Tag.

// Flutter Uses This Tag To Identify Which Widget
// Should Move From One Screen To Another.


// IMPORTANT PROPERTIES :-


// Hero(
//   tag: 'image',
//   child: Image.asset('assets/image.png'),
// );


// tag   -> Identifies The Widget.
// child -> Widget We Want To Animate.


// BASIC EXAMPLE :-


// SCREEN 1 ( HOME SCREEN ) :-


// This Widget Will Start The Hero Animation.


import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Screen'),
      ),

      body: Center(

        child: GestureDetector(

          // Navigate To The Next Screen.

          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const DetailScreen(),
              ),
            );
          },

          child: Hero(

            // Same Tag Must Be Used On Both Screens.

            tag: 'profile-image',

            child: ClipRRect(
              borderRadius: BorderRadius.circular(15),

              child: Image.network(
                'https://picsum.photos/200',
                height: 150,
                width: 150,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
      ),
    );
  }
}


// SCREEN 2 ( DETAIL SCREEN ) :-


// This Widget Will Receive The Hero Animation.


class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Screen'),
      ),

      body: Center(

        child: Hero(

          // Tag Must Match The Home Screen.

          tag: 'profile-image',

          child: ClipRRect(
            borderRadius: BorderRadius.circular(15),

            child: Image.network(
              'https://picsum.photos/200',
              height: 300,
              width: 300,
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
    );
  }
}


// EXPLANATION OF THE CODE :-


// 1. We Created Two Screens.

// 2. First Screen Contains A Small Image.

// 3. Second Screen Contains The Same Image In A Bigger Size.

// 4. Both Hero Widgets Have The Same Tag.

// 5. GestureDetector Detects The Tap.

// 6. Navigator.push Opens The Detail Screen.

// 7. Flutter Automatically Animates The Image
//    From Its Old Position To Its New Position.


// IMPORTANT VARIATIONS :-


// 1. USING HERO WITH ICONS :-


// Hero(
//   tag: 'my-icon',
//   child: const Icon(
//     Icons.favorite,
//     size: 40,
//   ),
// );


// We Can Also Animate Icons Between Screens.


// 2. USING HERO WITH CONTAINERS :-


// Hero(
//   tag: 'my-container',
//   child: Container(
//     height: 100,
//     width: 100,
//     color: Colors.blue,
//   ),
// );


// We Can Animate Containers Between Screens.


// 3. USING HERO WITH DIFFERENT TAGS :-


// Hero(
//   tag: 'image-1',
//   child: Image.asset('assets/image.png'),
// );


// Every Hero Animation Must Have A Matching Tag
// On The Destination Screen.


// 4. USING FLIGHT SHUTTLE BUILDER :-


// Hero(
//   tag: 'profile-image',

//   flightShuttleBuilder: (
//     flightContext,
//     animation,
//     flightDirection,
//     fromHeroContext,
//     toHeroContext,
//   ) {
//     return Material(
//       color: Colors.transparent,
//       child: Icon(
//         Icons.account_circle,
//         size: 100,
//       ),
//     );
//   },

//   child: const Icon(Icons.account_circle),
// );


// flightShuttleBuilder Allows Us To Customize
// The Widget That Moves During The Hero Animation.


// IMPORTANT RULES :-


// 1. Both Screens Must Have The Same Hero Tag.

// 2. Hero Tags Must Be Unique For Different Hero Widgets
//    In The Same Route.

// 3. Hero Animation Works With Route Navigation.

// 4. Both Hero Widgets Should Have Compatible Content.

// 5. Flutter Automatically Handles The Animation.

// 6. We Don't Need To Create An AnimationController
//    For A Basic Hero Animation.


// SIMPLE RULE :-


// Hero Animation Moves A Widget Between Two Screens.

// Same Tag = Connected Animation.

// Different Tags = No Matching Hero Animation.
