import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class StatistiquesPage extends StatefulWidget {
  const StatistiquesPage({super.key});

  @override
  State<StatistiquesPage> createState() => _StatistiquesPageState();
}

class _StatistiquesPageState extends State<StatistiquesPage> {
  static const Color primary = Color(0xFF16A34A);
  static const Color dark = Color(0xFF0F172A);
  static const Color grey = Color(0xFF94A3B8);
  static const Color border = Color(0xFFE2E8F0);
  static const Color background = Color(0xFFF8FAFC);

  String selectedPeriod = '6M';

  final List<String> periods = ['3M', '6M', '1A', 'Tout'];

  // Données fictives pour la démonstration.
  final Map<String, List<double>> chartData = {
    '3M': [0.65, 0.72, 0.80, 0.95, 1.10, 1.25],
    '6M': [0.30, 0.45, 0.55, 0.78, 0.98, 1.25],
    '1A': [0.10, 0.22, 0.40, 0.62, 0.90, 1.25],
    'Tout': [0.05, 0.18, 0.35, 0.60, 0.95, 1.25],
  };

  final Map<String, List<String>> chartLabels = {
    '3M': ['Août', 'Sept.', 'Oct.', 'Nov.', 'Déc.', 'Jan.'],
    '6M': ['Août', 'Sept.', 'Oct.', 'Nov.', 'Déc.', 'Jan.'],
    '1A': ['Fév.', 'Avr.', 'Juin', 'Août', 'Oct.', 'Jan.'],
    'Tout': ['Début', 'Étape 2', 'Étape 3', 'Étape 4', 'Étape 5', 'Aujourd.'],
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),

              const SizedBox(height: 12),

              _buildTotalSavingsCard(),

              const SizedBox(height: 24),

              _buildPeriodSelector(),

              const SizedBox(height: 12),

              _buildChartCard(),

              const SizedBox(height: 20),

              _buildMetrics(),

              const SizedBox(height: 16),

