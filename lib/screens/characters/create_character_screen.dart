import 'package:flutter/material.dart';
import '../../models/character_model.dart';

class CreateCharacterScreen extends StatefulWidget {
  const CreateCharacterScreen({super.key});

  @override
  State<CreateCharacterScreen> createState() => _CreateCharacterScreenState();
}

class _CreateCharacterScreenState extends State<CreateCharacterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _description = TextEditingController();
  final _personality = TextEditingController();
  final _background = TextEditingController();
  String _emoji = '✦';

  @override
  void dispose() {
    _name.dispose();
    _description.dispose();
    _personality.dispose();
    _background.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.pop(context, CharacterModel(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      name: _name.text.trim(),
      description: _description.text.trim(),
      personality: _personality.text.trim(),
      background: _background.text.trim(),
      avatarEmoji: _emoji,
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('إنشاء شخصية')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Center(
              child: Wrap(spacing: 10, children: ['✦', '🌙', '🦋', '🎧', '🪐', '🌸'].map((e) =>
                ChoiceChip(label: Text(e, style: const TextStyle(fontSize: 20)), selected: _emoji == e,
                  onSelected: (_) => setState(() => _emoji = e),
                )).toList()),
            ),
            const SizedBox(height: 22),
            _field(_name, 'اسم الشخصية', required: true),
            const SizedBox(height: 14),
            _field(_description, 'نبذة قصيرة', required: true, maxLines: 3),
            const SizedBox(height: 14),
            _field(_personality, 'الشخصية والطباع', maxLines: 3),
            const SizedBox(height: 14),
            _field(_background, 'القصة والخلفية', maxLines: 4),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _save,
              icon: const Icon(Icons.check_rounded),
              label: const Padding(padding: EdgeInsets.all(13), child: Text('حفظ الشخصية')),
            ),
          ],
        ),
      ),
    );
  }

  Widget _field(TextEditingController controller, String label, {bool required = false, int maxLines = 1}) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      decoration: InputDecoration(labelText: label, alignLabelWithHint: maxLines > 1),
      validator: required ? (value) => value == null || value.trim().isEmpty ? 'هذا الحقل مطلوب' : null : null,
    );
  }
}
