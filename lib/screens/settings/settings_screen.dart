import 'package:flutter/material.dart';
import '../../app.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(title: const Text('الإعدادات')),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Card(
            elevation: 0,
            child: SwitchListTile(
              value: isDark,
              onChanged: (value) => NovaApp.of(context).toggleTheme(value),
              title: const Text('الوضع الداكن'),
              subtitle: const Text('تغيير مظهر التطبيق'),
              secondary: const Icon(Icons.dark_mode_outlined),
            ),
          ),
          const SizedBox(height: 12),
          const Card(
            elevation: 0,
            child: ListTile(
              leading: Icon(Icons.lock_outline_rounded),
              title: Text('الخصوصية'),
              subtitle: Text('إعدادات الخصوصية السحابية ستضاف عند ربط الحسابات والخادم.'),
            ),
          ),
          const Card(
            elevation: 0,
            child: ListTile(
              leading: Icon(Icons.auto_awesome_outlined),
              title: Text('الذكاء الاصطناعي'),
              subtitle: Text('لم يتم ربط مزود AI بعد.'),
            ),
          ),
          const SizedBox(height: 18),
          const Center(child: Text('NOVA • النسخة التأسيسية', style: TextStyle(fontSize: 12))),
        ],
      ),
    );
  }
}
