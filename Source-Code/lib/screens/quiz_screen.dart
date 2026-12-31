import "package:flutter/material.dart";
import "../data/character_data.dart";
import "../services/db_service.dart";

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});
  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _i = 0;
  int _score = 0;
  int? _selected;
  bool _done = false;
  late final List<_Q> _qs;

  @override
  void initState() {
    super.initState();
    _qs = [
      _Q("Who was the witty poet in King Krishnadevaraya's court?", ["Birbal","Tenali Rama","Kalidasa","Tulsidas"], 1),
      _Q("Mulan is a legendary heroine from which country?", ["India","Japan","China","Persia"], 2),
      _Q("Anansi is often depicted as which creature?", ["Fox","Crow","Spider","Tortoise"], 2),
      _Q("Which epic features Lord Rama as the hero?", ["Mahabharata","Ramayana","Silappatikaram","Meghaduta"], 1),
      _Q("Birbal was one of the Navaratnas in whose court?", ["Ashoka","Akbar","Shivaji","Vikramaditya"], 1),
    ];
  }

  void _next() {
    if (_selected == _qs[_i].answer) _score++;
    if (_i < _qs.length - 1) {
      setState(() { _i++; _selected = null; });
    } else {
      DbService.saveScore("Heritage Quiz", _score, _qs.length);
      setState(() => _done = true);
    }
  }

  void _restart() => setState(() { _i = 0; _score = 0; _selected = null; _done = false; });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return SafeArea(child: LayoutBuilder(builder: (context, c) {
      final pad = c.maxWidth > 700 ? 32.0 : 20.0;
      return Padding(
        padding: EdgeInsets.fromLTRB(pad, 16, pad, 20),
        child: _done ? _result(cs) : _quiz(cs),
      );
    }));
  }

  Widget _quiz(ColorScheme cs) {
    final q = _qs[_i];
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text("Heritage Quiz", style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
      const SizedBox(height: 4),
      Text("Question ${_i+1} of ${_qs.length}", style: TextStyle(color: cs.onSurfaceVariant)),
      const SizedBox(height: 10),
      LinearProgressIndicator(value: (_i+1)/_qs.length, borderRadius: BorderRadius.circular(8)),
      const SizedBox(height: 24),
      Card(color: cs.surfaceContainerLow, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)), child: Padding(padding: const EdgeInsets.all(20), child: Text(q.q, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)))),
      const SizedBox(height: 16),
      ...List.generate(q.options.length, (idx) {
        final sel = _selected == idx;
        return Padding(padding: const EdgeInsets.only(bottom: 10), child: InkWell(borderRadius: BorderRadius.circular(14), onTap: () => setState(() => _selected = idx), child: Ink(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(color: sel ? cs.primaryContainer : cs.surfaceContainerLow, borderRadius: BorderRadius.circular(14), border: Border.all(color: sel ? cs.primary : cs.outlineVariant.withValues(alpha: 0.4))),
          child: Row(children: [CircleAvatar(radius: 14, backgroundColor: sel ? cs.primary : cs.surfaceContainerHighest, child: Text(String.fromCharCode(65+idx), style: TextStyle(color: sel ? cs.onPrimary : cs.onSurface, fontSize: 12, fontWeight: FontWeight.w700))), const SizedBox(width: 12), Expanded(child: Text(q.options[idx]))]),
        )));
      }),
      const Spacer(),
      SizedBox(width: double.infinity, height: 50, child: FilledButton(onPressed: _selected == null ? null : _next, child: Text(_i == _qs.length-1 ? "Finish" : "Next"))),
    ]);
  }

  Widget _result(ColorScheme cs) {
    return Center(child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 420), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Text(_score >= 4 ? "🏆" : "📚", style: const TextStyle(fontSize: 72)),
      const SizedBox(height: 16),
      Text("Quiz Complete!", style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
      const SizedBox(height: 8),
      Text("You scored $_score / ${_qs.length}", style: Theme.of(context).textTheme.titleLarge?.copyWith(color: cs.primary)),
      const SizedBox(height: 8),
      Text(_score >= 4 ? "Amazing! You know your heritage well." : "Keep exploring to learn more stories!", textAlign: TextAlign.center),
      const SizedBox(height: 24),
      FilledButton.icon(onPressed: _restart, icon: const Icon(Icons.refresh), label: const Text("Try Again")),
    ])));
  }
}

class _Q { final String q; final List<String> options; final int answer; _Q(this.q,this.options,this.answer); }
