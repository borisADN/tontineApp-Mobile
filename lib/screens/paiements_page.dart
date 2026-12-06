import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:tontine_app/screens/paiement_page.dart';

class PaiementsPage extends StatefulWidget {
  final ValueChanged<PaymentItem>? onPay;

  const PaiementsPage({super.key, this.onPay});

  @override
  State<PaiementsPage> createState() => _PaiementsPageState();
}

class _PaiementsPageState extends State<PaiementsPage> {
  static const Color primary = Color(0xFF16A34A);
  static const Color dark = Color(0xFF0F172A);
  static const Color grey = Color(0xFF64748B);
  static const Color border = Color(0xFFE2E8F0);
  static const Color background = Color(0xFFF8FAFC);

  PaymentFilter _selectedFilter = PaymentFilter.all;

  final NumberFormat _currencyFormat = NumberFormat('#,##0', 'fr_FR');

  final List<PaymentItem> _payments = const [
    // Prochains paiements
    PaymentItem(
      id: '1',
      tontineName: 'Tontine Amis',
      amount: 25000,
      date: 'Échéance : 23 novembre',
      type: PaymentType.contribution,
      status: PaymentStatus.pending,
      isUpcoming: true,
    ),
    PaymentItem(
      id: '2',
      tontineName: 'Tontine Famille',
      amount: 50000,
      date: 'Échéance : 18 novembre',
      type: PaymentType.contribution,
      status: PaymentStatus.overdue,
      isUpcoming: true,
    ),
    PaymentItem(
      id: '3',
      tontineName: 'Tontine Bureau',
      amount: 150000,
      date: 'Prévu : 28 novembre',
      type: PaymentType.turnReceived,
      status: PaymentStatus.toReceive,
      isUpcoming: true,
    ),

    // Opérations récentes
    PaymentItem(
      id: '4',
      tontineName: 'Tontine Famille',
      amount: 50000,
      date: '15 novembre 2026',
      type: PaymentType.contribution,
      status: PaymentStatus.paid,
      isUpcoming: false,
    ),
    PaymentItem(
      id: '5',
      tontineName: 'Tontine Amis',
      amount: 25000,
      date: '12 novembre 2026',
      type: PaymentType.contribution,
      status: PaymentStatus.paid,
      isUpcoming: false,
    ),
    PaymentItem(
      id: '6',
      tontineName: 'Tontine Bureau',
      amount: 150000,
      date: '08 novembre 2026',
      type: PaymentType.turnReceived,
      status: PaymentStatus.paid,
      isUpcoming: false,
    ),
  ];

  String _formatAmount(int amount) {
    return '${_currencyFormat.format(amount).replaceAll(',', ' ')} FCFA';
  }

  List<PaymentItem> get _filteredPayments {
    switch (_selectedFilter) {
      case PaymentFilter.all:
        return _payments;

      case PaymentFilter.toPay:
        return _payments.where((payment) {
          return payment.status == PaymentStatus.pending;
        }).toList();

      case PaymentFilter.paid:
        return _payments.where((payment) {
          return payment.status == PaymentStatus.paid;
        }).toList();

      case PaymentFilter.overdue:
        return _payments.where((payment) {
          return payment.status == PaymentStatus.overdue;
        }).toList();
    }
  }

  List<PaymentItem> get _upcomingPayments {
    return _filteredPayments.where((payment) => payment.isUpcoming).toList();
  }

  List<PaymentItem> get _recentPayments {
    return _filteredPayments.where((payment) => !payment.isUpcoming).toList();
  }

  int get _totalToPay {
    return _payments
        .where(
          (payment) =>
              payment.status == PaymentStatus.pending ||
              payment.status == PaymentStatus.overdue,
        )
        .fold(0, (total, payment) => total + payment.amount);
  }

  int get _totalPaid {
    return _payments
        .where(
          (payment) =>
              payment.status == PaymentStatus.paid &&
              payment.type == PaymentType.contribution,
        )
        .fold(0, (total, payment) => total + payment.amount);
  }

  int get _totalToReceive {
    return _payments
        .where((payment) => payment.status == PaymentStatus.toReceive)
        .fold(0, (total, payment) => total + payment.amount);
  }

