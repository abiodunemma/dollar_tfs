import 'package:flutter/material.dart';

void main() {
  runApp(const SignIn());
}

class SignIn extends StatelessWidget {
  const SignIn({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const CurvedSplitScreen(),
    );
  }
}

class CurvedSplitScreen extends StatelessWidget {
  const CurvedSplitScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(color: Colors.white),

          ClipPath(
            clipper: const BorderRadiusEdgeClipper(),
            child: Container(
              color: const Color(0xFF3629B7),
            ),
          ),

          // Top content
          Positioned(
            top: 80,
            left: 0,
            right: 0,
            child: Column(
              children: const [
                Icon(Icons.lock_outline, size: 64, color: Colors.white),
                SizedBox(height: 12),
                Text(
                  'Welcome Back',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'Sign in to continue',
                  style: TextStyle(color: Colors.white70, fontSize: 15),
                ),
              ],
            ),
          ),

          // Bottom content
          Positioned(
            bottom: 60,
            left: 32,
            right: 32,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(
                  decoration: InputDecoration(
                    labelText: 'Email',
                    prefixIcon: const Icon(Icons.email_outlined),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: 'Password',
                    prefixIcon: const Icon(Icons.lock_outline),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6A0DAD),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Sign In',
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// [dropAmount] = how far down the curve drops when it hits the left wall.
class BorderRadiusEdgeClipper extends CustomClipper<Path> {
  final double dropAmount;

  const BorderRadiusEdgeClipper({this.dropAmount = 80});

  @override
  Path getClip(Size size) {
    final double baseline    = size.height * 0.50;
    // Curve starts 30% from the left = 70% from the right
    final double curveStartX = size.width * 0.30;
    // Left wall landing point — drops below baseline
    final double landingY    = baseline + dropAmount;

  
    final Offset cp1 = Offset(curveStartX * 0.5, baseline);
    final Offset cp2 = Offset(0, landingY - dropAmount * 0.5);

    return Path()
      ..moveTo(0, 0)                      // top-left
      ..lineTo(size.width, 0)             // top-right
      ..lineTo(size.width, baseline)      // down right edge to baseline
      ..lineTo(curveStartX, baseline)     // STRAIGHT across to 30%-from-left mark
      ..cubicTo(                          // border-radius style curve to left wall
        cp1.dx, cp1.dy,                   // leaves horizontally
        cp2.dx, cp2.dy,                   // arrives vertically
        0, landingY,                      // touches left wall
      )
      ..close();                          // back up to top-left
  }

  @override
  bool shouldReclip(BorderRadiusEdgeClipper oldClipper) =>
      oldClipper.dropAmount != dropAmount;
}