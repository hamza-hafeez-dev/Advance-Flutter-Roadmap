// ThemeData :-


// ThemeData Is Used To Manage The Overall Look Of Our App.
// It Helps Us Keep Colors, Text Styles And Widget Styles Consistent.
//
// We Usually Define ThemeData Inside MaterialApp.
//
// IMPORTANT PROPERTIES :-
//
// colorScheme -> Defines The App's Color Scheme.
// primaryColor -> Defines The Primary Color.
// scaffoldBackgroundColor -> Sets The Screen Background.
// appBarTheme -> Styles AppBar.
// textTheme -> Styles Text.
// elevatedButtonTheme -> Styles ElevatedButton.
// inputDecorationTheme -> Styles TextFields.


// 1. BASIC THEME DATA :-
//
// We Can Set A Theme For The Entire Application.

MaterialApp(
  theme: ThemeData(
    primaryColor: Colors.blue,
    scaffoldBackgroundColor: Colors.white,
  ),
  home: HomeScreen(),
);


// 2. USING COLOR SCHEME :-
//
// ColorScheme Defines The Main Colors Of Our App.
// It Helps Keep Colors Consistent Across Widgets.

MaterialApp(
  theme: ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.blue,
    ),
  ),
  home: HomeScreen(),
);


// 3. STYLING APP BAR :-
//
// appBarTheme Controls The Default Style Of AppBars.

MaterialApp(
  theme: ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.blue,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.blue,
      foregroundColor: Colors.white,
      elevation: 2,
      centerTitle: true,
    ),
  ),
  home: HomeScreen(),
);


// 4. STYLING TEXT :-
//
// textTheme Defines Common Text Styles.
// We Can Use These Styles Anywhere In Our App.

MaterialApp(
  theme: ThemeData(
    textTheme: TextTheme(
      headlineLarge: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.bold,
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        color: Colors.black87,
      ),
    ),
  ),
  home: HomeScreen(),
);


// USING TEXT THEME :-
//
// Theme.of(context) Gives Us The Current App Theme.
// We Can Access Its Text Styles Through textTheme.

Text(
  'Welcome To Flutter',
  style: Theme.of(context).textTheme.headlineLarge,
);


// 5. STYLING BUTTONS :-
//
// elevatedButtonTheme Defines The Default Style
// Of All ElevatedButton Widgets.

MaterialApp(
  theme: ThemeData(
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        padding: EdgeInsets.symmetric(
          horizontal: 24,
          vertical: 12,
        ),
      ),
    ),
  ),
  home: HomeScreen(),
);


// 6. STYLING TEXT FIELDS :-
//
// inputDecorationTheme Controls The Default
// Appearance Of TextField And TextFormField.

MaterialApp(
  theme: ThemeData(
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(),
      filled: true,
      fillColor: Colors.grey.shade100,
    ),
  ),
  home: HomeScreen(),
);


// 7. DARK THEME :-
//
// We Can Define A Separate Theme For Dark Mode.
// darkTheme Is Used When The App Uses Dark Mode.

MaterialApp(
  theme: ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.blue,
    ),
  ),
  darkTheme: ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.blue,
      brightness: Brightness.dark,
    ),
  ),
  themeMode: ThemeMode.system,
  home: HomeScreen(),
);


// IMPORTANT THEME MODES :-
//
// ThemeMode.light -> Always Use Light Theme.
// ThemeMode.dark -> Always Use Dark Theme.
// ThemeMode.system -> Follow Device Theme.


// 8. ACCESSING THEME COLORS :-
//
// Theme.of(context) Gives Access To The Current Theme.
// We Can Use Its ColorScheme To Get App Colors.

Container(
  color: Theme.of(context).colorScheme.primary,
  child: Text(
    'Themed Container',
    style: TextStyle(
      color: Theme.of(context).colorScheme.onPrimary,
    ),
  ),
);


// IMPORTANT RULE :-
//
// Define ThemeData Inside MaterialApp.
// Use ColorScheme For Consistent App Colors.
// Use TextTheme For Common Text Styles.
// Use Widget Themes For Default Widget Styling.
// Use Theme.of(context) To Access The Current Theme.
