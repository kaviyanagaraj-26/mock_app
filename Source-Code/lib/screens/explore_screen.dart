import 'package:flutter/material.dart';
import '../data/character_data.dart';
import '../models/character.dart';
import 'character_detail_screen.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});
  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  String _query = '';
  String _category = 'All';

  List<StoryCharacter> get _filtered {
    return CharacterData.all.where((c) {
      final q = _query.toLowerCase();
      final matchQ = q.isEmpty || c.name.toLowerCase().contains(q) || c.origin.toLowerCase().contains(q) || c.tagline.toLowerCase().contains(q) || c.traits.toLowerCase().contains(q);
      final matchC = _category == 'All' || c.category == _category;
      return matchQ && matchC;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final items = _filtered;
    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Explore', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 4),
              Text('Find traditional characters by name, origin, or trait', style: TextStyle(color: cs.onSurfaceVariant)),
              const SizedBox(height: 12),
              TextField(
                decoration: InputDecoration(
                  hintText: 'Search characters...',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
                ),
                onChanged: (v) => setState(() => _query = v),
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: 40,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: CharacterData.categories.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (context, i) {
                    final cat = CharacterData.categories[i];
                    final sel = cat == _category;
                    return ChoiceChip(label: Text(cat), selected: sel, onSelected: (_) => setState(() => _category = cat));
                  },
                ),
              ),
            ]),
          ),
          Expanded(
            child: items.isEmpty
                ? Center(child: Text('No characters found.', style: TextStyle(color: cs.onSurfaceVariant)))
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                    itemCount: items.length,
                    itemBuilder: (context, i) {
                      final c = items[i];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        color: cs.surfaceContainerLow,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(12),
                          leading: Container(width: 54, height: 54, decoration: BoxDecoration(color: cs.primaryContainer, borderRadius: BorderRadius.circular(16)), alignment: Alignment.center, child: Text(c.imageEmoji, style: const TextStyle(fontSize: 28))),
                          title: Text(c.name, style: const TextStyle(fontWeight: FontWeight.w700)),
                          subtitle: Text('${c.origin} • ${c.category}\n${c.tagline}', maxLines: 2, overflow: TextOverflow.ellipsis),
                          isThreeLine: true,
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => CharacterDetailScreen(character: c))),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
