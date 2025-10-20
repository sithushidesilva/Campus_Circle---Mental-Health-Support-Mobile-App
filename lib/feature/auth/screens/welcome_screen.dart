import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.white,
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              const Spacer(flex: 2),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(children: [
                       
                // Welcome text
                const Text(
                  'Welcome to Campus Circle',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                  textAlign: TextAlign.center,
                ),
                
                const SizedBox(height: 8),
                
                const Text(
                  'Real help. Real people. No stigma\nAnonymous. Free. For students only.',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black,
                    height: 1.4,
                  ),
                  textAlign: TextAlign.center,
                ),
                
              
              ],),
            ),
                const Spacer(flex: 3),
              Stack(
                alignment: AlignmentGeometry.bottomCenter,
                children: [
           // Illustration placeholder
              Image.asset(
                'assets/images/welcome-img.png',
                height: 500,
                width: double.infinity,
                fit: BoxFit.fill,
                alignment: Alignment.bottomCenter,
              ),
              
              const Spacer(flex: 2),
              
              // Get Started button
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 40),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      // Navigate to sign in
                      Navigator.pushNamed(context, '/signin');
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF2ECC71),
                      elevation: 0,
                      minimumSize: const Size(double.infinity, 56),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Get Started',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
                ],
              ),
             
              
             
            ],
          ),
        ),
      ),
    );
  }
}