  void _handlePayment(PaymentItem payment) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PaiementPage(
          tontineName: payment.tontineName,
          contributionAmount:
              '${NumberFormat('#,##0', 'fr_FR').format(payment.amount)} FCFA',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              _buildHeader(),

              const SizedBox(height: 24),

              _buildSummary(),

              const SizedBox(height: 28),

              _buildSectionHeader(
                'Prochains paiements',
                'Voir tout',
                onTap: () {
                  setState(() {
                    _selectedFilter = PaymentFilter.all;
                  });
                },
              ),
              const SizedBox(height: 14),

              _buildUpcomingPayments(),

              const SizedBox(height: 28),

              _buildRecentHeader(),

              const SizedBox(height: 14),
              _buildRecentPayments(),
            ],
          ),
        ),
      ),
    );
  }

  // HEADER

  Widget _buildHeader() {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Mes paiements',
                style: TextStyle(
                  color: dark,
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                ),
              ),

              const SizedBox(height: 5),

              Text(
                'Suivez vos cotisations et vos gains',
                style: TextStyle(color: grey, fontSize: 16),
              ),
            ],
          ),
        ),
        // Container(
        //   width: 44,
        //   height: 44,
        //   decoration: BoxDecoration(
        //     color: Colors.white,
        //     borderRadius: BorderRadius.circular(14),
        //     border: Border.all(color: border),
        //   ),
        //   child: const Icon(
        //     Icons.receipt_long_rounded,
        //     color: dark,
        //     size: 21,
        //   ),
        // ),
      ],
    );
  }

  // RÉSUMÉ FINANCIER

  Widget _buildSummary() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: dark,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Résumé de mes paiements',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: _buildSummaryItem(
                  label: 'À payer',
                  amount: _totalToPay,
                  icon: Icons.arrow_upward_rounded,
                  color: const Color(0xFFFBBF24),
                ),
              ),
              Container(
                width: 1,
                height: 52,
                color: Colors.white.withValues(alpha: 0.15),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: _buildSummaryItem(
                  label: 'Payé',
                  amount: _totalPaid,
                  icon: Icons.check_circle_outline_rounded,
                  color: const Color(0xFF4ADE80),
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          Container(height: 1, color: Colors.white.withValues(alpha: 0.12)),

          const SizedBox(height: 16),

          Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.savings_outlined,
                  color: Color(0xFF4ADE80),
                  size: 25,
                ),
              ),
              const SizedBox(width: 12),

              const Expanded(
                child: Text(
                  'À recevoir',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Text(
                _formatAmount(_totalToReceive),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryItem({
    required String label,
    required int amount,
    required IconData icon,
    required Color color,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: color, size: 16),
            const SizedBox(width: 6),
            Text(
              label,
              style: const TextStyle(color: Colors.white70, fontSize: 14),
            ),
          ],
        ),
        const SizedBox(height: 9),
        Text(
          _formatAmount(amount),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }

  // EN-TÊTES DE SECTIONS

  Widget _buildSectionHeader(
    String title,
    String action, {
    VoidCallback? onTap,
  }) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              color: dark,
              fontSize: 17,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        GestureDetector(
          onTap: onTap,
          child: Text(
            action,
            style: const TextStyle(
              color: primary,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }

  // PROCHAINS PAIEMENTS

  Widget _buildUpcomingPayments() {
    if (_upcomingPayments.isEmpty) {
      return _buildEmptyState(
        'Aucun paiement à afficher',
        'Tes prochaines échéances apparaîtront ici.',
      );
    }

    return Column(
      children: _upcomingPayments.map((payment) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: _buildPaymentCard(payment),
        );
      }).toList(),
    );
  }

  Widget _buildPaymentCard(PaymentItem payment) {
    final bool isContribution = payment.type == PaymentType.contribution;

    final bool isOverdue = payment.status == PaymentStatus.overdue;

    final bool isToReceive = payment.status == PaymentStatus.toReceive;

    final Color statusColor = isOverdue
        ? const Color(0xFFDC2626)
        : isToReceive
        ? const Color(0xFF2563EB)
        : const Color(0xFFD97706);

    final Color statusBackground = isOverdue
        ? const Color(0xFFFEE2E2)
        : isToReceive
        ? const Color(0xFFDBEAFE)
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
                width: 43,
                height: 43,
                decoration: BoxDecoration(
                  color: isToReceive
                      ? const Color(0xFFDBEAFE)
                      : const Color(0xFFDCFCE7),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Icon(
                  isToReceive
                      ? Icons.savings_rounded
                      : Icons.account_balance_wallet_outlined,
                  color: isToReceive ? const Color(0xFF2563EB) : primary,
                  size: 21,
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      payment.tontineName,
                      style: const TextStyle(
                        color: dark,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      isContribution ? 'Cotisation' : 'Tour à recevoir',
                      style: const TextStyle(color: grey, fontSize: 14),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    _formatAmount(payment.amount),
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
                      isOverdue
                          ? 'En retard'
                          : isToReceive
                          ? 'À recevoir'
                          : 'À payer',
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
          const SizedBox(height: 14),
          Container(height: 1, color: border),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.calendar_today_outlined, color: grey, size: 18),
              const SizedBox(width: 7),
              Expanded(
                child: Text(
                  payment.date,
                  style: const TextStyle(color: grey, fontSize: 14),
                ),
              ),
              if (isContribution)
                SizedBox(
                  height: 34,
                  child: ElevatedButton(
                    onPressed: () => _handlePayment(payment),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primary,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      'Cotiser',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  // OPÉRATIONS RÉCENTES

  Widget _buildRecentHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('Opérations récentes', ' '),
        const SizedBox(height: 15),
        _buildFilters(),
      ],
    );
  }

  Widget _buildFilters() {
    final filters = [ //Record the filters with their corresponding labels
      (PaymentFilter.all, 'Tout'),
      (PaymentFilter.toPay, 'À payer'),
      (PaymentFilter.paid, 'Payés'),
      (PaymentFilter.overdue, 'En retard'),
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: filters.map((filter) {
          final isSelected = _selectedFilter == filter.$1;

          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _selectedFilter = filter.$1;
                });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 9,
                ),
                decoration: BoxDecoration(
                  color: isSelected ? primary : Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: isSelected ? primary : border),
                ),
                child: Text(
                  filter.$2,
                  style: TextStyle(
                    color: isSelected ? Colors.white : grey,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildRecentPayments() {
    if (_recentPayments.isEmpty) {
      return _buildEmptyState(
        'Aucune opération trouvée',
        'Les opérations correspondant à ce filtre apparaîtront ici.',
      );
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: border),
      ),
      child: Column(
        children: _recentPayments.map((payment) {
          final isReceived = payment.type == PaymentType.turnReceived;

          return _buildRecentPaymentItem(
            payment,
            isReceived: isReceived,
            isLast: payment == _recentPayments.last,
          );
        }).toList(),
      ),
    );
  }

  Widget _buildRecentPaymentItem(
    PaymentItem payment, {
    required bool isReceived,
    required bool isLast,
  }) {
    final Color amountColor = isReceived ? primary : dark;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 15),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: isReceived
                      ? const Color(0xFFDCFCE7)
                      : const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  isReceived
                      ? Icons.south_west_rounded
                      : Icons.north_east_rounded,
                  color: isReceived ? primary : grey,
                  size: 19,
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      payment.tontineName,
                      style: const TextStyle(
                        color: dark,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      isReceived ? 'Tour reçu' : 'Cotisation',
                      style: const TextStyle(color: grey, fontSize: 16),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      payment.date,
                      style: const TextStyle(color: grey, fontSize: 14),
                    ),
                  ],
                ),
              ),

              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '${isReceived ? '+' : '-'}${_formatAmount(payment.amount)}',
                    style: TextStyle(
                      color: amountColor,
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: const [
                      Icon(Icons.check_circle, color: primary, size: 18),
                      SizedBox(width: 4),
                      Text(
                        'Réussi',
                        style: TextStyle(
                          color: primary,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
        if (!isLast) Container(height: 1, color: border),
      ],
    );
  }

  
  // ÉTAT VIDE

  Widget _buildEmptyState(String title, String subtitle) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: border),
      ),
      child: Column(
        children: [
          const Icon(Icons.receipt_long_outlined, color: grey, size: 32),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              color: dark,
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(color: grey, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

// MODÈLES

enum PaymentType { contribution, turnReceived }

enum PaymentStatus { pending, overdue, paid, toReceive }

enum PaymentFilter { all, toPay, paid, overdue }

class PaymentItem {
  final String id;
  final String tontineName;
  final int amount;
  final String date;
  final PaymentType type;
  final PaymentStatus status;
  final bool isUpcoming;

  const PaymentItem({
    required this.id,
    required this.tontineName,
    required this.amount,
    required this.date,
    required this.type,
    required this.status,
    required this.isUpcoming,
  });
}
