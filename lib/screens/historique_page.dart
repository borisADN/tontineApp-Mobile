// historique_page.dart
// Écran « Historique » : liste des opérations financières de l'utilisateur
// dans ses tontines (cotisations versées et tours reçus), mois par mois.


import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

enum HistoryType { contribution, turnReceived } 

enum HistoryStatus { success, pending, failed }

enum HistoryFilter { all, contributions, turns }

class HistoriquePage extends StatefulWidget {
  const HistoriquePage({super.key});

  @override
  State<HistoriquePage> createState() => _HistoriquePageState();
}

class _HistoriquePageState extends State<HistoriquePage> {
  static const Color primary = Color(0xFF16A34A);
  static const Color dark = Color(0xFF0F172A);
  static const Color grey = Color(0xFF475569);
  static const Color lightGrey = Color(0xFF94A3B8);
  static const Color background = Color(0xFFF8FAFC);
  static const Color borderColor = Color(0xFFE2E8F0);

  late DateTime _selectedMonth; 

  HistoryFilter _selectedFilter = HistoryFilter.all;

  late final List<HistoryTransaction> _transactions;

  @override
  void initState() {
    super.initState();

    final now = DateTime.now();
    
    _selectedMonth = DateTime(now.year, now.month); //Le mois sélectionné est initialisé au mois courant.

    // Données fictives en attendant la connexion au backend.
    _transactions = [
      HistoryTransaction(
        title: 'Tontine Famille',
        type: HistoryType.turnReceived,
        amount: 50000,
        date: now.subtract(const Duration(days: 2, hours: 3)),// 2 jours et 3 heures avant maintenant
        status: HistoryStatus.success,
        reference: 'TRX-2026-001',
      ),
      HistoryTransaction(
        title: 'Tontine Amis',
        type: HistoryType.contribution,
        amount: 25000,
        date: now.subtract(const Duration(days: 3, hours: 8)),// 3 jours et 8 heures avant maintenant
        status: HistoryStatus.success,
        reference: 'TRX-2026-002',
        paymentMethod: 'Orange Money',
      ),
      HistoryTransaction(
        title: 'Tontine Famille',
        type: HistoryType.contribution,
        amount: 50000,
        date: now.subtract(const Duration(days: 5, hours: 2)),// 5 jours et 2 heures avant maintenant
        status: HistoryStatus.success,
        reference: 'TRX-2026-003',
        paymentMethod: 'MTN Mobile Money',
      ),
      HistoryTransaction(
        title: 'Tontine Bureau',
        type: HistoryType.contribution,
        amount: 15000,
        date: now.subtract(const Duration(days: 7)),// 7 jours avant maintenant 
        status: HistoryStatus.pending,
        reference: 'TRX-2026-004',
        paymentMethod: 'Orange Money',
      ),
      HistoryTransaction(
        title: 'Tontine Bureau',
        type: HistoryType.turnReceived,
        amount: 150000,
        date: DateTime(now.year, now.month - 1, 12, 19, 2),// 12 du mois précédent à 19h02
        status: HistoryStatus.success,
        reference: 'TRX-2026-005',
      ),
    ];
  }

  String _formatAmount(int amount) {
    return '${NumberFormat('#,##0', 'fr_FR').format(amount).replaceAll(',', ' ')} FCFA';
  } // Formate un montant en entier en chaîne de caractères avec séparateur d'espaces et suffixe "FCFA".

  String _monthLabel(DateTime date) {
    const months = [
      'JANVIER',
      'FÉVRIER',
      'MARS',
      'AVRIL',
      'MAI',
      'JUIN',
      'JUILLET',
      'AOÛT',
      'SEPTEMBRE',
      'OCTOBRE',
      'NOVEMBRE',
      'DÉCEMBRE',
    ]; // Liste des noms de mois en français, en majuscules.

    return '${months[date.month - 1]} ${date.year}';
  }

  bool _isSameMonth(DateTime first, DateTime second) {
    return first.year == second.year && first.month == second.month;
  } // Vérifie si deux dates appartiennent au même mois et à la même année.

