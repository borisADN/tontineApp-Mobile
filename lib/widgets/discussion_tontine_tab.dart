import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DiscussionTontineTab extends StatefulWidget {
  const DiscussionTontineTab({super.key, required this.tontineName});

  final String tontineName;

  @override
  State<DiscussionTontineTab> createState() => _DiscussionTontineTabState();
}

class _DiscussionTontineTabState extends State<DiscussionTontineTab> {
  final TextEditingController _messageController = TextEditingController();

  final ScrollController _scrollController = ScrollController();

  final List<_ChatMessage> _messages = [
    _ChatMessage(
      sender: 'Mamadou',
      message: 'Bonjour tout le monde ! 👋',
      time: DateTime.now().subtract(const Duration(hours: 3)),
      isMe: false,
    ),
    _ChatMessage(
      sender: 'Fatou',
      message: 'Bonjour Mamadou, comment allez-vous ?',
      time: DateTime.now().subtract(const Duration(hours: 2, minutes: 55)),
      isMe: false,
    ),
    _ChatMessage(
      sender: 'Vous',
      message: 'Nous allons bien, merci !',
      time: DateTime.now().subtract(const Duration(hours: 2, minutes: 45)),
      isMe: true,
    ),
    _ChatMessage(
      sender: 'Mamadou',
      message: 'Petit rappel : la prochaine cotisation est prévue pour le 15 novembre.',
      time: DateTime.now().subtract(const Duration(minutes: 40)),
      isMe: false,
    ),
    _ChatMessage(
      sender: 'Fatou',
      message: 'Merci pour le rappel.',
      time: DateTime.now().subtract(const Duration(minutes: 30)),
      isMe: false,
    ),
  ];

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    final message = _messageController.text.trim();

    if (message.isEmpty) return;

    setState(() {
      _messages.add(
        _ChatMessage(
          sender: 'Vous',
          message: message,
          time: DateTime.now(),
          isMe: true,
        ),
      );
    });

    _messageController.clear();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),

            child: _buildDiscussionHeader(),
          ),

          const SizedBox(height: 10),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: _buildAnnouncement(),

          ),

          const SizedBox(height: 8),

          // Liste des messages flexible
          Expanded(child: _buildMessages()),

          // Champ de saisie toujours visible au-dessus du clavier
          _buildMessageInput(),
        ],
      ),
    );
  }

  Widget _buildDiscussionHeader() {
    return Row(
      children: [
        const Icon(Icons.people_outline, color: Color(0xFF16A34A), size: 20),

        const SizedBox(width: 8),
        Expanded(
          child: Text(
            'Discussion de ${widget.tontineName}',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Color(0xFF0F172A),
            ),
          ),
        ),

        Text(
          '${_messages.map((m) => m.sender).toSet().length} participants',
          style: const TextStyle(fontSize: 13, color: Color(0xFF64748B)),
        ),

      ],
    );
  }

  Widget _buildAnnouncement() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFBEB),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFFDE68A)),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.campaign_outlined, color: Color(0xFFD97706), size: 25),

          SizedBox(width: 9),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Annonce importante',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF92400E),
                  ),
                ),

                SizedBox(height: 4),

                Text(
                  'La prochaine cotisation est prévue pour le 15 novembre.',
                  style: TextStyle(
                    fontSize: 13,
                    color: Color(0xFF92400E),
                    height: 1.4,
                  ),
                ),

              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessages() {
    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: _messages.length,
      itemBuilder: (context, index) {
        final message = _messages[index];

        return _buildMessageBubble(message);
      },
    );
  }

  Widget _buildMessageBubble(_ChatMessage message) {
    final isMe = message.isMe;

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        mainAxisAlignment: isMe
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!isMe) ...[// La syntaxe ...[] est utilisée pour décomposer une liste en éléments individuels dans Flutter. Cela permet d'ajouter plusieurs widgets à une liste de manière conditionnelle. Dans ce cas, si le message n'est pas envoyé par l'utilisateur actuel (isMe est false), les widgets à l'intérieur de la liste sont ajoutés à la ligne.

            CircleAvatar(
              radius: 16,
              backgroundColor: const Color(0xFFDCFCE7),
              child: Text(
                message.sender[0].toUpperCase(),
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF15803D),
                ),
              ),
            ),
            const SizedBox(width: 7),
          ],
          Flexible(
            child: Column(
              crossAxisAlignment: isMe
                  ? CrossAxisAlignment.end
                  : CrossAxisAlignment.start,
              children: [
                if (!isMe)
                  Padding(
                    padding: const EdgeInsets.only(left: 4, bottom: 4),
                    child: Text(
                      message.sender,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF64748B),
                      ),
                    ),
                  ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 13,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: isMe ? const Color(0xFF16A34A) : Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: const Radius.circular(15),
                      topRight: const Radius.circular(15),
                      bottomLeft: Radius.circular(isMe ? 15 : 4),
                      bottomRight: Radius.circular(isMe ? 4 : 15),
                    ),
                    border: isMe
                        ? null
                        : Border.all(color: const Color(0xFFE2E8F0)),
                  ),
                  child: Text(
                    message.message,
                    style: TextStyle(
                      fontSize: 16,
                      height: 1.4,
                      color: isMe ? Colors.white : const Color(0xFF334155),
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  DateFormat('HH:mm').format(message.time),
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF94A3B8),
                  ),
                ),
              ],
            ),
          ),
          if (isMe) const SizedBox(width: 7),
        ],
      ),
    );
  }

  Widget _buildMessageInput() {
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Color(0xFFE2E8F0))),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: TextField(
                controller: _messageController,
                minLines: 1,
                maxLines: 4,
                keyboardType: TextInputType.multiline,
                textInputAction: TextInputAction.newline,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(
                  hintText: 'Écrire un message...',
                  hintStyle: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF94A3B8),
                  ),
                  filled: true,
                  fillColor: const Color(0xFFF8FAFC),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 12,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),

            const SizedBox(width: 9),

            InkWell(
              onTap: _sendMessage,
              borderRadius: BorderRadius.circular(30),
              child: Container(
                width: 44,
                height: 44,
                decoration: const BoxDecoration(
                  color: Color(0xFF16A34A),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.send_rounded,
                  color: Colors.white,
                  size: 19,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ChatMessage {
  const _ChatMessage({
    required this.sender,
    required this.message,
    required this.time,
    required this.isMe,
  });

  final String sender;
  final String message;
  final DateTime time;
  final bool isMe;
}
