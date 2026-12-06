import 'package:flutter/material.dart';

class PaiementPage extends StatefulWidget {
  const PaiementPage({
    super.key,
    required this.tontineName,
    required this.contributionAmount,
  });

  final String tontineName;
  final String contributionAmount;

  @override
  State<PaiementPage> createState() => _PaiementPageState();
}

class _PaiementPageState extends State<PaiementPage> {
  static const Color primary = Color(0xFF16A34A);
  static const Color dark = Color(0xFF0F172A);
  static const Color grey = Color(0xFF475569);
  static const Color borderColor = Color(0xFFE2E8F0);

  String _selectedMethod = 'Orange Money';

  final List<_PaymentMethod> _methods = const [
    _PaymentMethod(
      name: 'Orange Money',
      phone: '07 XX XX 45 11',
      icon: Icons.account_balance_wallet_outlined,
      color: Color(0xFFFFEDD5),
      iconColor: Color(0xFFEA580C),
    ),
    _PaymentMethod(
      name: 'MTN Mobile Money',
      phone: '05 XX XX 88 12',
      icon: Icons.account_balance_wallet_outlined,
      color: Color(0xFFFEF9C3),
      iconColor: Color(0xFFCA8A04),
    ),
    _PaymentMethod(
      name: 'Wave',
      icon: Icons.wallet_outlined,
      color: Color(0xFFDBEAFE),
      iconColor: Color(0xFF2563EB),
    ),
    _PaymentMethod(
      name: 'Carte bancaire',
      icon: Icons.credit_card_outlined,
      color: Color(0xFFE2E8F0),
      iconColor: Color(0xFF475569),
    ),
  ];

  void _confirmPayment() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('La fonctionnalité de paiement sera bientôt disponible.'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: SafeArea(
        child: Column(
          children: [

            _buildHeader(),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    _buildAmountCard(),

                    const SizedBox(height: 24),

                    _buildPaymentMethods(),

                    const SizedBox(height: 20),
                    
                    _buildPaymentSummary(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomSection(),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      child: Row(
        children: [
          InkWell(
            onTap: () => Navigator.pop(context),
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: borderColor),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.arrow_back, size: 20, color: dark),
            ),
          ),
          
          const SizedBox(width: 12),

          const Text(
            'Cotiser',
            style: TextStyle(
              color: dark,
              fontSize: 24,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAmountCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: borderColor),
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D000000),
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            '${widget.tontineName} • Cotisation',
            textAlign: TextAlign.center,
            style: const TextStyle(color: grey, fontSize: 16),
          ),

          const SizedBox(height: 8),

          Text(
            widget.contributionAmount,
            style: const TextStyle(
              color: dark,
              fontSize: 32,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentMethods() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Mode de paiement',
          style: TextStyle(
            color: dark,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 12),
        ..._methods.map(_buildPaymentMethod),
      ],
    );
  }

  Widget _buildPaymentMethod(_PaymentMethod method) {
    final bool isSelected = _selectedMethod == method.name;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedMethod = method.name;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(
            color: isSelected ? primary : borderColor,
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: method.color,
                shape: BoxShape.circle,
              ),
              child: Icon(method.icon, color: method.iconColor, size: 21),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    method.name,
                    style: const TextStyle(
                      color: dark,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (method.phone != null) ...[
                    const SizedBox(height: 3),
                    Text(
                      method.phone!,
                      style: const TextStyle(color: grey, fontSize: 14),
                    ),
                  ],
                ],
              ),
            ),
            Icon(
              isSelected ? Icons.check_circle : Icons.radio_button_unchecked,
              color: isSelected ? primary : const Color(0xFF94A3B8),
              size: 21,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentSummary() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: borderColor),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          _summaryRow('Cotisation', widget.contributionAmount),
          const SizedBox(height: 12),
          _summaryRow(
            'Frais de transaction',
            'Gratuit (0 FCFA)',
            valueColor: primary,
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 14),
            child: Divider(color: borderColor, height: 1),
          ),
          _summaryRow(
            'Total à payer',
            widget.contributionAmount,
            isTotal: true,
            valueColor: primary,
          ),
        ],
      ),
    );
  }

  Widget _summaryRow(
    String label,
    String value, {
    bool isTotal = false,
    Color valueColor = dark,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            color: isTotal ? dark : grey,
            fontSize: isTotal ? 18 : 16,
            fontWeight: isTotal ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            color: valueColor,
            fontSize: isTotal ? 18 : 16,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  Widget _buildBottomSection() {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 12),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: borderColor)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.lock_outline, size: 15, color: grey),
                SizedBox(width: 8),
                Text(
                  'Transaction sécurisée et cryptée',
                  style: TextStyle(color: grey, fontSize: 14),
                ),
              ],
            ),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _confirmPayment,
                style: ElevatedButton.styleFrom(
                  backgroundColor: primary,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 17),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Text(
                  'Confirmer le paiement',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PaymentMethod {
  const _PaymentMethod({
    required this.name,
    required this.icon,
    required this.color,
    required this.iconColor,
    this.phone,
  });

  final String name;
  final String? phone;
  final IconData icon;
  final Color color;
  final Color iconColor;
}