  List<HistoryTransaction> get _filteredTransactions { // Renvoie la liste des transactions filtrées par mois et par type.
    final transactions = _transactions.where((transaction) {
      final matchesMonth = _isSameMonth(transaction.date, _selectedMonth); // Vérifie si la transaction appartient au mois sélectionné.

      final matchesFilter = switch (_selectedFilter) {
        HistoryFilter.all => true,
        HistoryFilter.contributions =>
          transaction.type == HistoryType.contribution,
        HistoryFilter.turns => transaction.type == HistoryType.turnReceived,
      }; // Vérifie si la transaction correspond au filtre sélectionné.

      return matchesMonth && matchesFilter;
    }).toList();

    transactions.sort((a, b) => b.date.compareTo(a.date)); // Trie les transactions par date décroissante (de la plus récente à la plus ancienne).

    return transactions;
  }

  int get _totalContributed { //calcule la somme des cotisations réussies du mois sélectionné.
    return _transactions
        .where(
          (transaction) =>
              _isSameMonth(transaction.date, _selectedMonth) &&
              transaction.type == HistoryType.contribution &&
              transaction.status == HistoryStatus.success, // Filtre les transactions pour ne garder que celles du mois sélectionné, de type "contribution" et au statut "success".
        )
        .fold(0, (total, transaction) => total + transaction.amount); // Calcule le total des cotisations réussies pour le mois sélectionné.
  }
// _totalReceived juste en dessous fait exactement la même chose, avec HistoryType.turnReceived à la place de contribution
  int get _totalReceived {
    return _transactions
        .where(
          (transaction) =>
              _isSameMonth(transaction.date, _selectedMonth) &&
              transaction.type == HistoryType.turnReceived &&
              transaction.status == HistoryStatus.success, // Filtre les transactions pour ne garder que celles du mois sélectionné, de type "turnReceived" et au statut "success".
        )
        .fold(0, (total, transaction) => total + transaction.amount); // Calcule le total des tours reçus réussis pour le mois sélectionné.
  }

  Future<void> _selectMonth() async {
    final selectedDate = await showDatePicker(
      context: context,
      initialDate: _selectedMonth,
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
      helpText: 'Sélectionner un mois',
      cancelText: 'Annuler',
      confirmText: 'Choisir',
    );

    if (selectedDate != null) {
      setState(() {
        _selectedMonth = DateTime(selectedDate.year, selectedDate.month);
      });
    }
  } // Affiche un sélecteur de date pour choisir le mois et met à jour l'état avec le mois sélectionné.

  Map<DateTime, List<HistoryTransaction>> _groupByMonth( // Regroupe les transactions par mois.
    List<HistoryTransaction> transactions,
  ) {
    final grouped = <DateTime, List<HistoryTransaction>>{};

    for (final transaction in transactions) {
      final month = DateTime(transaction.date.year, transaction.date.month);

      grouped.putIfAbsent(month, () => []).add(transaction);
    }

    return grouped; // Renvoie une map où la clé est le mois (année et mois) et la valeur est la liste des transactions de ce mois.
  }

