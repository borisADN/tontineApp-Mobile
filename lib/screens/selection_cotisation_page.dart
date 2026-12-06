import 'package:flutter/material.dart';

import 'paiement_page.dart';

class SelectionCotisationPage extends StatelessWidget {
  const SelectionCotisationPage({super.key});

  static const Color primary = Color(0xFF16A34A);
  static const Color dark = Color(0xFF0F172A);
  static const Color grey = Color(0xFF64748B);
  static const Color border = Color(0xFFE2E8F0);
  static const Color background = Color(0xFFF8FAFC);

  final List<CotisationDue> _cotisations = const [
    CotisationDue(
      id: '1',
      tontineName: 'Tontine Famille',
      amount: 50000,
      dueDate: '18 novembre 2026',
      isOverdue: true,
    ),
    CotisationDue(
      id: '2',
      tontineName: 'Tontine Amis',
      amount: 25000,
      dueDate: '23 novembre 2026',
      isOverdue: false,
    ),
    CotisationDue(
      id: '3',
      tontineName: 'Tontine Bureau',
      amount: 15000,
      dueDate: '28 novembre 2026',
      isOverdue: false,
    ),
  ];

  int get _totalAmount {
    return _cotisations.fold(0, (total, item) => total + item.amount);
  }

  String _formatAmount(int amount) {
    return '${amount.toString().replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+(?!\d))'), (match) => '${match[1]} ')} FCFA';
  }

  void _openPayment(BuildContext context, CotisationDue cotisation) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PaiementPage(
          tontineName: cotisation.tontineName,
          contributionAmount: cotisation.formattedAmount,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildIntro(),

                    const SizedBox(height: 20),
                    _buildSummary(),

                    const SizedBox(height: 26),
                    _buildSectionTitle(),
                    const SizedBox(height: 14),
                    _buildCotisationList(context),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --------------------------------------------------
  // HEADER
  // --------------------------------------------------

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 12),
      child: Row(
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
              child: const Icon(
                Icons.arrow_back_rounded,
                color: dark,
                size: 21,
              ),
            ),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Text(
              'Choisir une cotisation',
              style: TextStyle(
                color: dark,
                fontSize: 20,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // INTRODUCTION

  Widget _buildIntro() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quelle cotisation souhaitez-vous régler ?',
          style: TextStyle(
            color: dark,
            fontSize: 22,
            fontWeight: FontWeight.w800,
          ),
        ),

        SizedBox(height: 8),

        Text(
          'Sélectionnez une tontine pour continuer '
          'vers le paiement.',
          style: TextStyle(color: grey, fontSize: 17, height: 1.5),
        ),
      ],
    );
  }

  // RÉSUMÉ
  Widget _buildSummary() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: dark,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(
              Icons.account_balance_wallet_outlined,
              color: Color(0xFF4ADE80),
              size: 23,
            ),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Total des cotisations à régler',
                  style: TextStyle(color: Colors.white70, fontSize: 15),
                ),
                const SizedBox(height: 6),
                Text(
                  _formatAmount(_totalAmount),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '${_cotisations.length} cotisations',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle() {
    return Row(
      children: [
        const Expanded(
          child: Text(
            'Mes cotisations',
            style: TextStyle(
              color: dark,
              fontSize: 17,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        Text(
          '${_cotisations.length} disponibles',
          style: const TextStyle(
            color: grey,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  // LISTE DES COTISATIONS
  Widget _buildCotisationList(BuildContext context) {
    if (_cotisations.isEmpty) {
      return _buildEmptyState();
    }

    return Column(
      children: _cotisations.map((cotisation) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: _buildCotisationCard(context, cotisation),
        );
      }).toList(),
    );
  }

  Widget _buildCotisationCard(BuildContext context, CotisationDue cotisation) {
    final bool overdue = cotisation.isOverdue;

    final Color statusColor = overdue
        ? const Color(0xFFDC2626)
        : const Color(0xFFD97706);

    final Color statusBackground = overdue
        ? const Color(0xFFFEE2E2)
        : const Color(0xFFFEF3C7);

    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: border),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: const Color(0xFFDCFCE7),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: const Icon(
                  Icons.groups_rounded,
                  color: primary,
                  size: 22,
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      cotisation.tontineName,
                      style: const TextStyle(
                        color: dark,
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      overdue ? 'Échéance dépassée' : 'Prochaine échéance',
                      style: const TextStyle(
                        color: Colors.black54,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),

              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    cotisation.formattedAmount,
                    style: const TextStyle(
                      color: dark,
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: statusBackground,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      overdue ? 'En retard' : 'À payer',
                      style: TextStyle(
                        color: statusColor,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 15),

          Container(height: 1, color: border), //The Divider

          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.calendar_today_outlined, size: 14, color: grey),

              const SizedBox(width: 7),

              Expanded(
                child: Text(
                  cotisation.dueDate,
                  style: const TextStyle(color: grey, fontSize: 14),
                ),
              ),
              
              SizedBox(
                height: 36,
                child: ElevatedButton(
                  onPressed: () => _openPayment(context, cotisation),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primary,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    'Cotiser',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: border),
      ),
      child: const Column(
        children: [
          Icon(Icons.check_circle_outline_rounded, color: primary, size: 38),
          SizedBox(height: 12),
          Text(
            'Aucune cotisation en attente',
            style: TextStyle(
              color: dark,
              fontWeight: FontWeight.w700,
              fontSize: 14,
            ),
          ),
          SizedBox(height: 6),
          Text(
            'Toutes tes cotisations sont à jour.',
            textAlign: TextAlign.center,
            style: TextStyle(color: grey, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class CotisationDue {
  final String id;
  final String tontineName;
  final int amount;
  final String dueDate;
  final bool isOverdue;

  const CotisationDue({
    required this.id,
    required this.tontineName,
    required this.amount,
    required this.dueDate,
    required this.isOverdue,
  });

  String get formattedAmount {
    return '${amount.toString().replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+(?!\d))'), (match) => '${match[1]} ')} FCFA';
  }
}
