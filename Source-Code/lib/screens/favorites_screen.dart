import 'package:flutter/material.dart';
import '../data/character_data.dart';
import '../models/character.dart';
import '../services/favorites_service.dart';
import 'character_detail_screen.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});
  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  List<StoryCharacter> _items = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final ids = await FavoritesService.load();
    final items = CharacterData.all.where((c) => ids.contains(c.id)).toList();
    if (mounted) setState(() { _items = items; _loading = false; });
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Favorites', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 4),
              Text('Your saved traditional characters', style: TextStyle(color: cs.onSurfaceVariant)),
            ]),
          ),
          Expanded(
            child: _loading
                ? const Center(child: CircularProgressIndicator())
                : _items.isEmpty
                    ? Center(child: Padding(
                        padding: const EdgeInsets.all(32),
                        child: Column(mainAxisSize: MainAxisSize.min, children: [
                          Icon(Icons.favorite_border, size: 64, color: cs.outline),
                          const SizedBox(height: 12),
                          Text('No favorites yet', style: Theme.of(context).textTheme.titleMedium),
                          const SizedBox(height: 6),
                          Text('Open a character and tap "Add to Favorites".', textAlign: TextAlign.center, style: TextStyle(color: cs.onSurfaceVariant)),
                        ]),
                      ))
                    : RefreshIndicator(
                        onRefresh: _load,
                        child: ListView.builder(
                          padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                          itemCount: _items.length,
                          itemBuilder: (context, i) {
                            final c = _items[i];
                            return Card(
                              margin: const EdgeInsets.only(bottom: 12),
                              color: cs.surfaceContainerLow,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                              child: ListTile(
                                contentPadding: const EdgeInsets.all(12),
                                leading: Container(width: 54, height: 54, decoration: BoxDecoration(color: cs.primaryContainer, borderRadius: BorderRadius.circular(16)), alignment: Alignment.center, child: Text(c.imageEmoji, style: const TextStyle(fontSize: 28))),
                                title: Text(c.name, style: const TextStyle(fontWeight: FontWeight.w700)),
                                subtitle: Text(c.origin),
                                trailing: const Icon(Icons.chevron_right),
                                onTap: () async {
                                  await Navigator.push(context, MaterialPageRoute(builder: (_) => CharacterDetailScreen(character: c)));
                                  _load();
                                },
                              ),
                            );
                          },
                        ),
                      ),
          ),
        ],
      ),
    );
  }
}
