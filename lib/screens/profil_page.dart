import 'package:flutter/material.dart';
import 'package:tontine_app/screens/login_screen.dart';

class ProfilPage extends StatefulWidget {
  const ProfilPage({
    super.key,
    this.fullName = 'Boris JOHNSON',
    this.phoneNumber = '+228 93 45 31 86',
    this.memberSince = 'Septembre 2025',
    this.avatarUrl = 'assets/images/profile.jpg',
    this.activeTontines = 3,
    this.totalSaved = '1.25M FCFA',
    this.reliability = '98%',
    this.isIdentityVerified = true,
    this.paymentMethod = 'Mixx By Yas lié',
  });

  final String fullName;
  final String phoneNumber;
  final String memberSince;
  final String? avatarUrl;

  final int activeTontines;
  final String totalSaved;
  final String reliability;

  final bool isIdentityVerified;
  final String paymentMethod;

  @override
  State<ProfilPage> createState() => _ProfilPageState();
}

class _ProfilPageState extends State<ProfilPage> {
  String _selectedLanguage = 'Français';

  static const Color _background = Color(0xFFF8FAFC);
  static const Color _dark = Color(0xFF0F172A);
  static const Color _grey = Color(0xFF94A3B8);
  static const Color _border = Color(0xFFE2E8F0);
  static const Color _primary = Color(0xFF16A34A);

