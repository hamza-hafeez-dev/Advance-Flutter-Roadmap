// Theme Switching :-


// Theme Switching Allows Users To Change The App Theme At Runtime.
//
// We Can Switch Between Light Theme And Dark Theme.
// It Helps Users Choose The Appearance They Prefer.
//
//
// IMPORTANT PROPERTIES :-
//
// theme       -> Defines The Light Theme.
// darkTheme   -> Defines The Dark Theme.
// themeMode   -> Controls Which Theme Is Active.
//
//
// THEME MODE OPTIONS :-
//
// ThemeMode.light  -> Always Use Light Theme.
// ThemeMode.dark   -> Always Use Dark Theme.
// ThemeMode.system -> Follow Device Theme Settings.


// STEP 1: CREATE LIGHT AND DARK THEMES

final ThemeData lightTheme = ThemeData(
  brightness: Brightness.light,
  colorScheme: ColorScheme.fromSeed(
    seedColor: Colors.blue,
    brightness: Brightness.light,
  ),
);

final ThemeData darkTheme = ThemeData(
  brightness: Brightness.dark,
  colorScheme: ColorScheme.fromSeed(
    seedColor: Colors.blue,
    brightness: Brightness.dark,
  ),
);


// STEP 2: SET THEMES IN MATERIAL APP

MaterialApp(
  theme: lightTheme,
  darkTheme: darkTheme,

  // Start With Light Theme.
  themeMode: ThemeMode.light,

  home: const HomeScreen(),
);


// STEP 3: CHANGE THEME USING SETSTATE

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  // Store The Current Theme Mode.
  ThemeMode currentTheme = ThemeMode.light;

  // Switch Between Light And Dark Theme.
  void switchTheme() {
    setState(() {
      currentTheme = currentTheme == ThemeMode.light
          ? ThemeMode.dark
          : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: currentTheme,

      home: Scaffold(
        appBar: AppBar(
          title: const Text('Theme Switching'),
        ),

        body: Center(
          child: ElevatedButton(
            onPressed: switchTheme,
            child: const Text('Switch Theme'),
          ),
        ),
      ),
    );
  }
}


// STEP 4: CHECK CURRENT THEME

// We Can Check Which Theme Is Currently Active.

final brightness = Theme.of(context).brightness;

if (brightness == Brightness.dark) {
  // Dark Theme Is Active.
} else {
  // Light Theme Is Active.
}


// STEP 5: USE THEME COLORS IN WIDGETS

// Use Theme.of(context) To Get Current Theme Colors.

Container(
  color: Theme.of(context).colorScheme.primary,
  child: Text(
    'Hello Flutter',

    style: TextStyle(
      color: Theme.of(context).colorScheme.onPrimary,
    ),
  ),
);


// IMPORTANT NOTES :-
//
// 1. Use ThemeData To Create Light And Dark Themes.
// 2. Use theme And darkTheme In MaterialApp.
// 3. Use themeMode To Control The Active Theme.
// 4. Use setState() To Update The Theme At Runtime.
// 5. ThemeMode.system Follows The Device Theme.
// 6. Use Theme.of(context) To Access Current Theme Data.
//
//
// SIMPLE RULE :-
//
// themeMode Controls Which Theme Is Active.
// setState() Updates The Theme When The User Switches It.
