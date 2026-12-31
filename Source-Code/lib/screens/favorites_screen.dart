import "package:flutter/material.dart";
import "../data/character_data.dart";
import "../models/character.dart";
import "../services/db_service.dart";
import "character_detail_screen.dart";

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});
  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  List<StoryCharacter> _items = [];
  List<StoryCharacter> _bookmarks = [];
  bool _loading = true;

  @override
  void initState() { super.initState(); _load(); }

  Future<void> _load() async {
    final ids = await DbService.favIds();
    final bIds = await DbService.bookmarkIds();
    final items = CharacterData.all.where((c) => ids.contains(c.id)).toList();
    final bms = CharacterData.all.where((c) => bIds.contains(c.id)).toList();
    if (mounted) setState(() { _items = items; _bookmarks = bms; _loading = false; });
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return DefaultTabController(length: 2, child: SafeArea(child: Column(children: [
      Padding(padding: const EdgeInsets.fromLTRB(20, 16, 20, 0), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text("Saved", style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
        const SizedBox(height: 4),
        Text("Your favorites and bookmarks", style: TextStyle(color: cs.onSurfaceVariant)),
        const SizedBox(height: 8),
        const TabBar(tabs: [Tab(text: "Favorites"), Tab(text: "Bookmarks")]),
      ])),
      Expanded(child: _loading ? const Center(child: CircularProgressIndicator()) : TabBarView(children: [
        _list(context, _items, "No favorites yet", "Open a character and tap the heart."),
        _list(context, _bookmarks, "No bookmarks yet", "Bookmark a character to read later."),
      ])),
    ])));
  }

  Widget _list(BuildContext context, List<StoryCharacter> items, String emptyTitle, String emptySub) {
    final cs = Theme.of(context).colorScheme;
    if (items.isEmpty) {
      return Center(child: Padding(padding: const EdgeInsets.all(32), child: Column(mainAxisSize: MainAxisSize.min, children: [
        Icon(Icons.favorite_border, size: 64, color: cs.outline),
        const SizedBox(height: 12),
        Text(emptyTitle, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 6),
        Text(emptySub, textAlign: TextAlign.center, style: TextStyle(color: cs.onSurfaceVariant)),
      ])));
    }
    return RefreshIndicator(onRefresh: _load, child: ListView.builder(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
      itemCount: items.length,
      itemBuilder: (context, i) {
        final c = items[i];
        return Card(margin: const EdgeInsets.only(bottom: 12), color: cs.surfaceContainerLow, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)), child: ListTile(
          contentPadding: const EdgeInsets.all(12),
          leading: Container(width: 54, height: 54, decoration: BoxDecoration(color: cs.primaryContainer, borderRadius: BorderRadius.circular(16)), alignment: Alignment.center, child: Text(c.imageEmoji, style: const TextStyle(fontSize: 28))),
          title: Text(c.name, style: const TextStyle(fontWeight: FontWeight.w700)),
          subtitle: Text(c.origin),
          trailing: const Icon(Icons.chevron_right),
          onTap: () async { await Navigator.push(context, MaterialPageRoute(builder: (_) => CharacterDetailScreen(character: c))); _load(); },
        ));
      },
    ));
  }
}
