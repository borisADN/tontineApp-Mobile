import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CalendarTontineTab extends StatefulWidget {
  const CalendarTontineTab({super.key, required this.tontineName});

  final String tontineName;

  @override
  State<CalendarTontineTab> createState() => _CalendarTontineTabState();
}

class _CalendarTontineTabState extends State<CalendarTontineTab> {
  DateTime _currentMonth = DateTime.now();
  DateTime _selectedDate = DateTime.now();

  // Données temporaires pour la maquette.
  // Elles seront remplacées par les vraies échéances de la tontine.
  late final List<_CalendarEvent> _events = [
    _CalendarEvent(
      date: DateTime(DateTime.now().year, DateTime.now().month, 1),
      title: 'Cotisation mensuelle',
      description: 'Versement de la cotisation',
      amount: '50 000 FCFA',
      type: _EventType.contribution,
    ),
    _CalendarEvent(
      date: DateTime(DateTime.now().year, DateTime.now().month, 15),
      title: 'Distribution',
      description: 'Versement au bénéficiaire du tour',
      amount: '600 000 FCFA',
      type: _EventType.distribution,
    ),
    _CalendarEvent(
      date: DateTime(DateTime.now().year, DateTime.now().month, 20),
      title: 'Réunion des membres',
      description: 'Réunion mensuelle de la tontine',
      amount: null,
      type: _EventType.meeting,
    ),
  ];

  final List<String> _weekDays = [
    'Lun',
    'Mar',
    'Mer',
    'Jeu',
    'Ven',
    'Sam',
    'Dim',
  ];

  List<_CalendarEvent> get _selectedEvents {
    return _events.where((event) {
      return event.date.year == _selectedDate.year &&
          event.date.month == _selectedDate.month &&
          event.date.day == _selectedDate.day;
    }).toList();
  }

  bool _hasEvent(DateTime date) {
    return _events.any((event) {
      return event.date.year == date.year &&
          event.date.month == date.month &&
          event.date.day == date.day;
    });
  }

  void _changeMonth(int offset) {
    setState(() {
      _currentMonth = DateTime(
        _currentMonth.year,
        _currentMonth.month + offset,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final firstDay = DateTime(_currentMonth.year, _currentMonth.month, 1);

    // Le calendrier commence le lundi.
    final startingWeekday = firstDay.weekday - 1;

    final daysInMonth = DateUtils.getDaysInMonth(
      _currentMonth.year,
      _currentMonth.month,
    );

    final totalCells = ((startingWeekday + daysInMonth + 6) ~/ 7) * 7;

    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildMonthHeader(),

          const SizedBox(height: 20),

          _buildCalendar(startingWeekday, daysInMonth, totalCells),

          const SizedBox(height: 24),

          _buildLegend(),

          const SizedBox(height: 28),
          
          _buildEventsSection(),
        ],
      ),
    );
  }