  @override
  Widget build(BuildContext context) {
    final transactions = _filteredTransactions;
    final groupedTransactions = _groupByMonth(transactions);

    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: Column(
          children: [

            _buildHeader(),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSummaryCard(),

                    _buildFilters(),

                    if (transactions.isEmpty)
                      _buildEmptyState()
                    else
                    // Ces trois lignes transforment la Map des transactions groupées par mois en une section de mois par groupe. Le ... insère toutes ces sections directement dans les children de la Column.
                    // Le contexte
                    // Juste avant, dans build :
                    //final groupedTransactions = _groupByMonth(transactions);
                    // Ici, groupedTransactions est une Map<DateTime, List<HistoryTransaction>>. Chaque entrée de cette map représente un mois et la liste des transactions de ce mois

/*
Ces trois lignes transforment la `Map` des transactions groupées par mois en **une section de mois par groupe**. Le `...` insère toutes ces sections directement dans les `children` de la `Column`.

## Le contexte

Juste avant, dans `build` :

```dart
final groupedTransactions = _groupByMonth(transactions);
```

`groupedTransactions` est une `Map<DateTime, List<HistoryTransaction>>` : chaque **clé** est un mois, chaque **valeur** est la liste des transactions de ce mois. Par exemple :

```dart
{
  DateTime(2026, 12): [transactionA, transactionB],
  DateTime(2026, 11): [transactionC],
}
```

## Décomposition

```dart
...groupedTransactions.entries.map(
  (entry) => _buildMonthSection(entry.key, entry.value),
),
```

**1. `.entries`** : on ne peut pas parcourir une `Map` directement avec `.map(...)` comme une liste. `.entries` la transforme en une suite de `MapEntry`, et chaque `MapEntry` contient :
- `entry.key` : le mois (`DateTime`) ;
- `entry.value` : la liste des transactions de ce mois.

**2. `.map((entry) => ...)`** : pour chaque entrée, on appelle `_buildMonthSection(mois, transactions)`, qui renvoie un `Widget` : le titre du mois (« DÉCEMBRE 2026 ») suivi de ses cartes de transactions. Le résultat est une suite de widgets (un `Iterable<Widget>`).

**3. `...` (opérateur *spread*)** : la `Column` attend une liste de widgets, pas une liste dans une liste. Le `...` « déballe » les widgets produits et les insère **un par un** dans `children`.

Sans le `...`, on obtiendrait :
```dart
children: [summary, filters, [section1, section2]]  // ❌ erreur de type
```
Avec le `...` :
```dart
children: [summary, filters, section1, section2]    // ✅
```

## Lien avec le `if / else` au-dessus

```dart
if (transactions.isEmpty)
  _buildEmptyState()
else
  ...groupedTransactions.entries.map(...),
```

C'est un *collection if* : s'il n'y a aucune transaction, on ajoute **un seul** widget (l'état vide). Sinon, on ajoute **toutes** les sections de mois grâce au spread.

## Remarque

Comme `_filteredTransactions` ne garde déjà que le mois sélectionné, la `Map` n'a en pratique **qu'une seule entrée**. Cette ligne produit donc une seule section aujourd'hui. Le code est simplement prêt pour le jour où tu afficheras plusieurs mois à la fois.
   */
                      ...groupedTransactions.entries.map(
                        (entry) => _buildMonthSection(entry.key, entry.value),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'Historique',
            style: TextStyle(
              color: dark,
              fontSize: 24,
              fontWeight: FontWeight.w700,
            ),
          ),

          InkWell(
            onTap: _selectMonth, // Appelle la fonction pour sélectionner un mois.
            borderRadius: BorderRadius.circular(14),
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: borderColor),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(
                Icons.calendar_month_outlined,
                color: dark,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryCard() {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: dark,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            child: _buildSummaryItem(
              label: 'Total cotisé',
              amount: _totalContributed,
              color: primary,
            ),
          ),
          Container(
            width: 1,
            height: 42,
            margin: const EdgeInsets.symmetric(horizontal: 16),
            color: Colors.white.withValues(alpha: 0.15),
          ),
          Expanded(
            child: _buildSummaryItem(
              label: 'Total reçu',
              amount: _totalReceived,
              color: const Color(0xFFEAB308),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryItem({
    required String label,
    required int amount,
    required Color color,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$label (${_selectedMonth.month == DateTime.now().month && _selectedMonth.year == DateTime.now().year ? 'Mois' : _monthLabel(_selectedMonth)})',
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.65),
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 5),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(
            _formatAmount(amount),
            style: TextStyle(
              color: color,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFilters() {

    //Chaque élément (valeur, texte) entre parenthèses est un record : un petit groupe de valeurs, sans avoir à créer de classe. Ici, chaque record a le type (HistoryFilter, String).
    final filters = [
      (HistoryFilter.all, 'Tout'),
      (HistoryFilter.contributions, 'Cotisations'),
      (HistoryFilter.turns, 'Tours'),
    ];

    //Un Record est un type de données qui regroupe plusieurs valeurs sous une seule entité. Il est similaire à une classe, mais plus léger et immuable. Dans ce cas, chaque record contient deux champs : le premier champ est de type HistoryFilter (l'énumération définie plus haut) et le second champ est une chaîne de caractères (String) représentant le texte à afficher pour ce filtre.

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 16),
      child: Row(
        children: filters.map((filter) {
          //$1, $2 : accéder aux champs du record. Ici, $1 est le HistoryFilter et $2 est le texte.
          final isSelected = _selectedFilter == filter.$1; // Vérifie si le filtre actuel est sélectionné.

          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: InkWell(
              onTap: () {
                setState(() {
                  _selectedFilter = filter.$1;
                });
              },
              borderRadius: BorderRadius.circular(100),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 9,
                ),
                decoration: BoxDecoration(
                  color: isSelected ? dark : Colors.white,
                  border: Border.all(color: isSelected ? dark : borderColor),
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Text(
                  filter.$2, //
                  style: TextStyle(
                    color: isSelected ? Colors.white : grey,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildMonthSection(
    DateTime month,
    List<HistoryTransaction> transactions,
  ) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 4, 24, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _monthLabel(month),
            style: const TextStyle(
              color: lightGrey,
              fontSize: 13,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          ...transactions.map(_buildTransactionCard),
        ],
      ),
    );
  }

  Widget _buildTransactionCard(HistoryTransaction transaction) {
    final isTurn = transaction.type == HistoryType.turnReceived;
    final isPending = transaction.status == HistoryStatus.pending;
    final isFailed = transaction.status == HistoryStatus.failed;

    final statusColor = isPending
        ? const Color(0xFFEAB308)
        : isFailed
        ? const Color(0xFFDC2626)
        : primary;

    final statusBackground = isPending
        ? const Color(0xFFFEF9C3)
        : isFailed
        ? const Color(0xFFFEE2E2)
        : const Color(0xFFDCFCE7);

    final statusLabel = isPending
        ? 'En attente'
        : isFailed
        ? 'Échoué'
        : 'Réussi';

    return InkWell(
      onTap: () => _showTransactionDetails(transaction),
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [

            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: isTurn ? const Color(0xFFDCFCE7) : background,
                shape: BoxShape.circle,
              ),
              child: Icon(
                isTurn ? Icons.south_west_rounded : Icons.north_east_rounded,
                color: isTurn ? primary : grey,
                size: 19,
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    transaction.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: dark,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  const SizedBox(height: 3),

                  Text(
                    '${isTurn ? 'Tour reçu' : 'Cotisation'} • ${DateFormat('HH:mm').format(transaction.date)}',
                    style: const TextStyle(color: lightGrey, fontSize: 14),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 8),

            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    '${isTurn ? '+' : '-'}${NumberFormat('#,##0', 'fr_FR').format(transaction.amount).replaceAll(',', ' ')}',
                    style: TextStyle(
                      color: isTurn ? primary : dark,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),

                const SizedBox(height: 4),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: statusBackground,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    statusLabel,
                    style: TextStyle(
                      color: statusColor,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(32, 48, 32, 48),
      child: Center(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: const BoxDecoration(
                color: Color(0xFFDCFCE7),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.receipt_long_outlined,
                color: primary,
                size: 30,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Aucune opération',
              style: TextStyle(
                color: dark,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Aucune transaction ne correspond à ce filtre pour ${_monthLabel(_selectedMonth)}.',
              textAlign: TextAlign.center,
              style: const TextStyle(color: grey, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }

  void _showTransactionDetails(HistoryTransaction transaction) {
    final isTurn = transaction.type == HistoryType.turnReceived;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: borderColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              const Text(
                'Détail de l’opération',
                style: TextStyle(
                  color: dark,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),

              const SizedBox(height: 20),

              Text(
                '${isTurn ? '+' : '-'}${_formatAmount(transaction.amount)}',
                style: TextStyle(
                  color: isTurn ? primary : dark,
                  fontSize: 25,
                  fontWeight: FontWeight.w800,
                ),
              ),

              const SizedBox(height: 20),

              _detailRow('Tontine', transaction.title),

              _detailRow('Type', isTurn ? 'Réception de tour' : 'Cotisation'),

              _detailRow(
                'Date',
                DateFormat('dd/MM/yyyy à HH:mm').format(transaction.date),
              ),
              _detailRow(
                'Statut',
                transaction.status == HistoryStatus.success
                    ? 'Réussi'
                    : transaction.status == HistoryStatus.pending
                    ? 'En attente'
                    : 'Échoué',
              ),
              if (transaction.paymentMethod != null)
                _detailRow('Mode de paiement', transaction.paymentMethod!),
              if (transaction.reference != null)
                _detailRow('Référence', transaction.reference!),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Fermer'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: grey, fontSize: 16)),
          const SizedBox(width: 16),
          
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(
                color: dark,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class HistoryTransaction {
  const HistoryTransaction({
    required this.title,
    required this.type,
    required this.amount,
    required this.date,
    required this.status,
    this.reference,
    this.paymentMethod,
  });

  final String title;
  final HistoryType type;
  final int amount;
  final DateTime date;
  final HistoryStatus status;
  final String? reference;
  final String? paymentMethod;
}