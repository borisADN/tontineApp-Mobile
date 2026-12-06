import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';

class InviterPage extends StatelessWidget {
  final String invitationCode;
  final String? invitationLink;

  const InviterPage({
    super.key,
    this.invitationCode = 'BORIS2026',
    this.invitationLink =
        'https://play.google.com/store/apps/details?id=com.tontine.app',
  });

  static const Color primary = Color(0xFF16A34A);
  static const Color dark = Color(0xFF0F172A);
  static const Color grey = Color(0xFF64748B);
  static const Color border = Color(0xFFE2E8F0);
  static const Color background = Color(0xFFF8FAFC);

  String get _invitationMessage {
    final link = invitationLink;

    return '''
Rejoins-moi sur notre application de tontine !

Épargnons ensemble et réalisons nos projets grâce aux tontines.

Mon code d'invitation : $invitationCode
${link != null ? '\nTélécharge l’application ici : $link' : ''}

À bientôt !
''';
  }

  Future<void> _shareInvitation(BuildContext context) async {
    try {
      await SharePlus.instance.share(
        ShareParams(
          text: _invitationMessage,
          subject: 'Invitation à rejoindre notre application de tontine',
        ),
      );
    } catch (e) {
      if (!context.mounted) return;
      // print('Erreur lors du partage de l’invitation : $e');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Impossible de partager l’invitation.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  Future<void> _copyCode(BuildContext context) async {
    await Clipboard.setData(ClipboardData(text: invitationCode));

    if (!context.mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Code d’invitation copié !'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Future<void> _copyLink(BuildContext context) async {
    if (invitationLink == null) return;

    await Clipboard.setData(ClipboardData(text: invitationLink!));

    if (!context.mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Lien d’invitation copié !'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context),

              const SizedBox(height: 26),

              _buildHero(),

              const SizedBox(height: 26),

              _buildShareButton(context),

              const SizedBox(height: 28),

              _buildCodeSection(context),

              if (invitationLink != null) ...[
                const SizedBox(height: 18),
                _buildLinkSection(context),
              ],
              const SizedBox(height: 28),
              _buildBenefits(),
            ],
          ),
        ),
      ),
    );
  }

  // HEADER

  Widget _buildHeader(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(13),
              border: Border.all(color: border),
            ),
            child: const Icon(Icons.arrow_back_rounded, color: dark, size: 21),
          ),
        ),
        const SizedBox(width: 14),
        const Expanded(
          child: Text(
            'Inviter des amis',
            style: TextStyle(
              color: dark,
              fontSize: 22,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ],
    );
  }

  // HERO

  Widget _buildHero() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: const Color(0xFFDCFCE7),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: primary.withValues(alpha: 0.10),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: const Icon(
              Icons.people_alt_rounded,
              color: primary,
              size: 30,
            ),
          ),

          const SizedBox(height: 22),

          const Text(
            'Épargnez ensemble !',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: dark,
              fontSize: 23,
              fontWeight: FontWeight.w800,
            ),
          ),

          const SizedBox(height: 10),

          const Text(
            'Faites découvrir notre application à vos proches '
            'et invitez-les à rejoindre une communauté '
            'd’épargne collaborative.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFF166534),
              fontSize: 17,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  // SHARE BUTTON

  Widget _buildShareButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 54,
      child: ElevatedButton.icon(
        onPressed: () => _shareInvitation(context),
        icon: const Icon(Icons.share_rounded, size: 20),
        label: const Text(
          'Inviter mes amis',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
      ),
    );
  }

  // INVITATION CODE

  Widget _buildCodeSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Votre code d’invitation',
          style: TextStyle(
            color: dark,
            fontSize: 20,
            fontWeight: FontWeight.w800,
          ),
        ),

        const SizedBox(height: 6),

        const Text(
          'Partagez ce code avec vos proches.',
          style: TextStyle(color: grey, fontSize: 18),
        ),

        const SizedBox(height: 13),

        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 17),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: border),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  invitationCode,
                  style: const TextStyle(
                    color: dark,
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.5,
                  ),
                ),
              ),

              GestureDetector(
                onTap: () => _copyCode(context),
                child: const Row(
                  children: [
                    Icon(Icons.copy_rounded, color: primary, size: 18),
                    SizedBox(width: 6),
                    Text(
                      'Copier',
                      style: TextStyle(
                        color: primary,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // INVITATION LINK

  Widget _buildLinkSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Lien de téléchargement',
          style: TextStyle(
            color: dark,
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: border),
          ),
          child: Row(
            children: [
              const Icon(Icons.link_rounded, color: grey, size: 20),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  invitationLink!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: grey, fontSize: 16),
                ),
              ),
              GestureDetector(
                onTap: () => _copyLink(context),
                child: const Icon(Icons.copy_rounded, color: primary, size: 19),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // BENEFITS

  Widget _buildBenefits() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Pourquoi inviter vos proches ?',
          style: TextStyle(
            color: dark,
            fontSize: 20,
            fontWeight: FontWeight.w800,
          ),
        ),

        const SizedBox(height: 16),

        _buildBenefitItem(
          icon: Icons.groups_rounded,
          title: 'Épargner ensemble',
          description: 'Créez des tontines avec vos proches.',
        ),
        const SizedBox(height: 15),

        _buildBenefitItem(
          icon: Icons.trending_up_rounded,
          title: 'Réaliser vos projets',
          description: 'Avancez ensemble vers vos objectifs.',
        ),
        const SizedBox(height: 15),

        _buildBenefitItem(
          icon: Icons.handshake_outlined,
          title: 'Renforcer la confiance',
          description: 'Participez à une communauté solidaire.',
        ),
      ],
    );
  }

  Widget _buildBenefitItem({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Row(
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: const Color(0xFFDCFCE7),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: primary, size: 21),
        ),

        const SizedBox(width: 12),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: dark,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: const TextStyle(color: grey, fontSize: 16),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
