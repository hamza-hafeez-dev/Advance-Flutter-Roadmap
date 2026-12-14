// SetState Limitations :-
//
// setState Is Simple And Useful For Managing Local State.
// But As Our App Grows, Managing Everything With setState
// Can Become Difficult.
//
// IMPORTANT LIMITATIONS OF setState :-
//
// 1. TOO MANY REBUILDS
//
// setState Rebuilds The Widget's Subtree.
// Frequent State Changes Can Cause Unnecessary Rebuilds.

class CounterExample extends StatefulWidget {
  const CounterExample({super.key});

  @override
  State<CounterExample> createState() => _CounterExampleState();
}

class _CounterExampleState extends State<CounterExample> {
  int count = 0;

  @override
  Widget build(BuildContext context) {
    print('Widget Rebuilt');

    return Column(
      children: [
        Text('Count: $count'),

        ElevatedButton(
          onPressed: () {
            setState(() {
              count++;
            });
          },
          child: const Text('Increase'),
        ),
      ],
    );
  }
}

// Every Time We Call setState, The Build Method Runs Again.
// Keep Frequently Changing State In The Smallest Possible Widget.


// 2. DIFFICULT TO SHARE STATE
//
// Sharing State Between Multiple Widgets Requires
// Passing Data Through Constructors And Callbacks.
//
// In A Large Widget Tree, This Can Create Too Much Code.
//
// Example :-

class ParentWidget extends StatefulWidget {
  const ParentWidget({super.key});

  @override
  State<ParentWidget> createState() => _ParentWidgetState();
}

class _ParentWidgetState extends State<ParentWidget> {
  int count = 0;

  void updateCount() {
    setState(() {
      count++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('Count: $count'),

        ChildWidget(
          onPressed: updateCount,
        ),
      ],
    );
  }
}

class ChildWidget extends StatelessWidget {
  final VoidCallback onPressed;

  const ChildWidget({
    super.key,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      child: const Text('Increase'),
    );
  }
}

// This Works Fine For Small Apps.
// But Passing Data Through Many Widgets Can Become Difficult.


// 3. STATE MANAGEMENT BECOMES COMPLEX
//
// In Large Apps, Many Widgets May Need Different State Values.
// Managing All These Values With setState Can Make
// The Code Difficult To Understand And Maintain.
//
// Example :-

class AppStateExample extends StatefulWidget {
  const AppStateExample({super.key});

  @override
  State<AppStateExample> createState() => _AppStateExampleState();
}

class _AppStateExampleState extends State<AppStateExample> {
  int cartItems = 0;
  bool isLoggedIn = false;
  bool isLoading = false;
  String username = 'Hamza';

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('Cart Items: $cartItems'),
        Text('Username: $username'),
        Text('Logged In: $isLoggedIn'),

        ElevatedButton(
          onPressed: () {
            setState(() {
              cartItems++;
            });
          },
          child: const Text('Add To Cart'),
        ),
      ],
    );
  }
}

// As The App Grows, Managing Many State Variables
// And Their Updates In One Place Can Become Messy.


// 4. BUSINESS LOGIC MIXES WITH UI
//
// With setState, State Updates Are Usually Written
// Inside The StatefulWidget.
//
// In Large Apps, This Can Mix UI Code And Business Logic.
// Separating Them Becomes More Difficult.


// 5. DIFFICULT TO TEST AND MAINTAIN
//
// When State Logic Is Closely Connected To Widgets,
// Testing It Separately Can Be Difficult.
//
// Changes In One StatefulWidget May Also Affect
// Other Parts Of The UI That Depend On Its State.


// WHEN SHOULD WE USE setState?
//
// - Small Counters.
// - Show Or Hide Password.
// - Toggle Buttons.
// - Local Form State.
// - Small UI Changes.
//
// WHEN SHOULD WE CONSIDER OTHER STATE MANAGEMENT TOOLS?
//
// - When Many Widgets Share The Same State.
// - When The App Has Complex Business Logic.
// - When State Needs To Be Managed Across Many Screens.
// - When The Project Becomes Difficult To Maintain.
//
// COMMON STATE MANAGEMENT OPTIONS :-
//
// setState  -> Simple Local State
// Provider  -> Shared And App-Level State
// Riverpod  -> Flexible And Scalable State Management
// Bloc      -> Structured State Management


// SIMPLE RULE :-
//
// setState Is Not Bad.
// It Is A Good Choice For Small And Local UI Changes.
//
// But For Large Apps, We May Need A Better Way
// To Share, Organize, And Manage State.
