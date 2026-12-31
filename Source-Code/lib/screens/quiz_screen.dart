import "package:flutter/material.dart";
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
  bool _answered = false;
  bool _done = false;
  late final List<_Q> _qs;

  @override
  void initState() {
    super.initState();
    _qs = [
      _Q("Who was the witty poet in King Krishnadevaraya's court?", ["Birbal","Tenali Rama","Kalidasa","Tulsidas"], 1, "Tenali Rama was a celebrated poet-jester in Vijayanagara."),
      _Q("Mulan is a legendary heroine from which country?", ["India","Japan","China","Persia"], 2, "Mulan comes from Chinese folklore (Ballad of Mulan)."),
      _Q("Anansi is often depicted as which creature?", ["Fox","Crow","Spider","Tortoise"], 2, "Anansi means 'spider' in Akan folklore."),
      _Q("Which epic features Lord Rama as the hero?", ["Mahabharata","Ramayana","Silappatikaram","Meghaduta"], 1, "The Ramayana narrates Rama's life and journey."),
      _Q("Birbal served in whose court?", ["Ashoka","Akbar","Shivaji","Krishnadevaraya"], 1, "Birbal was one of Akbar's Navaratnas."),
      _Q("Who carried the Sanjeevani mountain in the Ramayana?", ["Arjuna","Bhima","Hanuman","Sugriva"], 2, "Hanuman carried Dronagiri to save Lakshmana."),
    ];
  }

  void _submit() {
    if (_selected == null) return;
    if (_selected == _qs[_i].answer) _score++;
    setState(() => _answered = true);
  }

  void _next() async {
    if (_i < _qs.length - 1) {
      setState(() { _i++; _selected = null; _answered = false; });
    } else {
      await DbService.saveScore("Heritage Quiz", _score, _qs.length);
      setState(() => _done = true);
    }
  }

  void _restart() => setState(() { _i = 0; _score = 0; _selected = null; _answered = false; _done = false; });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return SafeArea(child: LayoutBuilder(builder: (context, c) {
      final pad = c.maxWidth > 700 ? 32.0 : 20.0;
      return Padding(padding: EdgeInsets.fromLTRB(pad, 16, pad, 20), child: _done ? _result(cs) : _quiz(cs));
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
        Color? bg;
        Color border = sel ? cs.primary : cs.outlineVariant.withValues(alpha: 0.4);
        if (_answered) {
          if (idx == q.answer) { bg = Colors.green.withValues(alpha: 0.15); border = Colors.green; }
          else if (sel) { bg = Colors.red.withValues(alpha: 0.12); border = Colors.redAccent; }
        } else if (sel) { bg = cs.primaryContainer; }
        return Padding(padding: const EdgeInsets.only(bottom: 10), child: InkWell(borderRadius: BorderRadius.circular(14), onTap: _answered ? null : () => setState(() => _selected = idx), child: Ink(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(color: bg ?? cs.surfaceContainerLow, borderRadius: BorderRadius.circular(14), border: Border.all(color: border)),
          child: Row(children: [CircleAvatar(radius: 14, backgroundColor: sel ? cs.primary : cs.surfaceContainerHighest, child: Text(String.fromCharCode(65+idx), style: TextStyle(color: sel ? cs.onPrimary : cs.onSurface, fontSize: 12, fontWeight: FontWeight.w700))), const SizedBox(width: 12), Expanded(child: Text(q.options[idx])), if (_answered && idx == q.answer) const Icon(Icons.check_circle, color: Colors.green), if (_answered && sel && idx != q.answer) const Icon(Icons.cancel, color: Colors.redAccent)]),
        )));
      }),
      if (_answered) Container(width: double.infinity, padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: cs.secondaryContainer.withValues(alpha: 0.5), borderRadius: BorderRadius.circular(12)), child: Text(q.explain, style: TextStyle(color: cs.onSecondaryContainer))),
      const Spacer(),
      SizedBox(width: double.infinity, height: 50, child: FilledButton(onPressed: _selected == null ? null : (_answered ? _next : _submit), child: Text(_answered ? (_i == _qs.length-1 ? "Finish" : "Next") : "Submit Answer"))),
    ]);
  }

  Widget _result(ColorScheme cs) {
    final pct = (_score / _qs.length * 100).round();
    return Center(child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 420), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Text(_score >= 4 ? "🏆" : "📚", style: const TextStyle(fontSize: 72)),
      const SizedBox(height: 16),
      Text("Quiz Complete!", style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
      const SizedBox(height: 8),
      Text("You scored $_score / ${_qs.length} ($pct%)", style: Theme.of(context).textTheme.titleLarge?.copyWith(color: cs.primary)),
      const SizedBox(height: 8),
      Text(_score >= 4 ? "Amazing! You know your heritage well." : "Good try! Explore more stories and try again.", textAlign: TextAlign.center),
      const SizedBox(height: 24),
      FilledButton.icon(onPressed: _restart, icon: const Icon(Icons.refresh), label: const Text("Try Again")),
    ])));
  }
}

class _Q { final String q; final List<String> options; final int answer; final String explain; _Q(this.q,this.options,this.answer,this.explain); }
