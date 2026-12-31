import 'package:flutter/material.dart';
import '../data/character_data.dart';
import '../models/character.dart';
import 'character_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  final VoidCallback onExplore;
  const HomeScreen({super.key, required this.onExplore});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final featured = CharacterData.all.take(4).toList();
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        children: [
          Row(children: [
            CircleAvatar(radius: 22, backgroundColor: cs.primaryContainer, child: Text('C', style: TextStyle(color: cs.onPrimaryContainer, fontWeight: FontWeight.w800, fontSize: 22))),
            const SizedBox(width: 12),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('CHARIVA', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800, color: cs.primary)),
              Text('Traditional Story Characters', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
            ])),
          ]),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [cs.primary, cs.tertiary], begin: Alignment.topLeft, end: Alignment.bottomRight),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('DISCOVER HERITAGE', style: TextStyle(color: Colors.white70, fontWeight: FontWeight.w700, letterSpacing: 1.2)),
              const SizedBox(height: 8),
              const Text('Meet the legends who shaped our stories', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800, height: 1.2)),
              const SizedBox(height: 10),
              const Text('Explore timeless characters from cultures around the world.', style: TextStyle(color: Colors.white70)),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: onExplore,
                style: FilledButton.styleFrom(backgroundColor: Colors.white, foregroundColor: cs.primary),
                icon: const Icon(Icons.explore),
                label: const Text('Explore characters'),
              ),
            ]),
          ),
          const SizedBox(height: 22),
          _sectionHeader(context, 'Featured Characters', onExplore),
          const SizedBox(height: 12),
          ...featured.map((c) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _CharacterCard(character: c),
          )),
          const SizedBox(height: 10),
          _InfoStrip(),
        ],
      ),
    );
  }

  Widget _sectionHeader(BuildContext context, String title, VoidCallback onTap) {
    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text(title, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
      TextButton(onPressed: onTap, child: const Text('See all')),
    ]);
  }
}

class _CharacterCard extends StatelessWidget {
  final StoryCharacter character;
  const _CharacterCard({required this.character});
  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => CharacterDetailScreen(character: character))),
      child: Ink(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: cs.surfaceContainerLow, borderRadius: BorderRadius.circular(20), border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.4))),
        child: Row(children: [
          Container(width: 62, height: 62, decoration: BoxDecoration(color: cs.primaryContainer, borderRadius: BorderRadius.circular(18)),
            alignment: Alignment.center, child: Text(character.imageEmoji, style: const TextStyle(fontSize: 30))),
          const SizedBox(width: 14),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(character.name, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
            const SizedBox(height: 2),
            Text(character.origin, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: cs.primary)),
            const SizedBox(height: 4),
            Text(character.tagline, maxLines: 2, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
          ])),
          Icon(Icons.chevron_right, color: cs.onSurfaceVariant),
        ]),
      ),
    );
  }
}

class _InfoStrip extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: cs.secondaryContainer.withValues(alpha: 0.5), borderRadius: BorderRadius.circular(18)),
      child: Row(children: [
        Icon(Icons.auto_stories, color: cs.secondary),
        const SizedBox(width: 12),
        Expanded(child: Text('${CharacterData.all.length} legendary characters across ${CharacterData.categories.length - 1} categories.',
          style: TextStyle(color: cs.onSecondaryContainer))),
      ]),
    );
  }
}
