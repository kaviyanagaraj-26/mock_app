import "package:flutter/material.dart";
import "../data/character_data.dart";
import "../models/character.dart";
import "../services/db_service.dart";
import "character_detail_screen.dart";

class HomeScreen extends StatefulWidget {
  final VoidCallback onExplore;
  final VoidCallback onFavorites;
  final VoidCallback onQuiz;
  const HomeScreen({super.key, required this.onExplore, required this.onFavorites, required this.onQuiz});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _q = "";
  List<StoryCharacter> _recent = [];

  @override
  void initState() { super.initState(); _loadRecent(); }

  Future<void> _loadRecent() async {
    final ids = await DbService.recentIds();
    final items = ids.map((id) => CharacterData.all.where((c) => c.id == id)).where((e) => e.isNotEmpty).map((e) => e.first).toList();
    if (mounted) setState(() => _recent = items);
  }

  void _open(StoryCharacter c) async {
    await DbService.addRecent(c.id);
    if (mounted) await Navigator.push(context, MaterialPageRoute(builder: (_) => CharacterDetailScreen(character: c)));
    _loadRecent();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final featured = CharacterData.all.take(4).toList();
    final cats = CharacterData.categories.where((c) => c != "All").toList();
    final searchResults = _q.isEmpty ? <StoryCharacter>[] : CharacterData.all.where((c) => c.name.toLowerCase().contains(_q.toLowerCase()) || c.origin.toLowerCase().contains(_q.toLowerCase())).toList();
    return SafeArea(child: LayoutBuilder(builder: (context, constraints) {
      final wide = constraints.maxWidth > 700;
      final pad = wide ? 28.0 : 20.0;
      return RefreshIndicator(
        onRefresh: _loadRecent,
        child: ListView(padding: EdgeInsets.fromLTRB(pad, 18, pad, 24), children: [
          Row(children: [
            Container(width: 46, height: 46, decoration: BoxDecoration(color: cs.primary, borderRadius: BorderRadius.circular(14)), alignment: Alignment.center, child: const Text("C", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 24))),
            const SizedBox(width: 12),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text("CHARIVA", style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800, color: cs.primary, letterSpacing: 1)),
              Text("Discover traditional story legends", style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
            ])),
            IconButton(onPressed: widget.onFavorites, icon: const Icon(Icons.favorite_border)),
          ]),
          const SizedBox(height: 16),
          TextField(
            decoration: InputDecoration(hintText: "Search characters or origin...", prefixIcon: const Icon(Icons.search), filled: true, border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none)),
            onChanged: (v) => setState(() => _q = v),
          ),
          if (_q.isNotEmpty) ...[
            const SizedBox(height: 8),
            ...searchResults.map((c) => ListTile(leading: Text(c.imageEmoji, style: const TextStyle(fontSize: 24)), title: Text(c.name), subtitle: Text(c.origin), onTap: () => _open(c))),
            if (searchResults.isEmpty) const Padding(padding: EdgeInsets.all(12), child: Text("No match found.")),
            const Divider(),
          ],
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(gradient: LinearGradient(colors: [cs.primary, const Color(0xFFC45A1A)], begin: Alignment.topLeft, end: Alignment.bottomRight), borderRadius: BorderRadius.circular(24)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text("✨ FEATURED HERITAGE", style: TextStyle(color: Colors.white70, fontWeight: FontWeight.w700, letterSpacing: 1.1)),
              const SizedBox(height: 8),
              const Text("Stories that shaped generations", style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800)),
              const SizedBox(height: 6),
              Text("Explore ${CharacterData.all.length} legendary characters from world folklore.", style: const TextStyle(color: Colors.white70)),
              const SizedBox(height: 14),
              FilledButton.icon(onPressed: widget.onExplore, style: FilledButton.styleFrom(backgroundColor: Colors.white, foregroundColor: cs.primary), icon: const Icon(Icons.explore), label: const Text("Explore now")),
            ]),
          ),
          const SizedBox(height: 20),
          Text("Quick Actions", style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 12),
          GridView.count(crossAxisCount: wide ? 4 : 2, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), mainAxisSpacing: 12, crossAxisSpacing: 12, childAspectRatio: wide ? 1.8 : 1.5, children: [
            _navCard(context, Icons.explore, "Explore", "Browse all characters", cs.primaryContainer, widget.onExplore),
            _navCard(context, Icons.favorite, "Favorites", "Saved characters", cs.secondaryContainer, widget.onFavorites),
            _navCard(context, Icons.quiz, "Quiz", "Test your knowledge", cs.tertiaryContainer, widget.onQuiz),
            _navCard(context, Icons.auto_stories, "Stories", "Read folk tales", cs.surfaceContainerHighest, widget.onExplore),
          ]),
          const SizedBox(height: 20),
          Text("Categories", style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 10),
          SizedBox(height: 44, child: ListView.separated(scrollDirection: Axis.horizontal, itemCount: cats.length, separatorBuilder: (_, __) => const SizedBox(width: 10), itemBuilder: (context, i) {
            final icons = {"Wit & Wisdom":"🧠","Heroism":"⚔️","Trickster":"🕷️","Fable":"🐢"};
            return ActionChip(avatar: Text(icons[cats[i]] ?? "📚"), label: Text(cats[i]), onPressed: widget.onExplore);
          })),
          const SizedBox(height: 20),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text("Featured Characters", style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
            TextButton(onPressed: widget.onExplore, child: const Text("See all")),
          ]),
          const SizedBox(height: 8),
          ...featured.map((c) => Padding(padding: const EdgeInsets.only(bottom: 12), child: _charCard(context, c))),
          if (_recent.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text("Recently Viewed", style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
            const SizedBox(height: 10),
            SizedBox(height: 110, child: ListView.separated(scrollDirection: Axis.horizontal, itemCount: _recent.length, separatorBuilder: (_, __) => const SizedBox(width: 10), itemBuilder: (context, i) {
              final c = _recent[i];
              return InkWell(onTap: () => _open(c), borderRadius: BorderRadius.circular(16), child: Ink(width: 100, decoration: BoxDecoration(color: cs.surfaceContainerLow, borderRadius: BorderRadius.circular(16), border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.4))), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Text(c.imageEmoji, style: const TextStyle(fontSize: 34)), const SizedBox(height: 8), Padding(padding: const EdgeInsets.symmetric(horizontal: 6), child: Text(c.name, maxLines: 2, overflow: TextOverflow.ellipsis, textAlign: TextAlign.center, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)))])));
            })),
          ],
        ]),
      );
    }));
  }

  Widget _navCard(BuildContext context, IconData icon, String title, String sub, Color color, VoidCallback onTap) {
    final cs = Theme.of(context).colorScheme;
    return InkWell(onTap: onTap, borderRadius: BorderRadius.circular(18), child: Ink(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(18)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
        Icon(icon, color: cs.onSurface),
        const SizedBox(height: 8),
        Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
        Text(sub, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 11, color: cs.onSurfaceVariant)),
      ]),
    ));
  }

  Widget _charCard(BuildContext context, StoryCharacter c) {
    final cs = Theme.of(context).colorScheme;
    return InkWell(borderRadius: BorderRadius.circular(20), onTap: () => _open(c), child: Ink(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: cs.surfaceContainerLow, borderRadius: BorderRadius.circular(20), border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.4))),
      child: Row(children: [
        Container(width: 62, height: 62, decoration: BoxDecoration(color: cs.primaryContainer, borderRadius: BorderRadius.circular(18)), alignment: Alignment.center, child: Text(c.imageEmoji, style: const TextStyle(fontSize: 30))),
        const SizedBox(width: 14),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(c.name, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 2),
          Text(c.origin, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: cs.primary)),
          const SizedBox(height: 4),
          Text(c.tagline, maxLines: 2, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
        ])),
        Icon(Icons.chevron_right, color: cs.onSurfaceVariant),
      ]),
    ));
  }
}
