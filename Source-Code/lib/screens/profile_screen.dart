import "package:flutter/material.dart";
import "../services/db_service.dart";

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _guest = true;
  List<Map<String, Object?>> _scores = [];
  bool _loading = true;

  @override
  void initState() { super.initState(); _load(); }

  Future<void> _load() async {
    final g = await DbService.getPref("guest_mode");
    final s = await DbService.scores();
    if (mounted) setState(() { _guest = g != "false"; _scores = s; _loading = false; });
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return SafeArea(child: ListView(padding: const EdgeInsets.all(20), children: [
      Text("Profile & Settings", style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
      const SizedBox(height: 16),
      Card(color: cs.primaryContainer, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)), child: Padding(padding: const EdgeInsets.all(18), child: Row(children: [
        CircleAvatar(radius: 28, backgroundColor: cs.primary, child: const Icon(Icons.person, color: Colors.white, size: 30)),
        const SizedBox(width: 14),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(_guest ? "Guest User" : "User", style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
          Text(_guest ? "Browsing without login • Offline ready" : "Signed in"),
        ])),
      ]))),
      const SizedBox(height: 16),
      Text("Preferences", style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
      const SizedBox(height: 8),
      SwitchListTile(
        value: _guest,
        title: const Text("Guest mode"),
        subtitle: const Text("Use app without mandatory login"),
        onChanged: (v) async { await DbService.setPref("guest_mode", v.toString()); setState(() => _guest = v); },
      ),
      ListTile(leading: const Icon(Icons.storage), title: const Text("Offline storage"), subtitle: const Text("Saved characters, favorites & bookmarks available offline")),
      const Divider(),
      Text("Quiz History", style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
      const SizedBox(height: 8),
      if (_loading) const Center(child: Padding(padding: EdgeInsets.all(16), child: CircularProgressIndicator()))
      else if (_scores.isEmpty) Padding(padding: const EdgeInsets.all(12), child: Text("No quiz attempts yet.", style: TextStyle(color: cs.onSurfaceVariant)))
      else ..._scores.take(10).map((s) => Card(color: cs.surfaceContainerLow, child: ListTile(
        leading: const Icon(Icons.quiz),
        title: Text("${s["quiz"]}"),
        subtitle: Text("${s["created_at"]}".split("T").first),
        trailing: Text("${s["score"]}/${s["total"]}", style: TextStyle(fontWeight: FontWeight.w800, color: cs.primary)),
      ))),
    ]));
  }
}
