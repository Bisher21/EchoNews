import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:news_app/core/utils/route/app_routes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  // ── Animation controllers ──────────────────────────────────────────────
  late AnimationController _bgController;
  late AnimationController _logoController;
  late AnimationController _textController;
  late AnimationController _particleController;
  late AnimationController _pulseController;
  late AnimationController _exitController;

  // ── Animations ─────────────────────────────────────────────────────────
  late Animation<double> _bgGradientAnim;
  late Animation<double> _logoScale;
  late Animation<double> _logoOpacity;
  late Animation<double> _logoRotation;
  late Animation<Offset> _titleSlide;
  late Animation<double> _titleOpacity;
  late Animation<Offset> _taglineSlide;
  late Animation<double> _taglineOpacity;
  late Animation<double> _particleAnim;
  late Animation<double> _pulseAnim;
  late Animation<double> _exitScale;
  late Animation<double> _exitOpacity;

  @override
  void initState() {
    super.initState();

    // Background gradient rotation
    _bgController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();
    _bgGradientAnim = Tween<double>(begin: 0, end: 1).animate(_bgController);

    // Floating particles
    _particleController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();
    _particleAnim =
        Tween<double>(begin: 0, end: 1).animate(_particleController);

    // Pulse glow behind logo
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);
    _pulseAnim = Tween<double>(begin: 0.85, end: 1.15).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    // Logo entrance: scale + opacity + slight rotation
    _logoController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _logoScale = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _logoController, curve: Curves.elasticOut),
    );
    _logoOpacity = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
          parent: _logoController,
          curve: const Interval(0, 0.4, curve: Curves.easeIn)),
    );
    _logoRotation = Tween<double>(begin: -0.3, end: 0.0).animate(
      CurvedAnimation(parent: _logoController, curve: Curves.elasticOut),
    );

    // Title slide up
    _textController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _titleSlide =
        Tween<Offset>(begin: const Offset(0, 0.6), end: Offset.zero).animate(
      CurvedAnimation(
          parent: _textController,
          curve: const Interval(0, 0.7, curve: Curves.easeOut)),
    );
    _titleOpacity = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
          parent: _textController,
          curve: const Interval(0, 0.5, curve: Curves.easeIn)),
    );
    _taglineSlide =
        Tween<Offset>(begin: const Offset(0, 0.8), end: Offset.zero).animate(
      CurvedAnimation(
          parent: _textController,
          curve: const Interval(0.3, 1.0, curve: Curves.easeOut)),
    );
    _taglineOpacity = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
          parent: _textController,
          curve: const Interval(0.3, 0.8, curve: Curves.easeIn)),
    );

    // Exit animation
    _exitController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _exitScale = Tween<double>(begin: 1.0, end: 1.08).animate(
      CurvedAnimation(parent: _exitController, curve: Curves.easeIn),
    );
    _exitOpacity = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(parent: _exitController, curve: Curves.easeIn),
    );

    _startSequence();
  }

  Future<void> _startSequence() async {
    await Future.delayed(const Duration(milliseconds: 200));
    _logoController.forward();
    await Future.delayed(const Duration(milliseconds: 500));
    _textController.forward();
    await Future.delayed(const Duration(milliseconds: 5000));
    await _exitController.forward();
    if (mounted) {
      Navigator.of(context).pushReplacementNamed(AppRoutes.home);
    }
  }

  @override
  void dispose() {
    _bgController.dispose();
    _logoController.dispose();
    _textController.dispose();
    _particleController.dispose();
    _pulseController.dispose();
    _exitController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: AnimatedBuilder(
        animation: Listenable.merge([
          _bgGradientAnim,
          _logoController,
          _textController,
          _particleAnim,
          _pulseAnim,
          _exitController,
        ]),
        builder: (context, _) {
          return FadeTransition(
            opacity: _exitOpacity,
            child: ScaleTransition(
              scale: _exitScale,
              child: Stack(
                children: [

                  _AnimatedBackground(animValue: _bgGradientAnim.value),


                  _FloatingParticles(
                      animValue: _particleAnim.value, size: size),


                  Positioned(
                    top: size.height * 0.12,
                    right: -60,
                    child: Transform.rotate(
                      angle: 0.4,
                      child: Container(
                        width: 200,
                        height: 6,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha:0.08),
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: size.height * 0.15,
                    right: -40,
                    child: Transform.rotate(
                      angle: 0.4,
                      child: Container(
                        width: 140,
                        height: 3,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.05),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                  ),


                  Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [

                        Stack(
                          alignment: Alignment.center,
                          children: [

                            Transform.scale(
                              scale: _pulseAnim.value,
                              child: Container(
                                width: 140,
                                height: 140,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: RadialGradient(
                                    colors: [
                                      Colors.blueAccent.withValues(alpha: 0.35),
                                      Colors.transparent,
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            // Inner glow ring
                            Transform.scale(
                              scale: _pulseAnim.value * 0.85,
                              child: Container(
                                width: 108,
                                height: 108,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: RadialGradient(
                                    colors: [
                                      Colors.white.withValues(alpha: 0.15),
                                      Colors.transparent,
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            // Logo container
                            FadeTransition(
                              opacity: _logoOpacity,
                              child: ScaleTransition(
                                scale: _logoScale,
                                child: Transform.rotate(
                                  angle: _logoRotation.value,
                                  child: Container(
                                    width: 96,
                                    height: 96,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      gradient: const LinearGradient(
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                        colors: [
                                          Color(0xFF2196F3),
                                          Color(0xFF0D47A1),
                                        ],
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: const Color(0xFF2196F3)
                                              .withValues(alpha: 0.55),
                                          blurRadius: 32,
                                          spreadRadius: 4,
                                        ),
                                      ],
                                    ),
                                    child: const Icon(
                                      Icons.article_rounded,
                                      color: Colors.white,
                                      size: 52,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 36),

                        // App title
                        ClipRect(
                          child: SlideTransition(
                            position: _titleSlide,
                            child: FadeTransition(
                              opacity: _titleOpacity,
                              child: ShaderMask(
                                shaderCallback: (bounds) =>
                                    const LinearGradient(
                                  colors: [
                                    Colors.white,
                                    Color(0xFFBBDEFB),
                                  ],
                                ).createShader(bounds),
                                child: const Text(
                                  'News',
                                  style: TextStyle(
                                    fontSize: 52,
                                    fontWeight: FontWeight.w900,
                                    color: Colors.white,
                                    letterSpacing: 4,
                                    height: 1.1,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 10),

                        // Tagline
                        ClipRect(
                          child: SlideTransition(
                            position: _taglineSlide,
                            child: FadeTransition(
                              opacity: _taglineOpacity,
                              child: const Text(
                                'Stay informed. Stay ahead.',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.white70,
                                  letterSpacing: 1.5,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),


                  Positioned(
                    bottom: 60,
                    left: 0,
                    right: 0,
                    child: FadeTransition(
                      opacity: _taglineOpacity,
                      child: Column(
                        children: [
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 80),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(4),
                              child: LinearProgressIndicator(
                                backgroundColor:
                                    Colors.white.withValues(alpha: 0.15),
                                valueColor:
                                    const AlwaysStoppedAnimation<Color>(
                                  Colors.white,
                                ),
                                minHeight: 3,
                              ),
                            ),
                          ),
                          const SizedBox(height: 14),
                          Text(
                            'Loading your news…',
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.5),
                              fontSize: 12,
                              letterSpacing: 1.2,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// ── Animated gradient background ──────────────────────────────────────────────
class _AnimatedBackground extends StatelessWidget {
  final double animValue;
  const _AnimatedBackground({required this.animValue});

  @override
  Widget build(BuildContext context) {
    final angle = animValue * 2 * math.pi;
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment(math.cos(angle) * 0.6, math.sin(angle) * 0.6),
          end: Alignment(-math.cos(angle) * 0.6, -math.sin(angle) * 0.6),
          colors: const [
            Color(0xFF0A1628),
            Color(0xFF0D2B55),
            Color(0xFF1565C0),
            Color(0xFF0A1628),
          ],
          stops: const [0.0, 0.35, 0.7, 1.0],
        ),
      ),
    );
  }
}

// ── Floating particles ─────────────────────────────────────────────────────
class _FloatingParticles extends StatelessWidget {
  final double animValue;
  final Size size;
  const _FloatingParticles({required this.animValue, required this.size});

  @override
  Widget build(BuildContext context) {
    final particles = _buildParticles();
    return Stack(
      children: particles
          .map((p) => _AnimatedParticle(particle: p, progress: animValue))
          .toList(),
    );
  }

  List<_Particle> _buildParticles() {
    final rand = math.Random(42);
    return List.generate(18, (i) {
      return _Particle(
        startX: rand.nextDouble() * size.width,
        startY: rand.nextDouble() * size.height,
        radius: rand.nextDouble() * 3 + 1,
        speed: rand.nextDouble() * 0.4 + 0.1,
        opacity: rand.nextDouble() * 0.35 + 0.08,
        phase: rand.nextDouble(),
      );
    });
  }
}

class _Particle {
  final double startX, startY, radius, speed, opacity, phase;
  const _Particle({
    required this.startX,
    required this.startY,
    required this.radius,
    required this.speed,
    required this.opacity,
    required this.phase,
  });
}

class _AnimatedParticle extends StatelessWidget {
  final _Particle particle;
  final double progress;
  const _AnimatedParticle(
      {required this.particle, required this.progress});

  @override
  Widget build(BuildContext context) {
    final t = (progress + particle.phase) % 1.0;
    final dy = -80.0 * t * particle.speed;
    final dx =
        math.sin(t * math.pi * 2 + particle.phase * 10) * 18 * particle.speed;
    final opacity = particle.opacity * (1 - (t - 0.5).abs() * 1.6).clamp(0, 1);

    return Positioned(
      left: particle.startX + dx,
      top: particle.startY + dy,
      child: Opacity(
        opacity: opacity,
        child: Container(
          width: particle.radius * 2,
          height: particle.radius * 2,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
