import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:tontine_app/screens/otp_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({
    super.key,
    this.onRequestOtp,
    this.onGoogleSignIn,
    this.onAppleSignIn,
  });

  final Future<void> Function(String phoneNumber)? onRequestOtp;
  final VoidCallback? onGoogleSignIn;
  final VoidCallback? onAppleSignIn;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  static const Color primaryGreen = Color(0xFF16A34A);
  static const Color darkColor = Color(0xFF0F172A);
  static const Color secondaryColor = Color(0xFF475569);
  static const Color borderColor = Color(0xFFE2E8F0);
  static const Color hintColor = Color(0xFF94A3B8);

  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();

  final bool _isLoading = false;

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _requestOtp() async {
    Navigator.of(context)
        .push(MaterialPageRoute(builder: (_) => const ScreenOtpVerification()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight - 48,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 28),

                    // Logo
                    const Center(child: _AppLogo()),

                    const SizedBox(height: 44),

                    // Titre et description
                    const Text(
                      'Connexion',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.w700,
                        color: darkColor,
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      'Renseignez votre numéro pour accéder à vos tontines.',
                      style: TextStyle(
                        fontSize: 18,
                        color: secondaryColor,
                        height: 1.5,
                      ),
                    ),

                    const SizedBox(height: 32),

                    // Formulaire téléphone
                    Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Numéro de téléphone',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: darkColor,
                            ),
                          ),
                          const SizedBox(height: 8),

                          TextFormField(
                            controller: _phoneController,
                            keyboardType: TextInputType.phone,
                            textInputAction: TextInputAction.done,
                            onFieldSubmitted: (_) => _requestOtp(),
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              LengthLimitingTextInputFormatter(8),
                            ],
                            validator: (value) {
                              final phone = value?.trim() ?? '';

                              if (phone.isEmpty) {
                                return 'Veuillez saisir votre numéro.';
                              }

                              if (phone.length != 8) {
                                return 'Le numéro doit contenir 8 chiffres.';
                              }

                              return null;
                            },
                            decoration: InputDecoration(
                              hintText: '93 45 31 86',
                              hintStyle: const TextStyle(
                                color: hintColor,
                                fontSize: 16,
                                fontFamily: 'Inter',
                              ),
                              prefixIcon: const Padding(
                                padding: EdgeInsets.symmetric(horizontal: 14),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      '🇹🇬',
                                      style: TextStyle(fontSize: 20),
                                    ),
                                    SizedBox(width: 8),
                                    Text(
                                      '+228',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        color: darkColor,
                                      ),
                                    ),
                                    SizedBox(width: 12),
                                    SizedBox(
                                      height: 24,
                                      child: VerticalDivider(
                                        width: 1,
                                        color: borderColor,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              prefixIconConstraints: const BoxConstraints(
                                minWidth: 0,
                                minHeight: 0,
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 18,
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: const BorderSide(
                                  color: borderColor,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: const BorderSide(
                                  color: primaryGreen,
                                  width: 1.5,
                                ),
                              ),
                              errorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: const BorderSide(color: Colors.red),
                              ),
                              focusedErrorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: const BorderSide(
                                  color: Colors.red,
                                  width: 1.5,
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 20),

                          // Bouton OTP
                          SizedBox(
                            width: double.infinity,
                            height: 56,
                            child: ElevatedButton(
                              onPressed: _isLoading ? null : _requestOtp,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: primaryGreen,
                                foregroundColor: Colors.white,
                                disabledBackgroundColor: primaryGreen
                                    .withValues(alpha: 0.6),
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                              child: _isLoading
                                  ? const SizedBox(
                                      height: 22,
                                      width: 22,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: Colors.white,
                                      ),
                                    )
                                  : const Text(
                                      'Recevoir le code OTP',
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 32),

                    // Séparateur
                    const Row(
                      children: [
                        Expanded(child: Divider(color: borderColor)),

                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 12),
                          child: Text(
                            'ou connectez-vous avec',
                            style: TextStyle(fontSize: 18, color: hintColor),
                          ),
                        ),

                        Expanded(child: Divider(color: borderColor)),
                      ],
                    ),

                    const SizedBox(height: 24),

                    // Connexion sociale
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        //google sign in button
                        _SocialButton(
                          onPressed: widget.onGoogleSignIn,
                          child: const FaIcon(
                            FontAwesomeIcons.google,
                            size: 24,
                            color: Color(0xFF4285F4),
                          ),
                        ),

                        const SizedBox(width: 24),

                        _SocialButton(
                          onPressed: widget.onAppleSignIn,
                          child: const FaIcon(
                            FontAwesomeIcons.apple,
                            size: 29,
                            color: darkColor,
                          ),
                        ),
                        
                      ],
                    ),

                    const SizedBox(height: 48),

                    // Mentions légales
                    Center(
                      child: TextButton(
                        onPressed: () {
                          // À relier aux pages légales.
                        },
                        child: const Text(
                          'Conditions générales & Politique de confidentialité',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 18,
                            color: hintColor,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _AppLogo extends StatelessWidget {
  const _AppLogo();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 48,
          height: 48,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Color(0xFF16A34A), width: 3.5),
                ),
              ),
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Color(0xFF2563EB), width: 2.5),
                ),
              ),
              Container(
                width: 10,
                height: 10,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFFEAB308),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        const Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: 'Tontine',
                style: TextStyle(
                  color: Color(0xFF0F172A),
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Baloo',
                ),
              ),
              TextSpan(
                text: 'App',
                style: TextStyle(
                  color: Color(0xFF16A34A),
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Baloo',
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SocialButton extends StatelessWidget {
  const _SocialButton({required this.child, this.onPressed});

  final Widget child;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 64,
      height: 64,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          padding: EdgeInsets.zero,
          side: const BorderSide(color: Color(0xFFE2E8F0), width: 1.5),
          shape: const CircleBorder(),
        ),
        child: child,
      ),
    );
  }
}
