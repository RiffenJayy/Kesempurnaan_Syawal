import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import '../theme.dart';

class RayaDecorations extends StatefulWidget {
  const RayaDecorations({super.key});

  @override
  State<RayaDecorations> createState() => _RayaDecorationsState();
}

class _RayaDecorationsState extends State<RayaDecorations> with TickerProviderStateMixin {
  late AnimationController _swingController;
  late Animation<double> _swingAnimation;

  late AnimationController _floatController;
  late Animation<double> _floatAnimation;

  late AnimationController _twinkleController;

  final List<Offset> _starPositions = [];
  final int _starCount = 15;

  @override
  void initState() {
    super.initState();

    // 1. Ketupat Swing Animation (Pendulum)
    _swingController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat(reverse: true);
    
    _swingAnimation = Tween<double>(begin: -0.15, end: 0.15).animate(
      CurvedAnimation(parent: _swingController, curve: Curves.easeInOut),
    );

    // 2. Moon Float Animation
    _floatController = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    )..repeat(reverse: true);

    _floatAnimation = Tween<double>(begin: -5.0, end: 5.0).animate(
      CurvedAnimation(parent: _floatController, curve: Curves.easeInOut),
    );

    // 3. Star Twinkle (Opacity)
    _twinkleController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);

    // Generate random star positions
    final random = math.Random();
    for (int i = 0; i < _starCount; i++) {
      _starPositions.add(Offset(
        random.nextDouble() * 400, // Random X
        random.nextDouble() * 300, // Random Y
      ));
    }
  }

  @override
  void dispose() {
    _swingController.dispose();
    _floatController.dispose();
    _twinkleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Stack(
        children: [
          // --- Twinkling Stars ---
          ..._starPositions.map((pos) {
            return Positioned(
              left: pos.dx,
              top: pos.dy,
              child: FadeTransition(
                opacity: _twinkleController.drive(
                  CurveTween(curve: const Interval(0.0, 1.0, curve: Curves.easeInOut)),
                ),
                child: Icon(
                  Icons.star, 
                  color: Colors.white.withOpacity(0.4), 
                  size: math.Random().nextBool() ? 8 : 12,
                ),
              ),
            );
          }),

          // --- Hanging Ketupat (Left) ---
          Positioned(
            top: -20,
            left: 20,
            child: AnimatedBuilder(
              animation: _swingAnimation,
              builder: (context, child) {
                return Transform.rotate(
                  angle: _swingAnimation.value,
                  alignment: Alignment.topCenter,
                  child: child,
                );
              },
              child: _buildKetupat(),
            ),
          ),

          // --- Hanging Ketupat (Right) ---
          Positioned(
            top: -30,
            right: 20,
            child: AnimatedBuilder(
              animation: _swingAnimation,
              builder: (context, child) {
                return Transform.rotate(
                  angle: -_swingAnimation.value, // Swing opposite way
                  alignment: Alignment.topCenter,
                  child: child,
                );
              },
              child: _buildKetupat(scale: 0.8), 
            ),
          ),

          // --- Floating Moon ---
          Positioned(
            top: 60,
            right: 80,
            child: AnimatedBuilder(
              animation: _floatAnimation,
              builder: (context, child) {
                return Transform.translate(
                  offset: Offset(0, _floatAnimation.value),
                  child: child,
                );
              },
              child: Opacity(
                opacity: 0.8,
                child: Icon(
                  LucideIcons.moon,
                  size: 40,
                  color: AppTheme.emerald200.withOpacity(0.6),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildKetupat({double scale = 1.0}) {
    return Transform.scale(
      scale: scale,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // The String
          Container(
            width: 2,
            height: 60,
            color: const Color(0xFFD1FAE5),
          ),
          // The Ketupat Body (Rotated Square)
          Transform.rotate(
            angle: 0.785, // 45 degrees
            child: Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: const Color(0xFF10B981),
                border: Border.all(color: const Color(0xFFD1FAE5), width: 2),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  )
                ],
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFF34D399),
                    Color(0xFF065F46),
                  ],
                ),
              ),
              child: GridView.count(
                crossAxisCount: 2,
                padding: EdgeInsets.zero,
                physics: const NeverScrollableScrollPhysics(),
                children: List.generate(4, (index) => Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white.withOpacity(0.2), width: 0.5),
                  ),
                )),
              ),
            ),
          ),
          // The Tail
          Transform.translate(
            offset: const Offset(0, -10),
            child: Container(
              width: 2,
              height: 30,
              color: const Color(0xFFD1FAE5),
            ),
          ),
        ],
      ),
    );
  }
}