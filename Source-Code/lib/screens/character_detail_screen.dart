import "package:flutter/material.dart";
import "../models/character.dart";
import "../services/db_service.dart";

class CharacterDetailScreen extends StatefulWidget {
  final StoryCharacter character;
  const CharacterDetailScreen({super.key, required this.character});

  @override
  State<CharacterDetailScreen> createState() => _CharacterDetailScreenState();
}

class _CharacterDetailScreenState extends State<CharacterDetailScreen> {
  bool _fav = false;
  bool _bookmarked = false;
  bool _loading = true;

  @override
  void initState() { super.initState(); _load(); }

  Future<void> _load() async {
    final v = await DbService.isFav(widget.character.id);
    final b = await DbService.isBookmarked(widget.character.id);
    if (mounted) setState(() { _fav = v; _bookmarked = b; _loading = false; });
  }

  Future<void> _toggleFav() async { await DbService.toggleFav(widget.character.id); if (mounted) setState(() => _fav = !_fav); }
  Future<void> _toggleBm() async { await DbService.toggleBookmark(widget.character.id); if (mounted) setState(() => _bookmarked = !_bookmarked); }

  @override
  Widget build(BuildContext context) {
    final c = widget.character;
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: Text(c.name),
        actions: [
          if (!_loading) IconButton(onPressed: _toggleBm, icon: Icon(_bookmarked ? Icons.bookmark : Icons.bookmark_border), tooltip: "Bookmark"),
          if (!_loading) IconButton(onPressed: _toggleFav, icon: Icon(_fav ? Icons.favorite : Icons.favorite_border), color: _fav ? Colors.redAccent : null, tooltip: "Favorite"),
        ],
      ),
      body: LayoutBuilder(builder: (context, constraints) {
        final wide = constraints.maxWidth > 700;
        final content = ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Container(
              height: wide ? 260 : 190,
              decoration: BoxDecoration(gradient: LinearGradient(colors: [cs.primaryContainer, cs.tertiaryContainer], begin: Alignment.topLeft, end: Alignment.bottomRight), borderRadius: BorderRadius.circular(28)),
              alignment: Alignment.center,
              child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                Text(c.imageEmoji, style: TextStyle(fontSize: wide ? 110 : 84)),
                const SizedBox(height: 8),
                Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4), decoration: BoxDecoration(color: cs.primary.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(20)), child: Text(c.category, style: TextStyle(color: cs.primary, fontWeight: FontWeight.w600))),
              ]),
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
            _section(context, "About", c.description),
            _section(context, "Background", c.background),
            _section(context, "Cultural Significance", c.culturalSignificance),
            _section(context, "Traits", c.traits),
            const SizedBox(height: 6),
            Text("Interesting Facts", style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            ...c.facts.map((f) => Padding(padding: const EdgeInsets.only(bottom: 8), child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [Icon(Icons.star_rounded, size: 18, color: cs.primary), const SizedBox(width: 8), Expanded(child: Text(f, style: const TextStyle(height: 1.4)))]))),
            const SizedBox(height: 14),
            Text("Famous Stories", style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            ...c.stories.map((s) => Card(
              margin: const EdgeInsets.only(bottom: 8),
              color: cs.surfaceContainerLow,
              child: ListTile(
                leading: CircleAvatar(backgroundColor: cs.secondaryContainer, child: Icon(Icons.menu_book, color: cs.onSecondaryContainer, size: 20)),
                title: Text(s),
                subtitle: const Text("Traditional tale"),
              ),
            )),
            const SizedBox(height: 16),
            Wrap(spacing: 10, runSpacing: 10, children: [
              FilledButton.icon(onPressed: _toggleFav, icon: Icon(_fav ? Icons.favorite : Icons.favorite_border), label: Text(_fav ? "Saved to Favorites" : "Add to Favorites")),
              OutlinedButton.icon(onPressed: _toggleBm, icon: Icon(_bookmarked ? Icons.bookmark : Icons.bookmark_border), label: Text(_bookmarked ? "Bookmarked" : "Bookmark")),
            ]),
          ],
        );
        if (!wide) return content;
        return Center(child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 900), child: content));
      }),
    );
  }

  Widget _chip(BuildContext context, IconData icon, String label) => Chip(avatar: Icon(icon, size: 16), label: Text(label), visualDensity: VisualDensity.compact);
  Widget _section(BuildContext context, String title, String body) => Padding(padding: const EdgeInsets.only(bottom: 14), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
    const SizedBox(height: 6),
    Text(body, style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.5)),
  ]));
}
