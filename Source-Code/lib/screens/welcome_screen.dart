import 'package:flutter/material.dart';
import 'services/db_service.dart';
import 'app.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});
  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  bool _loading = true;
  @override
  void initState() { super.initState(); _check(); }
  Future<void> _check() async {
    await DbService.db; // ensure init
    final onboarded = await DbService.getPref('onboarded');
    if (mounted) {
      if (onboarded == 'true') {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const CharivaApp()));
      } else {
        setState(() => _loading = false);
      }
    }
  }
  Future<void> _continueGuest() async {
    await DbService.setPref('guest_mode', 'true');
    await DbService.setPref('onboarded', 'true');
    if (mounted) Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const CharivaApp()));
  }
  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      body: _loading ? const Center(child: CircularProgressIndicator()) : Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(colors: [Color(0xFF5C1A0A), Color(0xFFC45A1A), Color(0xFFF2C078)], begin: Alignment.topCenter, end: Alignment.bottomCenter),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(28),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 520),
                child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.15), shape: BoxShape.circle, border: Border.all(color: const Color(0xFFF7DFA5), width: 3)),
                    child: const Text('🪔', style: TextStyle(fontSize: 64)),
                  ),
                  const SizedBox(height: 20),
                  const Text('नमस्ते', style: TextStyle(color: Color(0xFFF7DFA5), fontSize: 22, fontWeight: FontWeight.w500)),
                  const SizedBox(height: 6),
                  const Text('CHARIVA', style: TextStyle(color: Colors.white, fontSize: 44, fontWeight: FontWeight.w900, letterSpacing: 3)),
                  const SizedBox(height: 8),
                  const Text('Traditional Story Characters', style: TextStyle(color: Colors.white70, fontSize: 16, letterSpacing: 1)),
                  const SizedBox(height: 28),
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.white24)),
                    child: const Column(children: [
                      Text('Discover the timeless legends of India and the world — from the wit of Tenali Rama to the bravery of Mulan. Explore stories, save favorites, and celebrate cultural heritage.',
                        textAlign: TextAlign.center, style: TextStyle(color: Colors.white, height: 1.6, fontSize: 15)),
                      SizedBox(height: 14),
                      Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
                        _Feat(icon: '📖', label: 'Stories'),
                        _Feat(icon: '❤️', label: 'Favorites'),
                        _Feat(icon: '🧠', label: 'Quizzes'),
                        _Feat(icon: '🔖', label: 'Bookmarks'),
                      ]),
                    ]),
                  ),
                  const SizedBox(height: 30),
                  SizedBox(width: double.infinity, height: 52, child: FilledButton(
                    onPressed: _continueGuest,
                    style: FilledButton.styleFrom(backgroundColor: const Color(0xFFF7DFA5), foregroundColor: const Color(0xFF5C1A0A), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
                    child: const Text('Continue as Guest', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
                  )),
                  const SizedBox(height: 12),
                  const Text('No login required • Works offline', style: TextStyle(color: Colors.white70)),
                  const SizedBox(height: 18),
                  const Text('॥ कथाः संस्कृतेः सेतुः ॥', style: TextStyle(color: Color(0xFFF7DFA5), fontSize: 14)),
                ]),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Feat extends StatelessWidget {
  final String icon; final String label;
  const _Feat({required this.icon, required this.label});
  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Text(icon, style: const TextStyle(fontSize: 26)),
      const SizedBox(height: 4),
      Text(label, style: const TextStyle(color: Colors.white, fontSize: 12)),
    ]);
  }
}
