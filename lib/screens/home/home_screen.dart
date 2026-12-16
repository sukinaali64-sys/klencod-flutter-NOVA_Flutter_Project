import 'package:flutter/material.dart';
import '../../models/character_model.dart';
import '../characters/create_character_screen.dart';
import '../characters/character_details_screen.dart';
import '../settings/settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<CharacterModel> _characters = [
    CharacterModel(
      id: 'demo-1',
      name: 'رِهام',
      description: 'شخصية هادئة، ذكية، وتلتقط التفاصيل الصغيرة.',
      personality: 'هادئ، ساخر بذكاء، وفيّ.',
      avatarEmoji: '🌙',
    ),
    CharacterModel(
      id: 'demo-2',
      name: 'آكي',
      description: 'طالب ياباني يحب الموسيقى والرسم.',
      personality: 'فضولي، كتوم، ومبدع.',
      avatarEmoji: '🎧',
    ),
  ];

  Future<void> _createCharacter() async {
    final character = await Navigator.push<CharacterModel>(
      context,
      MaterialPageRoute(builder: (_) => const CreateCharacterScreen()),
    );
    if (character != null) setState(() => _characters.insert(0, character));
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('NOVA', style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 2)),
            Text('استوديو الشخصيات', style: TextStyle(fontSize: 12, fontWeight: FontWeight.normal)),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'الإعدادات',
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SettingsScreen())),
            icon: const Icon(Icons.tune_rounded),
          ),
          const SizedBox(width: 8),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _createCharacter,
        icon: const Icon(Icons.add),
        label: const Text('شخصية جديدة'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 100),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [colors.primary.withValues(alpha: .28), colors.secondary.withValues(alpha: .10)],
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
              ),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: colors.outline.withValues(alpha: .15)),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('عالَمك، شخصياتك.', style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
                SizedBox(height: 8),
                Text('صمّمي شخصياتك الخيالية، اكتبي تفاصيلها، وابدئي ببناء قصصها.'),
              ],
            ),
          ),
          const SizedBox(height: 28),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('شخصياتي', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
              Text('${_characters.length} شخصيات', style: TextStyle(color: colors.onSurfaceVariant)),
            ],
          ),
          const SizedBox(height: 14),
          if (_characters.isEmpty)
            const Center(child: Padding(
              padding: EdgeInsets.all(28),
              child: Text('لا توجد شخصيات بعد. ابدئي بإنشاء أول شخصية.'),
            ))
          else
            ..._characters.map((character) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Card(
                elevation: 0,
                color: colors.surfaceContainerHighest.withValues(alpha: .55),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(14),
                  leading: CircleAvatar(
                    radius: 27,
                    backgroundColor: colors.primary.withValues(alpha: .16),
                    child: Text(character.avatarEmoji, style: const TextStyle(fontSize: 25)),
                  ),
                  title: Text(character.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 5),
                    child: Text(character.description, maxLines: 2, overflow: TextOverflow.ellipsis),
                  ),
                  trailing: const Icon(Icons.chevron_left_rounded),
                  onTap: () => Navigator.push(context, MaterialPageRoute(
                    builder: (_) => CharacterDetailsScreen(character: character),
                  )),
                ),
              ),
            )),
          const SizedBox(height: 8),
          Text('ملاحظة: هذه نسخة أولية محلية. المزامنة والذكاء الاصطناعي الحقيقي يحتاجان إعداد الخادم.', 
            style: TextStyle(fontSize: 12, color: colors.onSurfaceVariant)),
        ],
      ),
    );
  }
}
