import 'package:flutter/material.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  static const Color _background = Color(0xFFF8FAFC);
  static const Color _dark = Color(0xFF0F172A);
  static const Color _grey = Color(0xFF94A3B8);
  static const Color _primary = Color(0xFF16A34A);

  late List<AppNotification> _notifications;

  @override
  void initState() {
    super.initState();
    _notifications = _getMockNotifications();
  }

  List<AppNotification> _getMockNotifications() {
    final now = DateTime.now();

    return [
      AppNotification(
        id: '1',
        title: 'Cotisation due',
        message: 'Tontine Amis — 25 000 FCFA — Avant dimanche',
        date: now.subtract(const Duration(minutes: 10)),
        type: AppNotificationType.contribution,
        showAction: true,
      ),
      AppNotification(
        id: '2',
        title: 'Tour disponible !',
        message: 'Tontine Bureau — 150 000 FCFA versés',
        date: now.subtract(const Duration(hours: 2)),
        type: AppNotificationType.turnReceived,
      ),
      AppNotification(
        id: '3',
        title: 'Nouveau membre',
        message: 'Aïssatou a rejoint Tontine Famille',
        date: now.subtract(const Duration(hours: 4)),
        type: AppNotificationType.newMember,
      ),
      AppNotification(
        id: '4',
        title: 'Rappel',
        message: 'Cotisation Tontine Famille dans 3 jours',
        date: now.subtract(const Duration(days: 1, hours: 8)),
        type: AppNotificationType.reminder,
        isRead: true,
      ),
      AppNotification(
        id: '5',
        title: 'Ibrahim en retard',
        message: 'Tontine Famille — Cotisation non reçue',
        date: now.subtract(const Duration(days: 1, hours: 14)),
        type: AppNotificationType.latePayment,
      ),
    ];
  }

  int get _unreadCount =>
      _notifications.where((notification) => !notification.isRead).length;

  void _markAllAsRead() {
    setState(() {
      _notifications = _notifications
          .map((notification) => notification.copyWith(isRead: true))
          .toList();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Toutes les notifications ont été marquées comme lues.'),
      ),
    );
  }

  void _markAsRead(AppNotification notification) {
    setState(() {
      _notifications = _notifications.map((item) {
        return item.id == notification.id ? item.copyWith(isRead: true) : item;
      }).toList();
    });
  }

  void _handleNotificationTap(AppNotification notification) {
    _markAsRead(notification);
  }

  @override
  Widget build(BuildContext context) {
    final today = <AppNotification>[];
    final yesterday = <AppNotification>[];
    final older = <AppNotification>[];

    final now = DateTime.now();

    // Ce code calcule combien de jours séparent aujourd'hui de la date de chaque notification.
    //Ce nombre sert ensuite à ranger la notification dans « Aujourd'hui », « Hier » ou « Plus ancien ».
    for (final notification in _notifications) {
      final difference = DateTime(now.year, now.month, now.day)
          .difference(
            DateTime(
              notification.date.year,
              notification.date.month,
              notification.date.day,
            ),
          )
          .inDays;

      if (difference == 0) {
        today.add(notification);
      } else if (difference == 1) {
        yesterday.add(notification);
      } else {
        older.add(notification);
      }
    }

    return Scaffold(
      backgroundColor: _background,
      appBar: AppBar(
        backgroundColor: _background,
        elevation: 0,
        scrolledUnderElevation: 0, // Permet de supprimer l'ombre lorsque l'utilisateur fait défiler la liste
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios_new, color: _dark, size: 20),
        ),
        title: const Text(
          'Notifications',
          style: TextStyle(
            color: _dark,
            fontSize: 26,
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          if (_unreadCount > 0)
            TextButton(
              onPressed: _markAllAsRead,
              child: const Text(
                'Tout marquer lu',
                style: TextStyle(
                  color: Color(0xFF2563EB),
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          const SizedBox(width: 12),
        ],
      ),
      body: _notifications.isEmpty
          ? _buildEmptyState()
          : ListView(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 32),
              children: [
                if (today.isNotEmpty)
                  _buildNotificationSection('AUJOURD\'HUI', today),
                if (yesterday.isNotEmpty) ...[
                  const SizedBox(height: 20),
                  _buildNotificationSection('HIER', yesterday),
                ],
                if (older.isNotEmpty) ...[
                  const SizedBox(height: 20),
                  _buildNotificationSection('PLUS ANCIENNES', older),
                ],
              ],
            ),
    );
  }

  Widget _buildNotificationSection(
    String title,
    List<AppNotification> notifications,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Text(
            title,
            style: const TextStyle(
              color: _dark,
              fontSize: 18,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.5,
            ),
          ),
        ),
        ...notifications.map(_buildNotificationCard),
      ],
    );
  }

  Widget _buildNotificationCard(AppNotification notification) {
    final style = _getNotificationStyle(notification.type);

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: notification.isRead
              ? const Color(0xFFF1F5F9)
              : const Color(0xFFE2E8F0),
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => _handleNotificationTap(notification),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: style.background,
                  shape: BoxShape.circle,
                ),
                child: Icon(style.icon, color: style.foreground, size: 19),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      notification.title,
                      style: const TextStyle(
                        color: _dark,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      notification.message,
                      style: const TextStyle(
                        color: Color(0xFF475569),
                        fontSize: 14,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      _formatDate(notification.date),
                      style: const TextStyle(color: _grey, fontSize: 14),
                    ),
                    if (notification.showAction) ...[
                      const SizedBox(height: 10),
                      SizedBox(
                        height: 34,
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _primary,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: const Text(
                            'Cotiser',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (!notification.isRead) ...[
                const SizedBox(width: 8),
                Container(
                  width: 8,
                  height: 8,
                  margin: const EdgeInsets.only(top: 5),
                  decoration: const BoxDecoration(
                    color: _primary,
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  //Cette fonction décide de quoi a l'air une notification selon son type : la couleur du fond, la couleur de l'icône et l'icône elle-même.
  //On lui donne un type de notification, elle renvoie ces trois informations d'un coup.

  ({Color background, Color foreground, IconData icon}) _getNotificationStyle(
    AppNotificationType type,
  ) {
    switch (type) {
      case AppNotificationType.contribution:
      case AppNotificationType.latePayment:
        return (
          background: const Color(0xFFFEF9C3),
          foreground: const Color(0xFFCA8A04),
          icon: Icons.account_balance_wallet_outlined,
        );

      case AppNotificationType.turnReceived:
        return (
          background: const Color(0xFFDCFCE7),
          foreground: _primary,
          icon: Icons.check_circle_outline,
        );

      case AppNotificationType.newMember:
        return (
          background: const Color(0xFFDBEAFE),
          foreground: const Color(0xFF2563EB),
          icon: Icons.person_add_alt_1_outlined,
        );

      case AppNotificationType.reminder:
        return (
          background: const Color(0xFFDBEAFE),
          foreground: const Color(0xFF2563EB),
          icon: Icons.notifications_active_outlined,
        );
    }
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();

    if (date.year == now.year &&
        date.month == now.month &&
        date.day == now.day) {
      if (now.difference(date).inMinutes < 60) {
        return 'Il y a ${now.difference(date).inMinutes} min';
      }

      return 'Il y a ${now.difference(date).inHours}h';
    }

    final yesterday = DateTime(
      now.year,
      now.month,
      now.day,
    ).subtract(const Duration(days: 1));

    if (date.year == yesterday.year &&
        date.month == yesterday.month &&
        date.day == yesterday.day) {
      return 'Hier, ${_twoDigits(date.hour)}:${_twoDigits(date.minute)}';
    }

    return '${_twoDigits(date.day)}/${_twoDigits(date.month)}/${date.year}';
  }

  String _twoDigits(int value) => value.toString().padLeft(2, '0');

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Color(0xFFDCFCE7),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.notifications_none,
                color: _primary,
                size: 36,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Aucune notification',
              style: TextStyle(
                color: _dark,
                fontSize: 17,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Tu retrouveras ici les actualités de tes tontines.',
              textAlign: TextAlign.center,
              style: TextStyle(color: _grey, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}

enum AppNotificationType {
  contribution,
  turnReceived,
  newMember,
  reminder,
  latePayment,
}

class AppNotification {
  const AppNotification({
    required this.id,
    required this.title,
    required this.message,
    required this.date,
    required this.type,
    this.isRead = false,
    this.showAction = false,
  });

  final String id;
  final String title;
  final String message;
  final DateTime date;
  final AppNotificationType type;
  final bool isRead;
  final bool showAction;

  AppNotification copyWith({bool? isRead}) {
    return AppNotification(
      id: id,
      title: title,
      message: message,
      date: date,
      type: type,
      isRead: isRead ?? this.isRead,
      showAction: showAction,
    );
  }
}
