// ColorScheme & TextTheme :-


// ColorScheme And TextTheme Are Important Parts Of ThemeData.
//
// ColorScheme -> Manages The Main Colors Of Our App.
// TextTheme   -> Manages The Text Styles Of Our App.
//
// They Help Us Keep The App Design Consistent.


// 1. COLOR SCHEME :-
//
// ColorScheme Defines Different Colors Used In Our App.
// We Can Generate A Complete Color Scheme Using fromSeed().
//
// seedColor -> Main Color Used To Generate Other Colors.

MaterialApp(
  theme: ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.blue,
    ),
  ),
  home: HomeScreen(),
);


// 2. IMPORTANT COLOR SCHEME PROPERTIES :-
//
// primary -> Main App Color.
// onPrimary -> Color Used On Top Of Primary.
// secondary -> Supporting Color.
// surface -> Background Color For Cards And Surfaces.
// onSurface -> Text And Icon Color On Surfaces.
// error -> Error Color.
// onError -> Color Used On Error Background.

Container(
  color: Theme.of(context).colorScheme.primary,
  child: Text(
    'Welcome',
    style: TextStyle(
      color: Theme.of(context).colorScheme.onPrimary,
    ),
  ),
);


// 3. USING COLOR SCHEME IN WIDGETS :-
//
// We Can Access Theme Colors Using Theme.of(context).
// This Keeps Our Widget Colors Consistent.

Container(
  padding: EdgeInsets.all(16),
  color: Theme.of(context).colorScheme.surface,
  child: Text(
    'Flutter App',
    style: TextStyle(
      color: Theme.of(context).colorScheme.onSurface,
    ),
  ),
);


// 4. TEXT THEME :-
//
// TextTheme Defines Common Text Styles.
// We Can Define Different Styles For Headings And Body Text.
//
// This Avoids Writing The Same TextStyle Again And Again.

MaterialApp(
  theme: ThemeData(
    textTheme: TextTheme(
      displayLarge: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.bold,
      ),
      headlineMedium: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w600,
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
      ),
      bodySmall: TextStyle(
        fontSize: 12,
      ),
    ),
  ),
  home: HomeScreen(),
);


// 5. USING TEXT THEME :-
//
// Theme.of(context).textTheme Gives Access To Text Styles.
// We Can Apply These Styles Directly To Text Widgets.

Text(
  'Welcome To Flutter',
  style: Theme.of(context).textTheme.displayLarge,
);

Text(
  'Learn Flutter Step By Step',
  style: Theme.of(context).textTheme.bodyLarge,
);


// 6. CUSTOMIZING TEXT THEME COLORS :-
//
// We Can Also Set Colors Inside Text Styles.
// Here We Use ColorScheme Colors To Keep The Design Consistent.

MaterialApp(
  theme: ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.blue,
    ),
    textTheme: TextTheme(
      headlineLarge: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: Colors.blue,
      ),
      bodyMedium: TextStyle(
        fontSize: 16,
        color: Colors.black87,
      ),
    ),
  ),
  home: HomeScreen(),
);


// 7. COMBINING COLOR SCHEME & TEXT THEME :-
//
// We Can Use Both Together Inside ThemeData.
// ColorScheme Manages Colors.
// TextTheme Manages Text Styles.

MaterialApp(
  theme: ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.deepPurple,
    ),
    textTheme: TextTheme(
      headlineLarge: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.bold,
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
      ),
    ),
  ),
  home: HomeScreen(),
);


// 8. DARK COLOR SCHEME :-
//
// We Can Create A Separate Color Scheme For Dark Mode.
// Brightness.dark Generates Colors For Dark Theme.

MaterialApp(
  theme: ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.blue,
      brightness: Brightness.light,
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


// IMPORTANT RULE :-
//
// Use ColorScheme To Manage App Colors.
// Use TextTheme To Manage Text Styles.
// Use Theme.of(context) To Access The Current Theme.
// Define Both Inside ThemeData.
// Use ThemeMode To Support Light And Dark Themes.
