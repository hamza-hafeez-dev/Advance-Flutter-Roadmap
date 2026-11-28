// Light & Dark Theme :-


// Flutter Allows Us To Create Light And Dark Themes.
// Light Theme Is Used For Bright App Appearance.
// Dark Theme Is Used For Dark App Appearance.
//
// We Can Define Both Themes Inside MaterialApp.
//
// IMPORTANT PROPERTIES :-
//
// theme -> Defines Light Theme.
// darkTheme -> Defines Dark Theme.
// themeMode -> Controls Which Theme Is Active.


// 1. CREATING LIGHT THEME :-
//
// We Use ThemeData To Define The Light Theme.
// Brightness.light Represents Light Mode.

MaterialApp(
  theme: ThemeData(
    brightness: Brightness.light,
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.blue,
      brightness: Brightness.light,
    ),
    scaffoldBackgroundColor: Colors.white,
  ),
  home: HomeScreen(),
);


// 2. CREATING DARK THEME :-
//
// We Use darkTheme To Define The Dark Theme.
// Brightness.dark Represents Dark Mode.

MaterialApp(
  theme: ThemeData(
    brightness: Brightness.light,
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.blue,
      brightness: Brightness.light,
    ),
  ),
  darkTheme: ThemeData(
    brightness: Brightness.dark,
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.blue,
      brightness: Brightness.dark,
    ),
  ),
  home: HomeScreen(),
);


// 3. THEME MODE :-
//
// themeMode Controls Which Theme Flutter Uses.
//
// ThemeMode.light -> Always Use Light Theme.
// ThemeMode.dark -> Always Use Dark Theme.
// ThemeMode.system -> Follow Device Theme.

MaterialApp(
  theme: lightTheme,
  darkTheme: darkTheme,
  themeMode: ThemeMode.system,
  home: HomeScreen(),
);


// 4. DEFINING THEMES SEPARATELY :-
//
// We Can Create ThemeData Objects Outside MaterialApp.
// This Keeps Our Code Clean And Organized.

final ThemeData lightTheme = ThemeData(
  brightness: Brightness.light,
  colorScheme: ColorScheme.fromSeed(
    seedColor: Colors.blue,
    brightness: Brightness.light,
  ),
  scaffoldBackgroundColor: Colors.white,
);

final ThemeData darkTheme = ThemeData(
  brightness: Brightness.dark,
  colorScheme: ColorScheme.fromSeed(
    seedColor: Colors.blue,
    brightness: Brightness.dark,
  ),
  scaffoldBackgroundColor: Colors.black,
);


// 5. ACCESSING CURRENT THEME :-
//
// Theme.of(context) Gives Us The Active Theme.
// We Can Use It To Get Colors And Text Styles.

Container(
  color: Theme.of(context).colorScheme.surface,
  child: Text(
    'Welcome To Flutter',
    style: TextStyle(
      color: Theme.of(context).colorScheme.onSurface,
    ),
  ),
);


// 6. SWITCHING THEME MANUALLY :-
//
// We Can Allow Users To Switch Between Light And Dark Mode.
// For This, We Store The Current ThemeMode In A StatefulWidget.
//
// Call setState() To Update The Theme Mode.

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode themeMode = ThemeMode.system;

  void changeTheme() {
    setState(() {
      themeMode = themeMode == ThemeMode.light
          ? ThemeMode.dark
          : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: themeMode,
      home: Scaffold(
        appBar: AppBar(
          title: Text('Theme Example'),
        ),
        body: Center(
          child: ElevatedButton(
            onPressed: changeTheme,
            child: Text('Change Theme'),
          ),
        ),
      ),
    );
  }
}


// 7. CHECKING CURRENT THEME :-
//
// We Can Check Whether The Current Theme Is Dark Or Light.
// Theme.of(context).brightness Gives The Active Brightness.

final bool isDark =
    Theme.of(context).brightness == Brightness.dark;


// IMPORTANT RULE :-
//
// Use theme For Light Mode.
// Use darkTheme For Dark Mode.
// Use themeMode To Control Theme Selection.
// Use ThemeMode.system To Follow Device Settings.
// Use Theme.of(context) To Access The Active Theme.
