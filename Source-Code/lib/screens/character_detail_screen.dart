import 'package:flutter/material.dart';
import '../data/character_data.dart';
import '../models/character.dart';
import '../services/favorites_service.dart';

class CharacterDetailScreen extends StatefulWidget {
  final StoryCharacter character;
  const CharacterDetailScreen({super.key, required this.character});

  @override
  State<CharacterDetailScreen> createState() => _CharacterDetailScreenState();
}

class _CharacterDetailScreenState extends State<CharacterDetailScreen> {
  bool _fav = false;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final v = await FavoritesService.isFav(widget.character.id);
    if (mounted) setState(() { _fav = v; _loading = false; });
  }

  Future<void> _toggle() async {
    await FavoritesService.toggle(widget.character.id);
    if (mounted) setState(() => _fav = !_fav);
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.character;
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: Text(c.name),
        actions: [
          if (!_loading)
            IconButton(
              onPressed: _toggle,
              icon: Icon(_fav ? Icons.favorite : Icons.favorite_border),
              color: _fav ? Colors.redAccent : null,
              tooltip: 'Favorite',
            )
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            height: 180,
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [cs.primaryContainer, cs.tertiaryContainer]),
              borderRadius: BorderRadius.circular(28),
            ),
            alignment: Alignment.center,
            child: Text(c.imageEmoji, style: const TextStyle(fontSize: 84)),
          ),
          const SizedBox(height: 18),
          Text(c.name, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 4),
          Text(c.tagline, style: Theme.of(context).textTheme.titleMedium?.copyWith(color: cs.primary)),
          const SizedBox(height: 14),
          Wrap(spacing: 8, runSpacing: 8, children: [
            _chip(context, Icons.public, c.origin),
            _chip(context, Icons.history_edu, c.era),
            _chip(context, Icons.category, c.category),
          ]),
          const SizedBox(height: 20),
          _section(context, 'About', c.description),
          const SizedBox(height: 14),
          _section(context, 'Traits', c.traits),
          const SizedBox(height: 14),
          Text('Famous Stories', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          ...c.stories.map((s) => Card(
            margin: const EdgeInsets.only(bottom: 8),
            color: cs.surfaceContainerLow,
            child: ListTile(
              leading: CircleAvatar(backgroundColor: cs.secondaryContainer, child: Icon(Icons.menu_book, color: cs.onSecondaryContainer, size: 20)),
              title: Text(s),
            ),
          )),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: _toggle,
            icon: Icon(_fav ? Icons.favorite : Icons.favorite_border),
            label: Text(_fav ? 'Saved to Favorites' : 'Add to Favorites'),
          ),
        ],
      ),
    );
  }

  Widget _chip(BuildContext context, IconData icon, String label) {
    return Chip(avatar: Icon(icon, size: 16), label: Text(label), visualDensity: VisualDensity.compact);
  }

  Widget _section(BuildContext context, String title, String body) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
      const SizedBox(height: 6),
      Text(body, style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.5)),
    ]);
  }
}
