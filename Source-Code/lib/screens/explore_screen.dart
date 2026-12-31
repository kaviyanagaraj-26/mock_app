import "package:flutter/material.dart";
import "../data/character_data.dart";
import "../models/character.dart";
import "character_detail_screen.dart";

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});
  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  String _query = "";
  String _category = "All";

  List<StoryCharacter> get _filtered {
    final q = _query.toLowerCase().trim();
    return CharacterData.all.where((c) {
      final hay = "${c.name} ${c.origin} ${c.era} ${c.category} ${c.tagline} ${c.description} ${c.background} ${c.traits} ${c.stories.join(" ")}".toLowerCase();
      final matchQ = q.isEmpty || hay.contains(q);
      final matchC = _category == "All" || c.category == _category;
      return matchQ && matchC;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final items = _filtered;
    return SafeArea(
      child: LayoutBuilder(builder: (context, constraints) {
        final wide = constraints.maxWidth > 800;
        final pad = wide ? 32.0 : 20.0;
        return Column(children: [
          Padding(
            padding: EdgeInsets.fromLTRB(pad, 16, pad, 8),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text("Explore", style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 4),
              Text("Search by name, origin, story, or keyword", style: TextStyle(color: cs.onSurfaceVariant)),
              const SizedBox(height: 12),
              TextField(
                decoration: InputDecoration(hintText: "Search characters, stories, keywords...", prefixIcon: const Icon(Icons.search), filled: true, border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none)),
                onChanged: (v) => setState(() => _query = v),
              ),
              const SizedBox(height: 10),
              SizedBox(height: 40, child: ListView.separated(scrollDirection: Axis.horizontal, itemCount: CharacterData.categories.length, separatorBuilder: (_, __) => const SizedBox(width: 8), itemBuilder: (context, i) {
                final cat = CharacterData.categories[i]; final sel = cat == _category;
                return ChoiceChip(label: Text(cat), selected: sel, onSelected: (_) => setState(() => _category = cat));
              })),
            ]),
          ),
          Padding(padding: EdgeInsets.symmetric(horizontal: pad), child: Align(alignment: Alignment.centerLeft, child: Text("${items.length} characters", style: TextStyle(color: cs.onSurfaceVariant, fontSize: 12)))),
          Expanded(
            child: items.isEmpty
              ? Center(child: Text("No characters found.", style: TextStyle(color: cs.onSurfaceVariant)))
              : wide
                ? GridView.builder(
                    padding: EdgeInsets.fromLTRB(pad, 8, pad, 20),
                    gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(maxCrossAxisExtent: 420, mainAxisExtent: 130, crossAxisSpacing: 12, mainAxisSpacing: 12),
                    itemCount: items.length,
                    itemBuilder: (context, i) => _tile(context, items[i]),
                  )
                : ListView.builder(
                    padding: EdgeInsets.fromLTRB(pad, 8, pad, 20),
                    itemCount: items.length,
                    itemBuilder: (context, i) => Padding(padding: const EdgeInsets.only(bottom: 12), child: _tile(context, items[i])),
                  ),
          ),
        ]);
      }),
    );
  }

  Widget _tile(BuildContext context, StoryCharacter c) {
    final cs = Theme.of(context).colorScheme;
    return Card(
      margin: EdgeInsets.zero,
      color: cs.surfaceContainerLow,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: Container(width: 54, height: 54, decoration: BoxDecoration(color: cs.primaryContainer, borderRadius: BorderRadius.circular(16)), alignment: Alignment.center, child: Text(c.imageEmoji, style: const TextStyle(fontSize: 28))),
        title: Text(c.name, style: const TextStyle(fontWeight: FontWeight.w700)),
        subtitle: Text("${c.origin} • ${c.category}\n${c.tagline}", maxLines: 2, overflow: TextOverflow.ellipsis),
        isThreeLine: true,
        trailing: const Icon(Icons.chevron_right),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => CharacterDetailScreen(character: c))),
      ),
    );
  }
}
