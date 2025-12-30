import 'dart:async';
import 'package:flutter/material.dart';
import 'package:myapp/auth/auth_gate.dart';
import 'package:lottie/lottie.dart';
import 'package:google_fonts/google_fonts.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  double _logoOpacity = 0.0;
  double _textOpacity = 0.0;

  @override
  void initState() {
    super.initState();
    
    // Animation controller setup
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
    
    // Start animations
    _startAnimations();
    
    // Navigate after 3 seconds
    Timer(
      const Duration(seconds: 3),
      () {
        if (mounted) {
          Navigator.of(context).pushReplacement(
            PageRouteBuilder(
              pageBuilder: (context, animation, secondaryAnimation) => const AuthGate(),
              transitionsBuilder: (context, animation, secondaryAnimation, child) {
                return FadeTransition(
                  opacity: animation,
                  child: child,
                );
              },
              transitionDuration: const Duration(milliseconds: 800),
            ),
          );
        }
      },
    );
  }

  void _startAnimations() async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    // Start main animation
    _controller.forward();
    
    // Logo fade in
    await Future.delayed(const Duration(milliseconds: 500));
    setState(() => _logoOpacity = 1.0);
    
    // Text fade in
    await Future.delayed(const Duration(milliseconds: 300));
    setState(() => _textOpacity = 1.0);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color(0xFF6C63FF).withAlpha(26),
              const Color(0xFF857DFF).withAlpha(13),
              Colors.white,
            ],
            stops: const [0.0, 0.5, 1.0],
          ),
        ),
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: AnimatedBuilder(
                  animation: _animation,
                  builder: (context, child) {
                    return Transform.translate(
                      offset: Offset(0, 50 - (_animation.value * 50)),
                      child: Opacity(
                        opacity: _animation.value,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Animated Logo Container
                            Container(
                              width: 120 + (_animation.value * 30),
                              height: 120 + (_animation.value * 30),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    const Color(0xFF6C63FF),
                                    const Color(0xFF857DFF),
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                                borderRadius: BorderRadius.circular(30),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFF6C63FF).withAlpha(102),
                                    blurRadius: 30,
                                    spreadRadius: 2,
                                    offset: const Offset(0, 10),
                                  ),
                                ],
                              ),
                              child: Center(
                                child: Lottie.asset(
                                  'assets/animations/splash.json',
                                  width: 80 + (_animation.value * 20),
                                  height: 80 + (_animation.value * 20),
                                  fit: BoxFit.contain,
                                  controller: _controller,
                                ),
                              ),
                            ),
                            
                            const SizedBox(height: 40),
                            
                            // App Name with Animation
                            AnimatedOpacity(
                              duration: const Duration(milliseconds: 800),
                              opacity: _logoOpacity,
                              child: Column(
                                children: [
                                  Text(
                                    'EduLearn',
                                    style: GoogleFonts.poppins(
                                      fontSize: 42,
                                      fontWeight: FontWeight.w800,
                                      color: const Color(0xFF333333),
                                      letterSpacing: -0.5,
                                      height: 1,
                                    ),
                                  ),
                                  Text(
                                    'PRO',
                                    style: GoogleFonts.poppins(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w700,
                                      color: const Color(0xFF6C63FF),
                                      letterSpacing: 3,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            
                            const SizedBox(height: 24),
                            
                            // Tagline with Animation
                            AnimatedOpacity(
                              duration: const Duration(milliseconds: 1000),
                              opacity: _textOpacity,
                              child: Text(
                                'Learn Anytime, Anywhere',
                                style: GoogleFonts.poppins(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            
            // Bottom Section with Progress & RLV Nexus
            Padding(
              padding: const EdgeInsets.only(bottom: 40),
              child: Column(
                children: [
                  // Loading Indicator
                  SizedBox(
                    width: 200,
                    child: LinearProgressIndicator(
                      value: _animation.value,
                      backgroundColor: Colors.grey[200],
                      valueColor: AlwaysStoppedAnimation<Color>(const Color(0xFF6C63FF)),
                      borderRadius: BorderRadius.circular(10),
                      minHeight: 6,
                    ),
                  ),
                  
                  const SizedBox(height: 20),
                  
                  // Loading Text
                  Text(
                    'Loading your learning experience...',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.grey[500],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  
                  const SizedBox(height: 40),
                  
                  // RLV Nexus Footer
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withAlpha(26),
                          blurRadius: 20,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Logo/Icon
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: const Color(0xFF6C63FF).withAlpha(26),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(
                            Icons.rocket_launch_rounded,
                            size: 18,
                            color: Color(0xFF6C63FF),
                          ),
                        ),
                        
                        const SizedBox(width: 12),
                        
                        // Text
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'A Product by',
                              style: GoogleFonts.poppins(
                                fontSize: 10,
                                color: Colors.grey[500],
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            Text(
                              'RLV NEXUS',
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                color: const Color(0xFF6C63FF),
                                fontWeight: FontWeight.w700,
                                letterSpacing: 1,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
