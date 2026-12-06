import 'package:flutter/material.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:tontine_app/screens/create_tontine_page.dart';
import 'package:tontine_app/screens/detail_tontine_page.dart';

class TontinesPage extends StatefulWidget {
  final ValueChanged<TontineItem>? onTontineTap;
  final VoidCallback? onCreateTontine;

  const TontinesPage({super.key, this.onTontineTap, this.onCreateTontine});

  @override
  State<TontinesPage> createState() => _TontinesPageState();
}

class _TontinesPageState extends State<TontinesPage> {
  void _createTontine() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const CreateTontinePage()),
    );
  }

  void _goToDetailTontine(TontineItem tontine) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => DetailTontinePage(tontine: tontine)),
    );
  }

  static const Color primary = Color(0xFF16A34A);
  static const Color background = Color(0xFFF8FAFC);
  static const Color dark = Color(0xFF0F172A);
  static const Color grey = Color(0xFF475569);
  static const Color border = Color(0xFFE2E8F0);

  String selectedFilter = 'Toutes';

  final List<TontineItem> tontines = [
    TontineItem(
      name: 'Tontine Famille',
      contribution: '50 000 FCFA',
      frequency: 'mois',
      progress: 0.33,
      members: 8,
      totalMembers: 12,
      currentRound: 4,
      nextPayment: '1er Août',
      status: 'À jour',
      isPending: false,
      isActive: true,
      // Tontine Famille
      totalPot: '4 800 000 FCFA',
      userRole: 'Organisateur',
    ),
    TontineItem(
      name: 'Tontine Amis',
      contribution: '25 000 FCFA',
      frequency: 'semaine',
      progress: 0.16,
      members: 6,
      totalMembers: 6,
      currentRound: 2,
      nextPayment: 'Cotisation en attente',
      status: 'En attente',
      isPending: true,
      isActive: true,
      // Tontine Amis
      totalPot: '150 000 FCFA',
      userRole: 'Membre',
    ),
    TontineItem(
      name: 'Tontine Bureau',
      contribution: '15 000 FCFA',
      frequency: 'mois',
      progress: 0.70,
      members: 10,
      totalMembers: 10,
      currentRound: 7,
      nextPayment: 'À jour',
      status: 'À jour',
      isPending: false,
      isActive: true,
      // Tontine Bureau
      totalPot: '1 050 000 FCFA',
      userRole: 'Membre',
    ),
  ];

  List<TontineItem> get filteredTontines {
    switch (selectedFilter) {
      case 'Actives':
        return tontines.where((t) => t.isActive).toList();

      case 'Terminées':
        return tontines.where((t) => !t.isActive).toList();

      default:
        return tontines;
    }
  }

  int get activeCount => tontines.where((t) => t.isActive).length;

  @override
  Widget build(BuildContext context) {
    final displayedTontines = filteredTontines;

    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              _buildHeader(),

              _buildActiveCounter(),

              _buildFilters(),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    if (displayedTontines.isEmpty)
                      _buildEmptyState()
                    else
                      ...displayedTontines.map(
                        (tontine) => Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: _buildTontineCard(tontine),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // HEADER
  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'Mes tontines',
            style: TextStyle(
              color: dark,
              fontSize: 26,
              fontWeight: FontWeight.w700,
            ),
          ),

          Material(
            color: primary,
            borderRadius: BorderRadius.circular(14),
            child: InkWell(
              onTap: widget.onCreateTontine ?? _createTontine,
              borderRadius: BorderRadius.circular(14),
              child: const SizedBox(
                width: 44,
                height: 44,
                child: Icon(Icons.add_rounded, color: Colors.white, size: 26),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // COMPTEUR
  Widget _buildActiveCounter() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: const Color(0xFFDCFCE7),
          borderRadius: BorderRadius.circular(100),
        ),
        child: Text(
          '$activeCount tontines actives',
          style: const TextStyle(
            color: primary,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  // FILTRES
  Widget _buildFilters() {
    final filters = ['Toutes', 'Actives', 'Terminées'];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 16),
      child: Row(
        children: filters.map((filter) {
          final isSelected = selectedFilter == filter;

          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: GestureDetector(
              onTap: () {
                setState(() {
                  selectedFilter = filter;
                });
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: isSelected ? dark : Colors.white,
                  borderRadius: BorderRadius.circular(100),
                  border: Border.all(color: isSelected ? dark : border),
                ),
                child: Text(
                  filter,
                  style: TextStyle(
                    color: isSelected ? Colors.white : grey,
                    fontSize: 15,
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

  // CARTE D'UNE TONTINE
  Widget _buildTontineCard(TontineItem tontine) {
    final Color statusColor = tontine.isPending
        ? const Color(0xFFEAB308)
        : primary;

    final Color statusBackground = tontine.isPending
        ? const Color(0xFFFEF9C3)
        : const Color(0xFFDCFCE7);

    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () => _goToDetailTontine(tontine),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            border: Border.all(color: border),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: [
              // NOM ET PROGRESSION
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          tontine.name,
                          style: const TextStyle(
                            color: dark,
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),

                        const SizedBox(height: 4),

                        Text(
                          '${tontine.contribution} / ${tontine.frequency}',
                          style: const TextStyle(color: grey, fontSize: 14),
                        ),
                      ],
                    ),
                  ),

                  CircularPercentIndicator(
                    radius: 22,
                    lineWidth: 4,
                    percent: tontine.progress.clamp(0.0, 1.0).toDouble(),
                    animation: true,
                    animationDuration: 800,
                    circularStrokeCap: CircularStrokeCap.round,
                    backgroundColor: const Color(0xFFDCFCE7),
                    progressColor: primary,
                    center: Text(
                      '${(tontine.progress * 100).round()}%',
                      style: const TextStyle(
                        color: primary,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        fontFamily: 'Poppins',
                      ),
                    ),
                  ),
                ],
              ),

              const Padding(
                padding: EdgeInsets.symmetric(vertical: 16),
                child: Divider(height: 1, color: border),
              ),

              // MEMBRES ET TOUR ACTUEL
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  
                  _buildMembers(tontine),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const Text(
                        'TOUR ACTUEL',
                        style: TextStyle(
                          color: Color(0xFF94A3B8),
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${tontine.currentRound}/${tontine.totalMembers}',
                        style: const TextStyle(
                          color: dark,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // PROCHAIN PAIEMENT ET STATUT
              Row(
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        Icon(
                          tontine.isPending
                              ? Icons.schedule_rounded
                              : Icons.calendar_today_rounded,
                          size: 14,
                          color: tontine.isPending ? statusColor : grey,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            tontine.isPending
                                ? tontine.nextPayment
                                : 'Prochain paiement: ${tontine.nextPayment}',
                            style: TextStyle(
                              color: tontine.isPending ? statusColor : grey,
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 8),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: statusBackground,
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: Text(
                      tontine.status,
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
      ),
    );
  }

  // AVATARS DES MEMBRES
  Widget _buildMembers(TontineItem tontine) {
    const avatarColors = [
      Color(0xFFEF4444),
      Color(0xFF2563EB),
      Color(0xFFEAB308),
    ];

    return Row(
      children: [
        SizedBox(
          width: 82,
          height: 30,
          child: Stack(
            children: List.generate(3, (index) {
              return Positioned(
                left: index * 20,
                child: Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: avatarColors[index],
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 1.5),
                  ),
                  child: const Icon(
                    Icons.person,
                    size: 15,
                    color: Colors.white,
                  ),
                ),
              );
            }),
          ),
        ),

        Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
          decoration: BoxDecoration(
            color: const Color(0xFFE2E8F0),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            '${tontine.members}/${tontine.totalMembers}',
            style: const TextStyle(
              color: dark,
              fontSize: 10,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }

  // ÉTAT VIDE
  Widget _buildEmptyState() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 60),
      child: Center(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Color(0xFFDCFCE7),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.groups_rounded, size: 36, color: primary),
            ),
            const SizedBox(height: 16),
            const Text(
              'Aucune tontine trouvée',
              style: TextStyle(
                color: dark,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Les tontines correspondantes apparaîtront ici.',
              textAlign: TextAlign.center,
              style: TextStyle(color: grey, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}

// MODÈLE D'UNE TONTINE
class TontineItem {
  final String name;
  final String contribution;
  final String frequency;
  final double progress;
  final int members;
  final int totalMembers;
  final int currentRound;
  final String nextPayment;
  final String status;
  final bool isPending;
  final bool isActive;
  final String totalPot;
  final String userRole;

  const TontineItem({
    required this.name,
    required this.contribution,
    required this.frequency,
    required this.progress,
    required this.members,
    required this.totalMembers,
    required this.currentRound,
    required this.nextPayment,
    required this.status,
    required this.isPending,
    required this.isActive,
    this.totalPot = '',
    this.userRole = '',
  });
}
