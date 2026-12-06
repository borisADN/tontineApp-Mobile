import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:tontine_app/screens/historique_page.dart';
import 'package:tontine_app/screens/inviter_page.dart';
import 'package:tontine_app/screens/notifications_page.dart';
import 'package:tontine_app/screens/selection_cotisation_page.dart';
import 'package:tontine_app/screens/statistiques_page.dart';
import 'package:tontine_app/screens/tontines_page.dart';

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  static const Color primary = Color(0xFF16A34A);
  static const Color darkGreen = Color(0xFF0F766E);
  static const Color background = Color(0xFFF8FAFC);
  static const Color dark = Color(0xFF0F172A);
  static const Color grey = Color(0xFF64748B);
  static const Color border = Color(0xFFE2E8F0);

  void _goToNotifications(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const NotificationsPage()),
    );
  }

  void _goToCotiser(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const SelectionCotisationPage()),
    );
  }

  void _goToTontinesPage(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const TontinesPage(onCreateTontine: null),
      ),
    );
  }

  void _goToInviter(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const InviterPage()),
    );
  }

  void _goToStatistiques(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const StatistiquesPage()),
    );
  }

  void onHistoriqueTap(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const HistoriquePage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        bottom: false, // Mettre à false pour permettre le scroll jusqu'en bas
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context),

              const SizedBox(height: 22),

              _buildFinancialCard(),

              const SizedBox(height: 12),

              _buildNextTurnCard(),

              const SizedBox(height: 26),

              _buildSectionTitle('Actions rapides'),

              const SizedBox(height: 14),

              _buildQuickActions(context),

              const SizedBox(height: 28),

              _buildRecentHeader(context),

              const SizedBox(height: 14),

              _buildRecentTransactions(),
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
        const CircleAvatar(
          radius: 30,
          backgroundImage: AssetImage("assets/images/profile.jpg"),
        ),

        const SizedBox(width: 12),

        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Bonjour, Boris',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: dark,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
              SizedBox(height: 3),

              Text(
                'Membre Premium',
                style: TextStyle(color: grey, fontSize: 16),
              ),
            ],
          ),
        ),

        GestureDetector(
          onTap: () => _goToNotifications(context),
          child: Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(color: border),
            ),
            child: Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                const Icon(
                  Icons.notifications_none_rounded,
                  size: 25,
                  color: dark,
                ),
                Positioned(
                  right: 7,
                  top: 7,
                  child: Container(
                    width: 17,
                    height: 17,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      color: Color(0xFFEF4444),
                      shape: BoxShape.circle,
                    ),
                    child: const Text(
                      '3',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // FINANCIAL CARD
  Widget _buildFinancialCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [primary, darkGreen],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: primary.withValues(alpha: 0.17),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Solde disponible',
            style: TextStyle(color: Colors.white70, fontSize: 18),
          ),

          const SizedBox(height: 7),

          const FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              '320 000 FCFA',
              style: TextStyle(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.8,
              ),
            ),
          ),

          const SizedBox(height: 22),

          Container(height: 1, color: Colors.white.withValues(alpha: 0.22)),

          const SizedBox(height: 18),

          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Épargne totale tontines',
                      style: TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                    SizedBox(height: 5),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        '1 250 000 FCFA',
                        style: TextStyle(
                          color: Color(0xFFFDE68A),
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 8),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 11,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: const Text(
                  '3 Tontines actives',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // NEXT TURN

  Widget _buildNextTurnCard() {
    // Exemple : 12 jours restants sur un cycle de 30 jours.
    const int remainingDays = 12;
    const int totalDays = 30;

    // Progression écoulée du cycle.
    final double progress = (totalDays - remainingDays) / totalDays;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: border),
      ),
      child: Row(
        children: [
          CircularPercentIndicator(
            radius: 29,
            lineWidth: 4,
            percent: progress.clamp(0.0, 1.0),
            animation: true,
            animationDuration: 1000,
            circularStrokeCap: CircularStrokeCap.round,
            backgroundColor: const Color(0xFFDCFCE7),
            progressColor: primary,
            center: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '$remainingDays',
                  style: TextStyle(
                    color: primary,
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  'Jrs',
                  style: TextStyle(
                    color: grey,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 15),

          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'PROCHAIN TOUR',
                  style: TextStyle(
                    color: primary,
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.8,
                  ),
                ),

                SizedBox(height: 5),

                Text(
                  'Tontine Famille',
                  style: TextStyle(
                    color: dark,
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),

                SizedBox(height: 4),

                Text(
                  'Versement automatique de 500 000 FCFA',
                  style: TextStyle(color: grey, fontSize: 15),
                ),
              ],
            ),
          ),

          const Icon(Icons.chevron_right_rounded, color: grey, size: 25),
        ],
      ),
    );
  }

  // SECTION TITLE
  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: dark,
        fontSize: 17,
        fontWeight: FontWeight.w800,
      ),
    );
  }

  // QUICK ACTIONS
  Widget _buildQuickActions(BuildContext context) {
    final actions = [
      _QuickAction(
        title: 'Cotiser',
        icon: Icons.add_circle_outline_rounded,
        color: primary,
        background: const Color(0xFFDCFCE7),
        onTap: () => _goToCotiser(context),
      ),

      _QuickAction(
        title: 'Tontines',
        icon: Icons.groups_2_outlined,
        color: const Color(0xFF2563EB),
        background: const Color(0xFFDBEAFE),
        onTap: () => _goToTontinesPage(context),
      ),

      _QuickAction(
        title: 'Inviter',
        icon: Icons.person_add_alt_1_rounded,
        color: const Color(0xFF9333EA),
        background: const Color(0xFFF3E8FF),
        onTap: () => _goToInviter(context),
      ),

      _QuickAction(
        title: 'Statistiques',
        icon: Icons.bar_chart_rounded,
        color: const Color(0xFFF97316),
        background: const Color(0xFFFFEDD5),
        onTap: () => _goToStatistiques(context),
      ),
    ];

    return Row(
      children: actions.map((action) {
        return Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: _buildActionItem(action),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildActionItem(_QuickAction action) {
    return GestureDetector(
      onTap: action.onTap,
      child: Column(
        children: [
          Container(
            width: 55,
            height: 55,
            decoration: BoxDecoration(
              color: action.background,
              borderRadius: BorderRadius.circular(17),
            ),
            child: Icon(action.icon, color: action.color, size: 25),
          ),

          const SizedBox(height: 9),

          Text(
            action.title,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: dark,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // RECENT TRANSACTIONS HEADER
  Widget _buildRecentHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          'Cotisations récentes',
          style: TextStyle(
            color: dark,
            fontSize: 17,
            fontWeight: FontWeight.w800,
          ),
        ),
        GestureDetector(
          onTap: () => onHistoriqueTap(context),
          child: const Text(
            'Voir tout',
            style: TextStyle(
              color: primary,
              fontSize: 13,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }

  // RECENT TRANSACTIONS
  Widget _buildRecentTransactions() {
    final transactions = [
      _Transaction(
        name: 'Tontine Amis',
        description: 'Paiement réussi via MTN',
        amount: '+25 000 FCFA',
        date: "Aujourd'hui, 14:32",
        icon: Icons.people_alt_outlined,
      ),
      _Transaction(
        name: 'Tontine Famille',
        description: 'Paiement réussi via Orange',
        amount: '+50 000 FCFA',
        date: 'Hier, 10:15',
        icon: Icons.home_outlined,
      ),
      _Transaction(
        name: 'Tontine Bureau',
        description: 'Paiement réussi via Wave',
        amount: '+15 000 FCFA',
        date: '08 Nov, 17:40',
        icon: Icons.work_outline_rounded,
      ),
    ];

    return Column(
      children: transactions.map((transaction) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 9),
          child: _buildTransactionItem(transaction),
        );
      }).toList(),
    );
  }

  Widget _buildTransactionItem(_Transaction transaction) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: border.withValues(alpha: 0.65)),
      ),
      child: Row(
        children: [

          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: const Color(0xFFDCFCE7),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(transaction.icon, color: primary, size: 21),
          ),

          const SizedBox(width: 11),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  transaction.name,
                  style: const TextStyle(
                    color: dark,
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  transaction.description,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: grey, fontSize: 14),
                ),
              ],
            ),
          ),
          
          const SizedBox(width: 5),

          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                transaction.amount,
                style: const TextStyle(
                  color: primary,
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                transaction.date,
                style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 13),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// QUICK ACTION MODEL
class _QuickAction {
  final String title;
  final IconData icon;
  final Color color;
  final Color background;
  final VoidCallback? onTap;

  const _QuickAction({
    required this.title,
    required this.icon,
    required this.color,
    required this.background,
    this.onTap,
  });
}

// TRANSACTION MODEL
class _Transaction {
  final String name;
  final String description;
  final String amount;
  final String date;
  final IconData icon;

  const _Transaction({
    required this.name,
    required this.description,
    required this.amount,
    required this.date,
    required this.icon,
  });
}