  Widget _buildMonthHeader() {
    final monthName = DateFormat('MMMM yyyy', 'fr_FR').format(_currentMonth);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: Row(
        children: [
          Expanded(
            child: Text(
              '${monthName[0].toUpperCase()}${monthName.substring(1)}',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Color(0xFF0F172A),
              ),
            ),
          ),

          _monthButton(icon: Icons.chevron_left, onTap: () => _changeMonth(-1)),

          const SizedBox(width: 8),

          _monthButton(icon: Icons.chevron_right, onTap: () => _changeMonth(1)),
        ],
      ),
    );
  }

  Widget _monthButton({required IconData icon, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFFE2E8F0)),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, size: 20, color: const Color(0xFF334155)),
      ),
    );
  }

  Widget _buildCalendar(int startingWeekday, int daysInMonth, int totalCells) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        children: [
          Row(
            children: _weekDays.map((day) {
              return Expanded(
                child: Center(
                  child: Text(
                    day,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF94A3B8),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),

          const SizedBox(height: 14),

          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: totalCells,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              mainAxisSpacing: 8,
              crossAxisSpacing: 4,
              childAspectRatio: 0.82,
            ),
            itemBuilder: (context, index) {
              final dayNumber = index - startingWeekday + 1;

              if (dayNumber < 1 || dayNumber > daysInMonth) {
                return const SizedBox.shrink();
              }

              final date = DateTime(
                _currentMonth.year,
                _currentMonth.month,
                dayNumber,
              );

              final isSelected = DateUtils.isSameDay(date, _selectedDate);

              final isToday = DateUtils.isSameDay(date, DateTime.now());

              final hasEvent = _hasEvent(date);

              return InkWell(
                onTap: () {
                  setState(() {
                    _selectedDate = date;
                  });
                },
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  decoration: BoxDecoration(
                    color: isSelected
                        ? const Color(0xFF16A34A)
                        : isToday
                        ? const Color(0xFFDCFCE7)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '$dayNumber',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: isSelected || isToday
                              ? FontWeight.w700
                              : FontWeight.w500,
                          color: isSelected
                              ? Colors.white
                              : const Color(0xFF334155),
                        ),
                      ),
                      const SizedBox(height: 5),

                      Container(
                        width: 5,
                        height: 5,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: hasEvent
                              ? isSelected
                                    ? Colors.white
                                    : const Color(0xFF16A34A)
                              : Colors.transparent,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildLegend() {
    return Wrap(
      spacing: 18,
      runSpacing: 10,
      children: const [
        _LegendItem(color: Color(0xFF16A34A), label: 'Cotisation'),
        _LegendItem(color: Color(0xFF3B82F6), label: 'Distribution'),
        _LegendItem(color: Color(0xFFF59E0B), label: 'Réunion'),
      ],
    );
  }

  Widget _buildEventsSection() {
    final dateLabel = DateFormat('EEEE d MMMM', 'fr_FR').format(_selectedDate);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${dateLabel[0].toUpperCase()}${dateLabel.substring(1)}',
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: Color(0xFF0F172A),
          ),
        ),
        const SizedBox(height: 14),
        if (_selectedEvents.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: const Column(
              children: [
                Icon(
                  Icons.event_available_outlined,
                  size: 30,
                  color: Color(0xFF94A3B8),
                ),
                SizedBox(height: 8),
                Text(
                  'Aucun événement prévu',
                  style: TextStyle(color: Color(0xFF64748B), fontSize: 13),
                ),
              ],
            ),
          )
        else
          ..._selectedEvents.map(_buildEventCard),
      ],
    );
  }

  Widget _buildEventCard(_CalendarEvent event) {
    final color = _eventColor(event.type);
    final icon = _eventIcon(event.type);

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 21),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  event.title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF0F172A),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  event.description,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF64748B),
                  ),
                ),
              ],
            ),
          ),
          if (event.amount != null)
            Text(
              event.amount!,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
        ],
      ),
    );
  }

  Color _eventColor(_EventType type) {
    switch (type) {
      case _EventType.contribution:
        return const Color(0xFF16A34A);
      case _EventType.distribution:
        return const Color(0xFF3B82F6);
      case _EventType.meeting:
        return const Color(0xFFF59E0B);
    }
  }

  IconData _eventIcon(_EventType type) {
    switch (type) {
      case _EventType.contribution:
        return Icons.account_balance_wallet_outlined;
      case _EventType.distribution:
        return Icons.payments_outlined;
      case _EventType.meeting:
        return Icons.groups_outlined;
    }
  }
}

enum _EventType { contribution, distribution, meeting }

class _CalendarEvent {
  const _CalendarEvent({
    required this.date,
    required this.title,
    required this.description,
    required this.type,
    this.amount,
  });

  final DateTime date;
  final String title;
  final String description;
  final String? amount;
  final _EventType type;
}

class _LegendItem extends StatelessWidget {
  const _LegendItem({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(fontSize: 11, color: Color(0xFF64748B)),
        ),
      ],
    );
  }
}
