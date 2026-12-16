import 'package:flutter/material.dart';
import '../../models/character_model.dart';
import '../chat/chat_screen.dart';

class CharacterDetailsScreen extends StatelessWidget {
  const CharacterDetailsScreen({super.key, required this.character});
  final CharacterModel character;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('ملف الشخصية')),
      body: ListView(
        padding: const EdgeInsets.all(22),
        children: [
          CircleAvatar(
            radius: 48,
            backgroundColor: colors.primary.withValues(alpha: .16),
            child: Text(character.avatarEmoji, style: const TextStyle(fontSize: 42)),
          ),
          const SizedBox(height: 16),
          Center(child: Text(character.name, style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold))),
          const SizedBox(height: 24),
          _section(context, 'النبذة', character.description),
          _section(context, 'الشخصية والطباع', character.personality.isEmpty ? 'لم تتم إضافة تفاصيل بعد.' : character.personality),
          _section(context, 'الخلفية والقصة', character.background.isEmpty ? 'لم تتم إضافة خلفية بعد.' : character.background),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: () => Navigator.push(context, MaterialPageRoute(
              builder: (_) => ChatScreen(character: character),
            )),
            icon: const Icon(Icons.chat_bubble_outline_rounded),
            label: const Padding(padding: EdgeInsets.all(12), child: Text('بدء محادثة')),
          ),
        ],
      ),
    );
  }

  Widget _section(BuildContext context, String title, String body) => Padding(
    padding: const EdgeInsets.only(bottom: 14),
    child: Card(
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(body),
        ]),
      ),
    ),
  );
}
