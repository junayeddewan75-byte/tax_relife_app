
import 'package:flutter/material.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF81D9EC),
              Color(0xFFEAF7FC),
              Color(0xFFFFF8F5),
            ],
          ),
        ),

        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),

            child: Column(
              children: [

                const SizedBox(height: 35),

                // Logo
                RichText(
                  text: const TextSpan(
                    children: [
                      TextSpan(
                        text: 'TaxRelief',
                        style: TextStyle(
                          fontSize: 18,
                          fontStyle: FontStyle.italic,
                          color: Color(0xFF009DB5),
                          fontFamily: 'Georgia',
                        ),
                      ),
                      TextSpan(
                        text: 'gpt.',
                        style: TextStyle(
                          fontSize: 21,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 45),

                // Hero images
                SizedBox(
                  height: 170,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [

                      // Left image
                      Positioned(
                        left: 5,
                        top: 25,
                        child: Transform.rotate(
                          angle: -0.12,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(15),
                            child: Image.asset(
                              'assets/images/office1.jpg',
                              width: 115,
                              height: 125,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) =>
                                  _placeholder(),
                            ),
                          ),
                        ),
                      ),

                      // Right image
                      Positioned(
                        right: 5,
                        top: 20,
                        child: Transform.rotate(
                          angle: 0.10,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(15),
                            child: Image.asset(
                              'assets/images/office2.jpg',
                              width: 110,
                              height: 130,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) =>
                                  _placeholder(),
                            ),
                          ),
                        ),
                      ),

                      // Center image
                      Container(
                        width: 140,
                        height: 145,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(
                            color: Colors.white,
                            width: 4,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 12,
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(11),
                          child: Image.asset(
                            'assets/images/office3.jpg',
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) =>
                                _placeholder(),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 35),

                // Heading
                const Text(
                  "Take a breath.\nYou're in a safe space.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Georgia',
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    height: 1.05,
                    color: Color(0xFF17171D),
                  ),
                ),

                const SizedBox(height: 15),

                // Description
                const Text(
                  'TaxRelief AI guides your filing, discovers hidden '
                      'deductions, and keeps every document organized '
                      'and stress-free.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    height: 1.7,
                    color: Color(0xFF626B7A),
                  ),
                ),

                const Spacer(),

                // Get Started button
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () {
                      // Navigate to your next screen here
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1C1C22),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      elevation: 4,
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Get Started',
                          style: TextStyle(fontSize: 13),
                        ),
                        SizedBox(width: 8),
                        Icon(
                          Icons.arrow_forward,
                          size: 16,
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                // Login text
                TextButton(
                  onPressed: () {
                    // Navigate to login screen here
                  },
                  child: const Text(
                    'I already have an account',
                    style: TextStyle(
                      fontSize: 10,
                      color: Color(0xFF8994A7),
                    ),
                  ),
                ),

                const SizedBox(height: 25),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _placeholder() {
    return Container(
      width: 110,
      height: 130,
      color: const Color(0xFFB9DFE9),
      child: const Icon(
        Icons.image,
        size: 35,
        color: Colors.white,
      ),
    );
  }
}
