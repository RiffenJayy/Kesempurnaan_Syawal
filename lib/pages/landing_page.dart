import 'dart:async';
import 'package:flutter/material.dart';
import '../theme.dart';

class LandingPage extends StatefulWidget {
  // Callback to signal completion instead of navigating
  final VoidCallback onFinished;

  const LandingPage({
    super.key,
    required this.onFinished,
  });

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // Auto-finish after 5 seconds
    _timer = Timer(const Duration(seconds: 45), widget.onFinished);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        onTap: widget.onFinished, // Tap to skip immediately
        child: Stack(
          fit: StackFit.expand,
          children: [
            // 1. Background Image
            Image.network(
              'https://images.unsplash.com/photo-1681597087914-84eb955855a5?ixlib=rb-4.1.0&q=80&w=1080',
              fit: BoxFit.cover,
            ),
            
            // 2. Dark Overlay
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppTheme.emerald950.withOpacity(0.7),
                    AppTheme.emerald900.withOpacity(0.9),
                  ],
                ),
              ),
            ),

            // 3. Content
            SafeArea(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Spacer(),
                  // Logo
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.1),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white.withOpacity(0.2)),
                    ),
                    child: const Icon(
                      Icons.mosque, 
                      size: 60, 
                      color: AppTheme.emerald200,
                    ),
                  ),
                  const SizedBox(height: 30),
                  
                  // App Title
                  Text(
                    "Kesempurnaan\nSyawal",
                    textAlign: TextAlign.center,
                    style: AppTheme.fontTitle.copyWith(
                      fontSize: 42,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      height: 1.2,
                      shadows: [
                        Shadow(
                          color: Colors.black.withOpacity(0.3),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        )
                      ]
                    ),
                  ),
                  const Spacer(),
                  
                  // Loading Indicator
                  Column(
                    children: [
                      const CircularProgressIndicator(
                        color: AppTheme.emerald300,
                        strokeWidth: 2,
                      ),
                      const SizedBox(height: 20),
                      Text(
                        "Sentuh untuk teruskan",
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.5),
                          fontSize: 12,
                          letterSpacing: 2,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}