  Future<void> _showLanguageSelector() async {
    final language = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Choisir une langue',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: _dark,
                  ),
                ),

                const SizedBox(height: 16),

                _LanguageOption(
                  language: 'Français',
                  selected: _selectedLanguage == 'Français',
                ),

                _LanguageOption(
                  language: 'English',
                  selected: _selectedLanguage == 'English',
                ),
              ],
            ),
          ),
        );
      },
    );

    if (language != null) {
      setState(() => _selectedLanguage = language);
    }
  }

  void logout() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
      (route) => false,
    );
  }

  Future<void> _confirmLogout() async {
    final shouldLogout = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Se déconnecter ?'),
          content: const Text(
            'Voulez-vous vraiment vous déconnecter de votre compte ?',
            style: TextStyle(color: _dark, fontSize: 18),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Annuler', style: TextStyle(fontSize: 16)),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text(
                'Se déconnecter',
                style: TextStyle(color: Colors.red, fontSize: 16),
              ),
            ),
          ],
        );
      },
    );

    if (shouldLogout == true) {
      logout();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),

              _buildProfileHeader(),

              _buildStatistics(),
              _buildMenu(),
              const SizedBox(height: 20),
              const Center(
                child: Text(
                  'TontineApp v1.0.0',
                  style: TextStyle(color: _grey, fontSize: 11),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return const Padding(
      padding: EdgeInsets.fromLTRB(24, 16, 24, 12),
      child: Text(
        'Mon profil',
        style: TextStyle(
          color: _dark,
          fontSize: 24,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              CircleAvatar(
                radius: 36,
                backgroundColor: const Color(0xFFDCFCE7),
                backgroundImage: widget.avatarUrl != null
                    ? AssetImage(widget.avatarUrl!)
                    : null,
                child: widget.avatarUrl == null
                    ? const Icon(Icons.person, size: 38, color: _primary)
                    : null,
              ),
              Positioned(
                right: -2,
                bottom: -2,
                child: Material(
                  color: _primary,
                  shape: const CircleBorder(),
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    child: const Padding(
                      padding: EdgeInsets.all(6),
                      child: Icon(
                        Icons.camera_alt_outlined,
                        color: Colors.white,
                        size: 13,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(
                child: Text(
                  widget.fullName,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: _dark,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 6),

              const Icon(Icons.verified, color: _primary, size: 16),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            '${widget.phoneNumber} • Membre depuis ${widget.memberSince}',
            textAlign: TextAlign.center,
            style: const TextStyle(color: _grey, fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildStatistics() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
      child: Row(
        children: [
          Expanded(
            child: _StatItem(
              value: '${widget.activeTontines}',
              label: 'Tontines actives',
            ),
          ),

          _buildVerticalDivider(),

          Expanded(
            child: _StatItem(
              value: widget.totalSaved,
              label: 'Épargnés',
              valueColor: _primary,
            ),
          ),

          _buildVerticalDivider(),

          Expanded(
            child: _StatItem(
              value: widget.reliability,
              label: 'Fiabilité',
              valueColor: const Color(0xFFEAB308),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVerticalDivider() {
    return Container(height: 32, width: 1, color: _border);
  }

  Widget _buildMenu() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          _ProfileMenuTile(
            icon: Icons.person_outline,
            title: 'Informations personnelles',
          ),
          _ProfileMenuTile(
            icon: Icons.verified_user_outlined,
            title: "Vérification d'identité",
            trailing: _VerificationBadge(verified: widget.isIdentityVerified),
          ),
          _ProfileMenuTile(
            icon: Icons.lock_outline,
            title: 'Sécurité (PIN, biométrie)',
          ),
          _ProfileMenuTile(
            icon: Icons.account_balance_wallet_outlined,
            title: 'Paiement',
            subtitle: widget.paymentMethod,
          ),
          _ProfileMenuTile(
            icon: Icons.language,
            title: 'Langue',
            subtitle: _selectedLanguage,
            onTap: _showLanguageSelector,
          ),
          _ProfileMenuTile(
            icon: Icons.people_outline,
            title: 'Inviter des amis',
            subtitle: 'Via WhatsApp',
          ),
          _ProfileMenuTile(
            icon: Icons.logout,
            title: 'Se déconnecter',
            titleColor: const Color(0xFFEF4444),
            iconColor: const Color(0xFFEF4444),
            showArrow: false,
            onTap: _confirmLogout,
          ),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  const _StatItem({
    required this.value,
    required this.label,
    this.valueColor = const Color(0xFF0F172A),
  });

  final String value;
  final String label;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            value,
            style: TextStyle(
              color: valueColor,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Color.fromARGB(255, 0, 0, 0),
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}

class _ProfileMenuTile extends StatelessWidget {
  const _ProfileMenuTile({
    required this.icon,
    required this.title,
    this.onTap,
    this.subtitle,
    this.trailing,
    this.titleColor = const Color(0xFF0F172A),
    this.iconColor = const Color(0xFF64748B),
    this.showArrow = true,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final Color titleColor;
  final Color iconColor;
  final bool showArrow;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      child: InkWell(
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: 54),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: const BoxDecoration(
            border: Border(bottom: BorderSide(color: Color(0xFFE2E8F0))),
          ),
          child: Row(
            children: [
              Icon(icon, size: 19, color: iconColor),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    color: titleColor,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              if (trailing != null) ...[trailing!, const SizedBox(width: 8)],
              if (subtitle != null)
                Flexible(
                  child: Text(
                    subtitle!,
                    textAlign: TextAlign.end,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Color(0xFF94A3B8),
                      fontSize: 14,
                    ),
                  ),
                ),
              if (showArrow) ...[
                const SizedBox(width: 6),
                const Icon(
                  Icons.chevron_right,
                  color: Color(0xFF94A3B8),
                  size: 20,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _VerificationBadge extends StatelessWidget {
  const _VerificationBadge({required this.verified});

  final bool verified;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: verified ? const Color(0xFFDCFCE7) : const Color(0xFFFEF3C7),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        verified ? 'Vérifié' : 'À vérifier',
        style: TextStyle(
          color: verified ? const Color(0xFF16A34A) : const Color(0xFFD97706),
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _LanguageOption extends StatelessWidget {
  const _LanguageOption({required this.language, required this.selected});

  final String language;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(language),
      trailing: selected
          ? const Icon(Icons.check_circle, color: Color(0xFF16A34A))
          : null,
      onTap: () => Navigator.pop(context, language),
    );
  }
}
