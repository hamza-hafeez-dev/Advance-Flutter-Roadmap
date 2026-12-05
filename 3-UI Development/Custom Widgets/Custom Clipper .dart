// CustomClipper :-
//
// CustomClipper Allows Us To Create Custom Shapes
// Instead Of Using Normal Rectangular Flutter Widgets.
//
// We Can Use It To Create Curves, Waves, Triangles,
// Slanted Containers And Other Custom UI Designs.
//
// CustomClipper Is Mostly Used With ClipPath.

// IMPORTANT COMPONENTS :-
//
// CustomClipper -> Defines The Custom Shape.
// ClipPath      -> Clips A Widget Into That Shape.
// Path          -> Defines The Shape.
// Size          -> Provides The Widget's Width And Height.

// BASIC SYNTAX :-
//
// First We Extend CustomClipper<Path>.
// Then We Override getClip() To Create Our Shape.
// shouldReclip() Checks If The Shape Needs Updating.

class MyClipper extends CustomClipper<Path> {

  @override
  Path getClip(Size size) {

    final path = Path();

    // Create Custom Shape Here

    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return false;
  }
}


// UNDERSTANDING PATH :-
//
// Path Is Used To Define The Shape We Want To Create.
//
// IMPORTANT PATH METHODS :-
//
// moveTo(x, y)       -> Moves To A Position.
// lineTo(x, y)       -> Draws A Straight Line.
// quadraticBezierTo()-> Creates A Smooth Curve.
// cubicTo()          -> Creates A Curve Using Two Control Points.
// close()            -> Connects The Last Point To The Starting Point.

// PRACTICAL EXAMPLE :-
// Creating A Custom Wave Shape Using CustomClipper.

class WaveClipper extends CustomClipper<Path> {

  @override
  Path getClip(Size size) {

    final path = Path();

    // Step 1: Start From Top Left

    path.moveTo(0, 0);

    // Step 2: Draw A Line To Top Right

    path.lineTo(size.width, 0);

    // Step 3: Draw A Line To Bottom Right

    path.lineTo(size.width, size.height - 40);

    // Step 4: Create A Smooth Wave Curve

    path.quadraticBezierTo(
      size.width / 2,
      size.height + 40,
      0,
      size.height - 40,
    );

    // Step 5: Close The Shape

    path.close();

    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return false;
  }
}


// DISPLAY CUSTOM SHAPE :-
//
// ClipPath Uses Our CustomClipper To Clip A Widget.

class HomeScreen extends StatelessWidget {

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Column(
        children: [

          // Custom Wave Header

          ClipPath(
            clipper: WaveClipper(),

            child: Container(
              height: 250,
              width: double.infinity,
              color: Colors.blue,

              child: const Center(
                child: Text(
                  'Custom Clipper',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 30),

          const Text(
            'Welcome To Flutter',
            style: TextStyle(fontSize: 22),
          ),
        ],
      ),
    );
  }
}


// UNDERSTANDING THE CODE :-
//
// 1. WaveClipper Extends CustomClipper<Path>.
//
// 2. getClip() Receives The Widget's Size.
//
// 3. moveTo() Sets The Starting Position.
//
// 4. lineTo() Creates Straight Lines.
//
// 5. quadraticBezierTo() Creates A Smooth Curve.
//
// 6. close() Connects The Shape To Its Starting Point.
//
// 7. ClipPath Applies The Shape To Its Child Widget.
//
// 8. shouldReclip() Decides If Flutter Needs To
//    Calculate The Shape Again.


// IMPORTANT PATH METHODS :-
//
// path.moveTo()          -> Moves Without Drawing.
// path.lineTo()          -> Draws A Straight Line.
// path.quadraticBezierTo()-> Draws A Curve With One Control Point.
// path.cubicTo()         -> Draws A Curve With Two Control Points.
// path.close()           -> Closes The Shape.
// path.arcTo()           -> Adds An Arc To The Path.
// path.addOval()         -> Adds An Oval Shape.
// path.addRect()         -> Adds A Rectangle.
// path.addRRect()        -> Adds A Rounded Rectangle.


// IMPORTANT CLIP WIDGETS :-
//
// ClipPath      -> Clips Using A Custom Path.
// ClipRect      -> Clips Into A Rectangle.
// ClipRRect     -> Clips Into A Rounded Rectangle.
// ClipOval      -> Clips Into An Oval Or Circle.


// IMPORTANT POINTS :-
//
// CustomClipper Defines The Shape.
// Path Describes The Shape.
// ClipPath Applies The Shape To A Widget.
// getClip() Creates And Returns The Path.
// shouldReclip() Checks If The Clipper Needs Updating.
//
// CustomClipper Changes The Visible Shape Of A Widget.
// It Does Not Change The Original Widget's Layout Size.


// SIMPLE RULE :-
//
// CustomClipper -> Defines The Shape.
// Path          -> Creates The Shape.
// ClipPath      -> Applies The Shape.
// Widget        -> Gets Clipped Into That Shape.
