import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text('About', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(color: cs.primaryContainer, borderRadius: BorderRadius.circular(22)),
            child: Row(children: [
              Text('📚', style: const TextStyle(fontSize: 42)),
              const SizedBox(width: 14),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('CHARIVA', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800, color: cs.onPrimaryContainer)),
                const SizedBox(height: 4),
                Text('Preserving cultural heritage through stories.', style: TextStyle(color: cs.onPrimaryContainer)),
              ])),
            ]),
          ),
          const SizedBox(height: 16),
          _tile(context, Icons.auto_stories, 'Our Mission', 'CHARIVA celebrates traditional story characters from cultures around the world. It helps learners discover the wisdom, courage, and humor carried through generations of folklore.'),
          _tile(context, Icons.layers, 'What\'s Inside', 'Browse legendary characters, read their origins and famous tales, and save your favorites for quick access.'),
          _tile(context, Icons.code, 'Technology', 'Built with Flutter (Dart) frontend and a C++ backend module for native character-search scoring. Data is stored locally on device for offline use.'),
          _tile(context, Icons.verified_user, 'Cultural Respect', 'Stories are presented for educational and cultural appreciation. Character summaries honor their traditional roots.'),
          const SizedBox(height: 12),
          Center(child: Text('Version 1.0.0', style: TextStyle(color: cs.onSurfaceVariant))),
        ],
      ),
    );
  }

  Widget _tile(BuildContext context, IconData icon, String title, String body) {
    final cs = Theme.of(context).colorScheme;
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      color: cs.surfaceContainerLow,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Icon(icon, color: cs.primary),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
            const SizedBox(height: 4),
            Text(body, style: TextStyle(color: cs.onSurfaceVariant, height: 1.4)),
          ])),
        ]),
      ),
    );
  }
}