              _buildInsightCard(),
            ],
          ),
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
              'Statistiques',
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
        ],
      ),
    );
  }

  // Carte principale
  Widget _buildTotalSavingsCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: dark,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Épargne totale tontines',
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.65),
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 8),

            const FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                '1 250 000 FCFA',
                style: TextStyle(
                  color: primary,
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(height: 8),

            const Row(
              children: [
                Icon(Icons.trending_up, color: primary, size: 17),
                SizedBox(width: 5),
                Text(
                  '+15% ce mois-ci',
                  style: TextStyle(
                    color: primary,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Sélecteur de période
  Widget _buildPeriodSelector() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: periods.map((period) {
          final isSelected = selectedPeriod == period;

          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 3),
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    selectedPeriod = period;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 9),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? const Color(0xFFDCFCE7)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    period,
                    style: TextStyle(
                      color: isSelected ? primary : grey,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  // Carte du graphique
  Widget _buildChartCard() {
    final values = chartData[selectedPeriod]!;
    final labels = chartLabels[selectedPeriod]!;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(12, 16, 16, 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.only(left: 8, bottom: 16),
              child: Text(
                'Évolution de votre épargne',
                style: TextStyle(
                  color: dark,
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            SizedBox(
              height: 175,
              child: LineChart(
                _buildChartData(values, labels),
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
              ),
            ),
          ],
        ),
      ),
    );
  }

  LineChartData _buildChartData(List<double> values, List<String> labels) {
    return LineChartData(
      minX: 0,
      maxX: 5,
      minY: 0,
      maxY: 1.5,

      gridData: FlGridData(
        show: true,
        drawVerticalLine: false,
        horizontalInterval: 0.5,
        getDrawingHorizontalLine: (value) {
          return const FlLine(color: Color(0xFFE2E8F0), strokeWidth: 1);
        },
      ),

      borderData: FlBorderData(show: false),

      titlesData: FlTitlesData(
        topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        rightTitles: const AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        leftTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: 42,
            interval: 0.5,
            getTitlesWidget: (value, meta) {
              String label;

              if (value == 0) {
                label = '0';
              } else if (value == 0.5) {
                label = '500k';
              } else if (value == 1) {
                label = '1M';
              } else if (value == 1.5) {
                label = '1,5M';
              } else {
                label = '';
              }

              return SideTitleWidget(
                meta: meta,
                child: Text(
                  label,
                  style: const TextStyle(color: grey, fontSize: 12),
                ),
              );
            },
          ),
        ),
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: 28,
            interval: 1,
            getTitlesWidget: (value, meta) {
              final index = value.toInt();

              if (index < 0 || index >= labels.length) {
                return const SizedBox.shrink();
              }

              return SideTitleWidget(
                meta: meta,
                space: 8,
                child: Text(
                  labels[index],
                  style: const TextStyle(color: grey, fontSize: 12),
                ),
              );
            },
          ),
        ),
      ),

      lineTouchData: LineTouchData(
        handleBuiltInTouches: true,
        touchTooltipData: LineTouchTooltipData(
          getTooltipColor: (_) => dark,
          getTooltipItems: (spots) {
            return spots.map((spot) {
              return LineTooltipItem(
                '${spot.y.toStringAsFixed(2)} M FCFA',
                const TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              );
            }).toList();
          },
        ),
      ),

      lineBarsData: [
        LineChartBarData(
          spots: List.generate(
            values.length,
            (index) => FlSpot(index.toDouble(), values[index]),
          ),
          isCurved: true,
          curveSmoothness: 0.3,
          color: primary,
          barWidth: 3,
          isStrokeCapRound: true,
          dotData: const FlDotData(show: false),
          belowBarData: BarAreaData(
            show: true,
            color: primary.withValues(alpha: 0.08),
          ),
        ),
      ],
    );
  }

  // Indicateurs financiers
  Widget _buildMetrics() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _buildMetricCard(
                  icon: Icons.south_west_rounded,
                  iconColor: primary,
                  iconBackground: const Color(0x1A16A34A),
                  title: 'Cotisés',
                  value: '890 000 FCFA',
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildMetricCard(
                  icon: Icons.account_balance_wallet_outlined,
                  iconColor: const Color(0xFF2563EB),
                  iconBackground: const Color(0x1A2563EB),
                  title: 'Tours reçus',
                  value: '350 000 FCFA',
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          Row(
            children: [
              Expanded(
                child: _buildMetricCard(
                  icon: Icons.check_circle_outline,
                  iconColor: const Color(0xFFEAB308),
                  iconBackground: const Color(0x1AEAB308),
                  title: 'Complétées',
                  value: '2 Tontines',
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildMetricCard(
                  icon: Icons.verified_outlined,
                  iconColor: primary,
                  iconBackground: const Color(0x1A16A34A),
                  title: 'Fiabilité',
                  value: '98% Excellent',
                ),
              ),
            ],
          ),

        ],
      ),
    );
  }

  Widget _buildMetricCard({
    required IconData icon,
    required Color iconColor,
    required Color iconBackground,
    required String title,
    required String value,
  }) {
    return Container(
      constraints: const BoxConstraints(minHeight: 82),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: border),
      ),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: iconBackground,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: iconColor, size: 17),
          ),

          const SizedBox(width: 9),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(title, style: const TextStyle(color: grey, fontSize: 13)),
                const SizedBox(height: 3),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    value,
                    style: const TextStyle(
                      color: dark,
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Message de progression
  Widget _buildInsightCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: border),
        ),
        child: const Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 14,
              backgroundColor: Color(0xFFFEF9C3),
              child: Icon(
                Icons.lightbulb_outline,
                color: Color(0xFFCA8A04),
                size: 16,
              ),
            ),

            SizedBox(width: 10),
            
            Expanded(
              child: Text.rich(
                TextSpan(
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 14,
                    height: 1.5,
                  ),
                  children: [
                    TextSpan(text: 'Vous épargnez '),
                    TextSpan(
                      text: '15% de plus',
                      style: TextStyle(
                        color: primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    TextSpan(text: ' que le mois dernier. Continuez ainsi !'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
