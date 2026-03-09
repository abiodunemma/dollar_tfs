import 'package:flutter/material.dart';
import 'forgot_password.dart';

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
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.lock_outline,
                      size: 64, color: Colors.white),

                  const SizedBox(height: 12),

                  const Text(
                    'Welcome Back',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),

                  const SizedBox(height: 6),

                  const Text(
                    'Sign in to continue',
                    style: TextStyle(color: Colors.white70),
                  ),

                  const SizedBox(height: 24),

                  Image.asset(
                    "assets/images/bg.png",
                    width: 200,
                  ),
                ],
              ),
            ),
          ),

          // Bottom content
          Positioned(
            bottom: 120,
            left: 32,
            right: 32,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    labelText: 'Email',
                    labelStyle: const TextStyle(color: Colors.white),
                    prefixIcon:
                        const Icon(Icons.email_outlined, color: Colors.white),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                TextField(
                  style: const TextStyle(color: Colors.white),
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: 'Password',
                    labelStyle: const TextStyle(color: Colors.white),
                    prefixIcon:
                        const Icon(Icons.lock_outline, color: Colors.white),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: const [
                    Text(
                      'Forgot Password?',
                      style: TextStyle(color: Color(0xFFCACACA)),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF3629B7),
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

                const SizedBox(height: 25),

                // Fingerprint icon
                const Center(
                  child: Icon(
                    Icons.fingerprint,
                    size: 90,
                    color: Color(0xFF3629B7),
                  ),
                ),

                const SizedBox(height: 20),

                // Sign up button bottom right
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ForgotPassword(),
                          ),
                        );
                      },
                      child: const Text(
                        "Sign Up",
                        style: TextStyle(
                          color: Color(0xFF3629B7),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class BorderRadiusEdgeClipper extends CustomClipper<Path> {
  final double dropAmount;

  const BorderRadiusEdgeClipper({this.dropAmount = 80});

  @override
  Path getClip(Size size) {
    final double baseline = size.height * 0.50;
    final double curveStartX = size.width * 0.30;
    final double landingY = baseline + dropAmount;

    final Offset cp1 = Offset(curveStartX * 0.5, baseline);
    final Offset cp2 = Offset(0, landingY - dropAmount * 0.5);

    return Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width, baseline)
      ..lineTo(curveStartX, baseline)
      ..cubicTo(
        cp1.dx,
        cp1.dy,
        cp2.dx,
        cp2.dy,
        0,
        landingY,
      )
      ..close();
  }

  @override
  bool shouldReclip(BorderRadiusEdgeClipper oldClipper) =>
      oldClipper.dropAmount != dropAmount;
}