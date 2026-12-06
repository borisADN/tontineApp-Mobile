import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

class CreateTontinePage extends StatefulWidget {
  const CreateTontinePage({super.key});

  @override
  State<CreateTontinePage> createState() => _CreateTontinePageState();
}

class _CreateTontinePageState extends State<CreateTontinePage> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _amountController = TextEditingController(text: '50000');

  int _memberCount = 10;
  String _frequency = 'Mensuelle';
  String _allocationMethod = 'Aléatoire';
  DateTime _startDate = DateTime.now();

  final List<int> _suggestedAmounts = [10000, 25000, 50000, 100000];

  final NumberFormat _numberFormat = NumberFormat('#,##0', 'fr_FR');

  @override
  void dispose() {
    _nameController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  int get _contributionAmount {
    return int.tryParse(_amountController.text.replaceAll(RegExp(r'\D'), '')) ??
        0;
  }

  Future<void> _selectStartDate() async {
    final selectedDate = await showDatePicker(
      context: context,
      initialDate: _startDate.isBefore(DateTime.now())
          ? DateTime.now()
          : _startDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365 * 5)),
      locale: const Locale('fr', 'FR'),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF16A34A),
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: Color(0xFF0F172A),
            ),
          ),
          child: child!,
        );
      },
    );

    if (selectedDate != null) {
      setState(() {
        _startDate = selectedDate;
      });
    }
  }

  void _selectAmount(int amount) {
    setState(() {
      _amountController.text = amount.toString();
    });
  }

  void _submitForm() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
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
              child: Form(
                key: _formKey,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(24, 12, 24, 28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildNameField(),

                      const SizedBox(height: 20),

                      _buildMemberSelector(),

                      const SizedBox(height: 20),

                      _buildContributionField(),

                      const SizedBox(height: 20),

                      _buildFrequencyAndDate(),

                      const SizedBox(height: 24),

                      _buildAllocationSelector(),
                    ],
                  ),
                ),
              ),
            ),
            _buildBottomActions(),
          ],
        ),
      ),
    );
  }

  // HEADER

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 14, 24, 14),
      child: Row(
        children: [
          InkWell(
            onTap: () => Navigator.pop(context),
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding: const EdgeInsets.all(9),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: const Icon(
                Icons.arrow_back,
                size: 19,
                color: Color(0xFF0F172A),
              ),
            ),
          ),

          const SizedBox(width: 12),

          const Text(
            'Nouvelle tontine',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: Color(0xFF0F172A),
            ),
          ),
        ],
      ),
    );
  }

  // NOM DE LA TONTINE

  Widget _buildNameField() {
    return _buildFieldSection(
      label: 'Nom de la tontine',
      child: TextFormField(
        controller: _nameController,
        textCapitalization: TextCapitalization.words,
        decoration: _inputDecoration(hint: 'Ex : Tontine Famille'),
        validator: (value) {
          if (value == null || value.trim().isEmpty) {
            return 'Veuillez saisir le nom de la tontine';
          }
          if (value.trim().length < 3) {
            return 'Le nom doit contenir au moins 3 caractères';
          }
          return null;
        },
      ),
    );
  }

  // NOMBRE DE MEMBRES

  Widget _buildMemberSelector() {
    return _buildFieldSection(
      label: 'Nombre de membres',
      child: Container(
        height: 52,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: _fieldDecoration(),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Participants',
              style: TextStyle(fontSize: 16, color: Color(0xFF64748B)),
            ),

            Row(
              children: [
                _counterButton(
                  icon: Icons.remove,
                  enabled: _memberCount > 2,
                  onTap: () {
                    if (_memberCount > 2) {
                      setState(() => _memberCount--);
                    }
                  },
                ),

                SizedBox(
                  width: 42,
                  child: Center(
                    child: Text(
                      '$_memberCount',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                  ),
                ),

                _counterButton(
                  icon: Icons.add,
                  enabled: _memberCount < 50,
                  onTap: () {
                    if (_memberCount < 50) {
                      setState(() => _memberCount++);
                    }
                  },
                  active: true,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _counterButton({
    required IconData icon,
    required VoidCallback onTap,
    required bool enabled,
    bool active = false,
  }) {
    return InkWell(
      onTap: enabled ? onTap : null,
      borderRadius: BorderRadius.circular(7),
      child: Container(
        width: 30,
        height: 30,
        decoration: BoxDecoration(
          color: active ? const Color(0xFFDCFCE7) : const Color(0xFFE2E8F0),
          borderRadius: BorderRadius.circular(7),
        ),
        child: Icon(
          icon,
          size: 16,
          color: enabled ? const Color(0xFF16A34A) : const Color(0xFF94A3B8),
        ),
      ),
    );
  }

  // MONTANT DE COTISATION

  Widget _buildContributionField() {
    return _buildFieldSection(
      label: 'Montant de cotisation (FCFA)',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextFormField(
            controller: _amountController,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: _inputDecoration(
              hint: 'Ex : 50 000',
              suffix: const Padding(
                padding: EdgeInsets.only(right: 4),
                child: Text(
                  'FCFA',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF64748B),
                  ),
                ),
              ),
            ),
            onChanged: (_) => setState(() {}),
            validator: (value) {
              final amount = int.tryParse(value ?? '') ?? 0;

              if (amount <= 0) {
                return 'Veuillez saisir un montant valide';
              }

              return null;
            },
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _suggestedAmounts.map((amount) {
              final selected = _contributionAmount == amount;

              return InkWell(
                onTap: () => _selectAmount(amount),
                borderRadius: BorderRadius.circular(30),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 13,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: selected ? const Color(0xFFDCFCE7) : Colors.white,
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(
                      color: selected
                          ? const Color(0xFF16A34A)
                          : const Color(0xFFE2E8F0),
                    ),
                  ),
                  child: Text(
                    _numberFormat.format(amount),
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: selected
                          ? const Color(0xFF16A34A)
                          : const Color(0xFF475569),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  // FRÉQUENCE ET DATE

  Widget _buildFrequencyAndDate() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: _buildFieldSection(
            label: 'Fréquence',
            child: CustomDropdown<String>(
              items: const ['Journalière', 'Hebdomadaire', 'Mensuelle'],
              initialItem: _frequency,
              excludeSelected: true,
              closedHeaderPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 15,
              ),
              expandedHeaderPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 15,
              ),
              decoration: CustomDropdownDecoration(
                closedFillColor: Colors.white,
                expandedFillColor: Colors.white,
                closedBorder: Border.all(color: const Color(0xFFE2E8F0)),
                closedBorderRadius: BorderRadius.circular(14),
                expandedBorder: Border.all(
                  color: const Color(0xFF16A34A),
                  width: 1.3,
                ),
                expandedBorderRadius: BorderRadius.circular(14),
                closedSuffixIcon: const Icon(
                  Icons.keyboard_arrow_down,
                  color: Color(0xFF64748B),
                ),
                expandedSuffixIcon: const Icon(
                  Icons.keyboard_arrow_up,
                  color: Color(0xFF16A34A),
                ),
                headerStyle: const TextStyle(
                  fontSize: 18,
                  color: Color(0xFF0F172A),
                ),
                listItemStyle: const TextStyle(
                  fontSize: 18,
                  color: Color(0xFF334155),
                ),
                listItemDecoration: const ListItemDecoration(
                  selectedColor: Color(0xFFDCFCE7),
                  highlightColor: Color(0xFFF0FDF4),
                ),
              ),
              onChanged: (value) {
                if (value != null) {
                  setState(() => _frequency = value);
                }
              },
            ),
          ),
        ),

        const SizedBox(width: 12),

        Expanded(
          child: _buildFieldSection(
            label: 'Date de début',
            child: InkWell(
              onTap: _selectStartDate,
              borderRadius: BorderRadius.circular(14),
              child: Container(
                height: 59,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                decoration: _fieldDecoration(),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        DateFormat('dd/MM/yyyy').format(_startDate),
                        style: const TextStyle(
                          fontSize: 18,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                    ),
                    const Icon(
                      Icons.calendar_month_outlined,
                      size: 25,
                      color: Color(0xFF64748B),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ATTRIBUTION DES TOURS

  Widget _buildAllocationSelector() {
    return _buildFieldSection(
      label: 'Attribution des tours',
      child: Column(
        children: [
          _allocationOption(
            title: 'Aléatoire',
            description: 'Tirage au sort par l’app',
            value: 'Aléatoire',
          ),
          const SizedBox(height: 8),
          _allocationOption(
            title: 'Par inscription',
            description: 'Ordre d’arrivée',
            value: 'Par inscription',
          ),
        ],
      ),
    );
  }

  Widget _allocationOption({
    required String title,
    required String description,
    required String value,
  }) {
    final selected = _allocationMethod == value;

    return InkWell(
      onTap: () {
        setState(() => _allocationMethod = value);
      },
      borderRadius: BorderRadius.circular(14),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFDCFCE7) : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected ? const Color(0xFF16A34A) : const Color(0xFFE2E8F0),
          ),
        ),
        child: Row(
          children: [
            Icon(
              selected ? Icons.radio_button_checked : Icons.radio_button_off,
              color: selected
                  ? const Color(0xFF16A34A)
                  : const Color(0xFF94A3B8),
              size: 22,
            ),
            const SizedBox(width: 10),

            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF0F172A),
                ),
              ),
            ),

            Text(
              description,
              style: const TextStyle(fontSize: 18, color: Color(0xFF475569)),
            ),
          ],
        ),
      ),
    );
  }

  // ACTIONS EN BAS DE PAGE

  Widget _buildBottomActions() {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 12),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFE2E8F0))),
      ),
      child: Column(
        children: [
          SizedBox(
            width: double.infinity,
            height: 54,
            child: ElevatedButton(
              onPressed: _submitForm,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF16A34A),
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: const Text(
                'Créer et inviter les membres',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
            ),
          ),

          const SizedBox(height: 10),
          
          SizedBox(
            width: double.infinity,
            height: 48,
            child: OutlinedButton(
              onPressed: () {
                // Handle WhatsApp invitation
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF16A34A),
                side: const BorderSide(color: Color(0xFF16A34A), width: 1.5),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: const Text(
                'Inviter via WhatsApp',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // HELPERS UI

  Widget _buildFieldSection({required String label, required Widget child}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Color(0xFF0F172A),
          ),
        ),
        const SizedBox(height: 8),
        child,
      ],
    );
  }

  InputDecoration _inputDecoration({String? hint, Widget? suffix}) {
    return InputDecoration(
      hintText: hint,
      suffixIcon: suffix == null
          ? null
          : Padding(padding: const EdgeInsets.all(14), child: suffix),
      hintStyle: const TextStyle(fontSize: 18, color: Color(0xFF94A3B8)),
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFF16A34A), width: 1.3),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFFEF4444)),
      ),
    );
  }

  BoxDecoration _fieldDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      border: Border.all(color: const Color(0xFFE2E8F0)),
    );
  }
}
