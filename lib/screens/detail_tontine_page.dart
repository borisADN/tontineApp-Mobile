import 'package:flutter/material.dart';
import 'package:tontine_app/screens/paiement_page.dart';
import 'package:tontine_app/widgets/calendar_tontine_tab.dart';
import 'package:tontine_app/widgets/discussion_tontine_tab.dart';
import 'package:tontine_app/widgets/paiements_tontine_tab.dart';

import 'tontines_page.dart';

class DetailTontinePage extends StatefulWidget {
  final TontineItem tontine;
  final VoidCallback? onContribute;

  const DetailTontinePage({
    super.key,
    required this.tontine,
    this.onContribute,
  });

  @override
  State<DetailTontinePage> createState() => _DetailTontinePageState();
}

class _DetailTontinePageState extends State<DetailTontinePage> {
  static const Color primary = Color(0xFF16A34A);
  static const Color dark = Color(0xFF0F172A);
  static const Color grey = Color(0xFF64748B);
  static const Color background = Color(0xFFF8FAFC);
  static const Color border = Color(0xFFE2E8F0);

  int selectedTab = 0;

  final List<_MemberItem> members = const [
    _MemberItem(
      name: 'Mamadou (Vous)',
      round: 8,
      status: 'À jour',
      color: Color(0xFF16A34A),
      isCurrentUser: true,
    ),
    _MemberItem(
      name: 'Fatou',
      round: 3,
      status: 'À jour',
      color: Color(0xFF2563EB),
    ),
    _MemberItem(
      name: 'Ibrahim',
      round: 5,
      status: 'En retard',
      color: Color(0xFFEAB308),
    ),
    _MemberItem(
      name: 'Aïcha',
      round: 1,
      status: 'À jour',
      color: Color(0xFF9333EA),
    ),
  ];

