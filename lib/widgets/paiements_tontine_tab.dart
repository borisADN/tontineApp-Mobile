import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class PaiementsTontineTab extends StatefulWidget {
  const PaiementsTontineTab({
    super.key,
    required this.tontineName,
    this.contributionAmount = '50 000 FCFA',
  });

  final String tontineName;
  final String contributionAmount;

  @override
  State<PaiementsTontineTab> createState() => _PaiementsTontineTabState();
}

class _PaiementsTontineTabState extends State<PaiementsTontineTab> {
  String _selectedFilter = 'Tous';

  final List<_PaymentItem> _payments = [
    _PaymentItem(
      member: 'Mamadou',
      date: DateTime(2026, 11, 5),
      amount: '50 000 FCFA',
      status: _PaymentStatus.paid,
      method: 'TMoney',
      reference: 'PAY-001245',
    ),
    _PaymentItem(
      member: 'Fatou',
      date: DateTime(2026, 11, 6),
      amount: '50 000 FCFA',
      status: _PaymentStatus.paid,
      method: 'Flooz',
      reference: 'PAY-001246',
    ),
    _PaymentItem(
      member: 'Ibrahim',
      date: DateTime(2026, 11, 10),
      amount: '50 000 FCFA',
      status: _PaymentStatus.pending,
      method: 'En attente',
      reference: 'PAY-001247',
    ),
    _PaymentItem(
      member: 'Aïcha',
      date: DateTime(2026, 11, 1),
      amount: '50 000 FCFA',
      status: _PaymentStatus.late,
      method: 'Non renseigné',
      reference: '—',
    ),
  ];

  List<_PaymentItem> get _filteredPayments {
    switch (_selectedFilter) {
      case 'Payés':
        return _payments.where((p) => p.status == _PaymentStatus.paid).toList();
      case 'En attente':
        return _payments
            .where((p) => p.status == _PaymentStatus.pending)
            .toList();
      case 'En retard':
        return _payments.where((p) => p.status == _PaymentStatus.late).toList();
      default:
        return _payments;
    }
  }

  int get _paidCount =>
      _payments.where((p) => p.status == _PaymentStatus.paid).length;

  int get _pendingCount =>
      _payments.where((p) => p.status == _PaymentStatus.pending).length;

  int get _lateCount =>
      _payments.where((p) => p.status == _PaymentStatus.late).length;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSummary(),

          const SizedBox(height: 24),

          _buildSectionHeader(),

          const SizedBox(height: 14),

          _buildFilters(),

          const SizedBox(height: 16),
          if (_filteredPayments.isEmpty)
            _buildEmptyState()
          else
            ..._filteredPayments.map(_buildPaymentCard),
        ],
      ),
    );
  }

  Widget _buildSummary() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Résumé des cotisations',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Color(0xFF0F172A),
            ),
          ),

          const SizedBox(height: 16),

          Row(
            children: [
              Expanded(
                child: _summaryValue(
                  value: '$_paidCount',
                  label: 'Payés',
                  color: const Color(0xFF16A34A),
                  icon: Icons.check_circle_outline,
                ),
              ),

              Expanded(
                child: _summaryValue(
                  value: '$_pendingCount',
                  label: 'En attente',
                  color: const Color(0xFFF59E0B),
                  icon: Icons.access_time,
                ),
              ),

              Expanded(
                child: _summaryValue(
                  value: '$_lateCount',
                  label: 'En retard',
                  color: const Color(0xFFEF4444),
                  icon: Icons.error_outline,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Montant par cotisation',
                style: TextStyle(fontSize: 16, color: Color(0xFF64748B)),
              ),

              Text(
                widget.contributionAmount,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF0F172A),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _summaryValue({
    required String value,
    required String label,
    required Color color,
    required IconData icon,
  }) {
    return Column(
      children: [
        Icon(icon, color: color, size: 20),

        const SizedBox(height: 8),

        Text(
          value,
          style: TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),

        const SizedBox(height: 3),

        Text(
          label,
          style: const TextStyle(fontSize: 14, color: Color(0xFF64748B)),
        ),
      ],
    );
  }

  Widget _buildSectionHeader() {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Historique des paiements',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: Color(0xFF0F172A),
          ),
        ),
      ],
    );
  }

  Widget _buildFilters() {
    const filters = ['Tous', 'Payés', 'En attente', 'En retard'];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: filters.map((filter) {
          final selected = _selectedFilter == filter;

          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: InkWell(
              borderRadius: BorderRadius.circular(20),

              onTap: () {
                setState(() {
                  _selectedFilter = filter;
                });
              },

              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 9,
                ),

                decoration: BoxDecoration(
                  color: selected ? const Color(0xFF16A34A) : Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: selected
                        ? const Color(0xFF16A34A)
                        : const Color(0xFFE2E8F0),
                  ),
                ),
                child: Text(
                  filter,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: selected ? Colors.white : const Color(0xFF64748B),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildPaymentCard(_PaymentItem payment) {
    final color = _statusColor(payment.status);
    final label = _statusLabel(payment.status);

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 21,
                backgroundColor: const Color(0xFFF1F5F9),
                child: Text(
                  payment.member.isNotEmpty
                      ? payment.member[0].toUpperCase()
                      : '?',
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF334155),
                  ),
                ),
              ),
              const SizedBox(width: 11),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      payment.member,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      DateFormat('dd MMM yyyy', 'fr_FR').format(payment.date),
                      style: const TextStyle(
                        fontSize: 16,
                        color: Color(0xFF94A3B8),
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    payment.amount,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.10),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      label,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: color,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 13),
          const Divider(height: 1, color: Color(0xFFF1F5F9)),
          const SizedBox(height: 11),
          Row(
            children: [
              const Icon(
                Icons.account_balance_wallet_outlined,
                size: 14,
                color: Color(0xFF94A3B8),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  payment.method,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF64748B),
                  ),
                ),
              ),
              Text(
                payment.reference,
                style: const TextStyle(fontSize: 14, color: Color(0xFF94A3B8)),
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
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: const Column(
        children: [
          Icon(Icons.receipt_long_outlined, size: 32, color: Color(0xFF94A3B8)),
          SizedBox(height: 10),
          Text(
            'Aucun paiement trouvé',
            style: TextStyle(fontSize: 13, color: Color(0xFF64748B)),
          ),
        ],
      ),
    );
  }

  Color _statusColor(_PaymentStatus status) {
    switch (status) {
      case _PaymentStatus.paid:
        return const Color(0xFF16A34A);
      case _PaymentStatus.pending:
        return const Color(0xFFF59E0B);
      case _PaymentStatus.late:
        return const Color(0xFFEF4444);
    }
  }

  String _statusLabel(_PaymentStatus status) {
    switch (status) {
      case _PaymentStatus.paid:
        return 'Payé';
      case _PaymentStatus.pending:
        return 'En attente';
      case _PaymentStatus.late:
        return 'En retard';
    }
  }
}

enum _PaymentStatus { paid, pending, late }

class _PaymentItem {
  const _PaymentItem({
    required this.member,
    required this.date,
    required this.amount,
    required this.status,
    required this.method,
    required this.reference,
  });

  final String member;
  final DateTime date;
  final String amount;
  final _PaymentStatus status;
  final String method;
  final String reference;
}
