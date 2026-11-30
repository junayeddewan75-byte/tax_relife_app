import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'verify_email_screen.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AuthBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(25),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 35),

                const Text(
                  'LET’S GET STARTED',
                  style: TextStyle(
                    color: Colors.blue,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  'Create your account',
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 25),

                const Text('Full Name'),
                const SizedBox(height: 7),
                TextField(
                  decoration: inputDecoration('Enter Your Full Name'),
                ),

                const SizedBox(height: 15),

                const Text('Email Address'),
                const SizedBox(height: 7),
                TextField(
                  keyboardType: TextInputType.emailAddress,
                  decoration: inputDecoration('Enter Your Email'),
                ),

                const SizedBox(height: 15),

                const Text('Phone Number'),
                const SizedBox(height: 7),
                TextField(
                  keyboardType: TextInputType.phone,
                  decoration: inputDecoration('+880 1XXXXXXXXX'),
                ),

                const SizedBox(height: 15),

                const Text('Password'),
                const SizedBox(height: 7),
                TextField(
                  obscureText: true,
                  decoration: inputDecoration('Enter Password'),
                ),

                const SizedBox(height: 15),

                const Text('Confirm Password'),
                const SizedBox(height: 7),
                TextField(
                  obscureText: true,
                  decoration: inputDecoration('Confirm Password'),
                ),

                const SizedBox(height: 25),

                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: blackButtonStyle(),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const VerifyEmailScreen(),
                        ),
                      );
                    },
                    child: const Text('Create Account  →'),
                  ),
                ),

                const SizedBox(height: 20),

                Center(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const LoginScreen(),
                        ),
                      );
                    },
                    child: const Text.rich(
                      TextSpan(
                        text: 'Already have an account? ',
                        children: [
                          TextSpan(
                            text: 'Login',
                            style: TextStyle(
                              color: Colors.blue,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}