  TontineItem get tontine => widget.tontine;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: background,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),

            // La carte et les onglets restent visibles
            _buildSummaryCard(),

            _buildTabs(),
            // je suis ici!
            // Le contenu occupe l'espace restant
            Expanded(child: _buildSelectedContent()),

            // Masquer le bouton pendant la saisie
            if (MediaQuery.of(context).viewInsets.bottom == 0)
              _buildBottomAction(),
          ],
        ),
      ),
    );
  }

  // HEADER
  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 12),
      child: Row(
        children: [
          Material(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () => Navigator.pop(context),
              child: Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  border: Border.all(color: border),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.arrow_back_rounded,
                  color: dark,
                  size: 20,
                ),
              ),
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Text(
              tontine.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: dark,
                fontSize: 24,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),

          const SizedBox(width: 8),

          IconButton(
            onPressed: () {
              // ScaffoldMessenger.of(context).showSnackBar(
              //   const SnackBar(content: Text('Options de la tontine à venir.')),
              // );
            },
            icon: const Icon(Icons.more_vert_rounded),
            color: dark,
          ),
        ],
      ),
    );
  }

  // CARTE RECAPITULATIVE
  Widget _buildSummaryCard() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 16),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF16A34A), Color(0xFF0F766E)],
          ),
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Cagnotte totale',
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.8),
                          fontSize: 14,
                        ),
                      ),

                      const SizedBox(height: 5),

                      FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          tontine.totalPot,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 30,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 8),

                _buildWhitePill(
                  'Tour ${tontine.currentRound}/${tontine.totalMembers}',
                ),
              ],
            ),

            const SizedBox(height: 18),

            Container(height: 1, color: Colors.white.withValues(alpha: 0.2)),

            const SizedBox(height: 16),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Cotisation ${_frequencyLabel(tontine.frequency)}',
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.75),
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        tontine.contribution,
                        style: const TextStyle(
                          color: Color(0xFFEAB308),
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                _buildRolePill(tontine.userRole),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWhitePill(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(100),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 14,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Widget _buildRolePill(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: primary,
          fontSize: 14,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  // ONGLETS
  Widget _buildTabs() {
    const tabs = ['Membres', 'Calendrier', 'Paiements', 'Discussion'];

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: border)),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Row(
          children: List.generate(tabs.length, (index) {
            final isSelected = selectedTab == index;

            return GestureDetector(
              onTap: () {
                setState(() {
                  selectedTab = index;
                });
              },
              child: Container(
                margin: const EdgeInsets.only(right: 22),
                padding: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: isSelected ? primary : Colors.transparent,
                      width: 3,
                    ),
                  ),
                ),
                child: Text(
                  tabs[index],
                  style: TextStyle(
                    color: isSelected ? primary : const Color(0xFF94A3B8),
                    fontSize: 16,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }

  // CONTENU DE L'ONGLET
  Widget _buildSelectedContent() {
    switch (selectedTab) {
      case 0:
        return _buildMembersTab();
      case 1:
        return CalendarTontineTab(tontineName: widget.tontine.name);
      case 2:
        return PaiementsTontineTab(
          tontineName: widget.tontine.name,
          contributionAmount: widget.tontine.contribution,
        );
      case 3:
        return DiscussionTontineTab(tontineName: widget.tontine.name);
      default:
        return const SizedBox.shrink();
    }
  }

  // ONGLET MEMBRES
  Widget _buildMembersTab() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 4, 24, 16),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Liste des membres',
              style: TextStyle(
                color: dark,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              '${tontine.members}/${tontine.totalMembers} membres',
              style: const TextStyle(
                color: grey,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ...members.map(_buildMemberCard),
      ],
    );
  }

  Widget _buildMemberCard(_MemberItem member) {
    final bool isLate = member.status == 'En retard';

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: border),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: member.color,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                member.name.substring(0, 1).toUpperCase(),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  member.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: dark,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Tour ${member.round}',
                  style: const TextStyle(
                    color: Color(0xFF94A3B8),
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
            decoration: BoxDecoration(
              color: isLate ? const Color(0xFFFEF9C3) : const Color(0xFFDCFCE7),
              borderRadius: BorderRadius.circular(100),
            ),
            child: Text(
              isLate ? 'En retard' : '✓ À jour',
              style: TextStyle(
                color: isLate ? const Color(0xFFEAB308) : primary,
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // AUTRES ONGLETS : PLACEHOLDERS
  Widget _buildComingSoonTab(IconData icon, String title, String description) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
      child: Center(
        child: Column(
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: const BoxDecoration(
                color: Color(0xFFDCFCE7),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: primary, size: 30),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: const TextStyle(
                color: dark,
                fontSize: 17,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              description,
              textAlign: TextAlign.center,
              style: const TextStyle(color: grey, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }

  // BOUTON DE COTISATION
  Widget _buildBottomAction() {
    return AnimatedPadding(
      duration: const Duration(milliseconds: 200),
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom > 0 ? 0 : 0,
      ),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(24, 14, 24, 16),
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: border)),
        ),
        child: SafeArea(
          top: false,
          child: SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: widget.onContribute ?? _openPaymentPage,
              style: ElevatedButton.styleFrom(
                backgroundColor: primary,
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 17),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Text(
                'Cotiser maintenant (${tontine.contribution})',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _openPaymentPage() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PaiementPage(
          tontineName: widget.tontine.name,
          contributionAmount: widget.tontine.contribution,
        ),
      ),
    );
  }

  String _frequencyLabel(String frequency) {
    switch (frequency.toLowerCase()) {
      case 'semaine':
        return 'hebdomadaire';
      case 'mois':
        return 'mensuelle';
      case 'jour':
        return 'journalière';
      default:
        return frequency;
    }
  }
}

class _MemberItem {
  final String name;
  final int round;
  final String status;
  final Color color;
  final bool isCurrentUser;

  const _MemberItem({
    required this.name,
    required this.round,
    required this.status,
    required this.color,
    this.isCurrentUser = false,
  });
}
