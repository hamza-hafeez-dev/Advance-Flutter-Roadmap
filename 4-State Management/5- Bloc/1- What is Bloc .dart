// What Is BLoC :-


// BLoC Stands For ( Business Logic Component ).
//
// It Is A State Management Solution Used In Flutter.
//
// BLoC Helps Us Separate Business Logic From UI.
//
// It Manages How Data Changes In Our Application
// And Updates The UI When Something Changes.
//
//
// WHY DO WE USE BLoC :-
//
//
// 1. To Separate UI From Business Logic.
// 2. To Manage Application State.
// 3. To Handle Complex Application Logic.
// 4. To Keep Code Clean And Organized.
// 5. To Make Code Easier To Test And Maintain.
//
//
// UNDERSTANDING BLoC :-
//
//
// BLoC Works With Two Main Things:
//
// 1. Events
// 2. States
//
//
// EVENT :-
//
// An Event Is An Action That Comes From The UI.
//
// It Tells BLoC What The User Wants To Do.
//
// Examples:
//
// Increment Counter
// Decrement Counter
// Fetch Users
// Login User
//
//
// STATE :-
//
// State Represents The Current Condition Of The UI.
//
// BLoC Changes The State When An Event Is Received.
//
// Examples:
//
// Initial State
// Loading State
// Success State
// Error State
//
//
// HOW BLoC WORKS :-
//
//
// 1. User Performs An Action In The UI.
// 2. UI Sends An Event To BLoC.
// 3. BLoC Receives And Processes That Event.
// 4. BLoC Emits A New State.
// 5. UI Listens To The State.
// 6. UI Updates According To The New State.
//
//
// BLoC FLOW :-
//
//
// UI
//  |
//  | Sends Event
//  v
// BLoC
//  |
//  | Processes Event
//  v
// New State
//  |
//  | Updates UI
//  v
// UI
//
//
// IMPORTANT BLoC CONCEPTS :-
//
//
// 1. Event
//    An Action Sent From The UI To BLoC.
//
// 2. State
//    Represents The Current Data Or Condition Of The UI.
//
// 3. Bloc
//    Receives Events, Processes Them And Emits New States.
//
// 4. BlocBuilder
//    Listens To State Changes And Rebuilds The UI.
//
// 5. BlocProvider
//    Provides A BLoC Instance To Its Child Widgets.
//
// 6. BlocListener
//    Listens To State Changes For One-Time Actions.
//    Example: Showing SnackBar Or Navigating To Another Page.
//
//
// BLoC VS CUBIT :-
//
//
// Both Are Part Of The Flutter BLoC Package.
//
// BLoC:
//
// Uses Events To Handle User Actions.
// UI Sends Events To BLoC.
// BLoC Processes Events And Emits States.
//
//
// Cubit:
//
// Does Not Use Events.
// UI Calls Cubit Methods Directly.
// Cubit Emits New States.
//
//
// IMPORTANT NOTE :-
//
//
// BLoC Is Useful For Applications With Complex State Management.
//
// It Helps Keep UI And Business Logic Separate.
//
// It Also Makes Large Applications Easier To Manage And Maintain.
//
//
// SIMPLE RULE :-
//
//
// Event -> Tells BLoC What Happened.
//
// BLoC -> Processes The Event.
//
// State -> Tells UI What To Display.
//
// UI -> Updates According To The State.
