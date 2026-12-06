import 'package:flutter/material.dart';
import 'package:tontine_app/screens/onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  static const Color primaryGreen = Color(0xFF16A34A);
  static const Color primaryBlue = Color(0xFF2563EB);
  static const Color accentYellow = Color(0xFFEAB308);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulseController;
  late final Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();

    // Initialisation de l'animation
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );

    _pulseAnimation = Tween<double>(begin: 0.8, end: 1.2).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    // Démarrage de l'animation
    _pulseController.repeat(reverse: true);

    // Redirection automatique après 5 secondes
    _navigateToOnboarding();
  }

  Future<void> _navigateToOnboarding() async {
    await Future.delayed(const Duration(seconds: 5));

    if (!mounted) return;

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const OnboardingScreen()),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [SplashScreen.primaryGreen, SplashScreen.primaryBlue],
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: IntrinsicHeight( // IntrinsicHeight ensures the child takes up the full height of the screen
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 16,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const SizedBox(height: 28),

                          // Contenu principal
                          Column(
                            children: const [
                              _AppLogo(),

                              SizedBox(height: 32),

                              _SplashIllustration(),
                              SizedBox(height: 32),
                              _SplashDescription(),
                            ],
                          ),

                          // Indicateurs animés
                          _PageIndicators(animation: _pulseAnimation),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

// LOGO

class _AppLogo extends StatelessWidget {
  const _AppLogo();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 3.5),
          ),
          child: Center(
            child: Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: SplashScreen.primaryGreen,
                  width: 2.5,
                ),
              ),
              child: Center(
                child: Container(
                  width: 10,
                  height: 10,
                  decoration: const BoxDecoration(
                    color: SplashScreen.accentYellow,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),
          ),
        ),

        const SizedBox(width: 8),

        RichText(
          text: const TextSpan(
            style: TextStyle(
              fontSize: 33,
              fontWeight: FontWeight.w700,
              fontFamily: 'Baloo',
            ),
            children: [
              TextSpan(
                text: 'Tontine',
                style: TextStyle(color: Colors.white),
              ),
              TextSpan(
                text: 'App',
                style: TextStyle(color: SplashScreen.primaryGreen),
              ),
            ],
          ),
        ),

      ],
    );
  }
}

// ILLUSTRATION

class _SplashIllustration extends StatelessWidget {
  const _SplashIllustration();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 260,
      height: 260,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 260,
            height: 260,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.08),
              shape: BoxShape.circle,
            ),
          ),
          Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
          ),
          ClipOval(
            child: Image.asset(
              'assets/images/welcome_illustration.png',
              width: 160,
              height: 160,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 160,
                  height: 160,
                  color: Colors.white,
                  child: const Icon(
                    Icons.groups_rounded,
                    size: 64,
                    color: SplashScreen.primaryGreen,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// --------------------------------------------------
// DESCRIPTION
// --------------------------------------------------

class _SplashDescription extends StatelessWidget {
  const _SplashDescription();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          "L'épargne collective simplifiée",
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
        ),
        
        const SizedBox(height: 8),

        Opacity(
          opacity: 0.70,
          child: const Text(
            'Sécurisé • Automatique • Transparent',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white, fontSize: 14),
          ),
        ),

      ],
    );
  }
}

// INDICATEURS ANIMÉS

class _PageIndicators extends StatelessWidget {
  final Animation<double> animation;

  const _PageIndicators({required this.animation});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _Indicator(animation: animation),
        const SizedBox(width: 6),
        _Indicator(animation: animation),
        const SizedBox(width: 6),
        _Indicator(animation: animation),
      ],
    );
  }
}

class _Indicator extends StatelessWidget {
  final Animation<double> animation;

  const _Indicator({required this.animation});

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: animation,
      child: Container(
        width: 8,
        height: 8,
        decoration: const BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}
