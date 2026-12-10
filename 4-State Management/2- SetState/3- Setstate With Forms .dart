// setState() With Forms :-


// In Flutter, We Can Use setState() To Manage Form Data.
//
// Whenever A User Enters Or Changes Data,
// We Can Update The UI Using setState().
//
// It Is Useful For Managing Form Fields,
// Validation Messages And Form Submission Status.



// 1. CREATING FORM STATE :-


// We Use StatefulWidget When Form Data Needs To
// Update The UI Dynamically.


import 'package:flutter/material.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() =>
      _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {

  // Creating State Variables.

  String name = '';
  String email = '';

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}



// 2. UPDATING FORM DATA :-


// We Can Update Form Data Using setState().
//
// Example :-


void updateName(String value) {

  setState(() {
    name = value;
  });

}


// value Contains The Latest Text.
// setState() Updates The Name Variable.



// 3. USING TextField WITH setState() :-


// We Can Use onChanged To Get User Input.
//
// Whenever The User Types Something,
// setState() Updates The State.


TextField(
  onChanged: (value) {

    setState(() {
      name = value;
    });

  },
  decoration: const InputDecoration(
    labelText: 'Enter Name',
  ),
)


// We Can Display The Updated Value Anywhere
// Inside The Widget Tree.


Text('Your Name: $name');



// 4. COMPLETE FORM EXAMPLE :-


// This Example Uses TextFields And setState()
// To Display Form Data In Real Time.


import 'package:flutter/material.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() =>
      _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {

  // Form Data.

  String name = '';
  String email = '';
  String password = '';

  // Form Submission Status.

  bool isSubmitted = false;


  // Submit Form.

  void submitForm() {

    if (name.isEmpty || email.isEmpty || password.isEmpty) {

      setState(() {
        isSubmitted = false;
      });

      return;
    }

    setState(() {
      isSubmitted = true;
    });

  }


  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text('Registration Form'),
      ),

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            // Name Field.

            TextField(
              onChanged: (value) {
                setState(() {
                  name = value;
                });
              },
              decoration: const InputDecoration(
                labelText: 'Name',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            // Email Field.

            TextField(
              onChanged: (value) {
                setState(() {
                  email = value;
                });
              },
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            // Password Field.

            TextField(
              obscureText: true,
              onChanged: (value) {
                setState(() {
                  password = value;
                });
              },
              decoration: const InputDecoration(
                labelText: 'Password',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            // Submit Button.

            ElevatedButton(
              onPressed: submitForm,
              child: const Text('Register'),
            ),

            const SizedBox(height: 20),

            // Display Form Data.

            Text('Name: $name'),
            Text('Email: $email'),

            // Display Submission Message.

            if (isSubmitted)
              const Text(
                'Registration Successful!',
                style: TextStyle(
                  color: Colors.green,
                ),
              ),

          ],
        ),
      ),
    );
  }
}



// 5. USING setState() WITH TextFormField :-


// TextFormField Is Useful When We Need Form Validation.
//
// We Can Use A GlobalKey To Validate The Form.


final GlobalKey<FormState> formKey = GlobalKey<FormState>();


// Form Validation Example :-


Form(
  key: formKey,

  child: TextFormField(

    decoration: const InputDecoration(
      labelText: 'Enter Email',
    ),

    validator: (value) {

      if (value == null || value.isEmpty) {
        return 'Email Is Required';
      }

      return null;
    },

  ),
)


// Validate The Form On Button Click.


void validateForm() {

  if (formKey.currentState!.validate()) {

    setState(() {
      isSubmitted = true;
    });

  }

}


// validate() Checks All Form Fields.
// setState() Updates The UI After Validation.



// 6. IMPORTANT POINTS :-


// - Use StatefulWidget When Form Data Changes The UI.
//
// - Use onChanged To Track User Input.
//
// - Use setState() When You Need To Refresh The UI.
//
// - Use TextFormField For Form Validation.
//
// - Use GlobalKey<FormState> To Access Form State.
//
// - Avoid Calling setState() For Every Input
//   If The UI Does Not Need To Change.
//
// - For Larger Forms, TextEditingController Can Help
//   Manage And Read Input Values.



// SUMMARY :-


// setState() Helps Us Manage Form Data In Flutter.
//
// We Can Update Input Values Using onChanged.
//
// We Can Display Updated Data In Real Time.
//
// We Can Also Update Validation And Submission Status.
//
// Use setState() For Simple Forms And Local UI Updates.
