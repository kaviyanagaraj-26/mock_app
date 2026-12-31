import "package:flutter/material.dart";
import "../services/db_service.dart";
import "../app.dart";

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});
  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> with SingleTickerProviderStateMixin {
  bool _loading = true;
  late final AnimationController _ac = AnimationController(vsync: this, duration: const Duration(milliseconds: 900))..forward();
  late final Animation<double> _fade = CurvedAnimation(parent: _ac, curve: Curves.easeOut);
  late final Animation<Offset> _slide = Tween(begin: const Offset(0, 0.08), end: Offset.zero).animate(CurvedAnimation(parent: _ac, curve: Curves.easeOut));

  @override
  void initState() { super.initState(); _check(); }
  @override
  void dispose() { _ac.dispose(); super.dispose(); }

  Future<void> _check() async {
    await DbService.init();
    final onboarded = await DbService.getPref("onboarded");
    if (mounted) {
      if (onboarded == "true") {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const CharivaApp()));
      } else {
        setState(() => _loading = false);
      }
    }
  }

  Future<void> _continueGuest() async {
    await DbService.setPref("guest_mode", "true");
    await DbService.setPref("onboarded", "true");
    if (mounted) Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const CharivaApp()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF4A1208), Color(0xFF8B3A1A), Color(0xFFE8A44A)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: SafeArea(
                child: Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(28),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 520),
                      child: FadeTransition(
                        opacity: _fade,
                        child: SlideTransition(
                          position: _slide,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(18),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.14),
                                  shape: BoxShape.circle,
                                  border: Border.all(color: const Color(0xFFF7DFA5), width: 3),
                                ),
                                child: const Text("\u{1FA94}", style: TextStyle(fontSize: 64)),
                              ),
                              const SizedBox(height: 20),
                              const Text("Namaste", style: TextStyle(color: Color(0xFFF7DFA5), fontSize: 22, fontWeight: FontWeight.w500)),
                              const SizedBox(height: 6),
                              const Text("CHARIVA", style: TextStyle(color: Colors.white, fontSize: 46, fontWeight: FontWeight.w900, letterSpacing: 4)),
                              const SizedBox(height: 8),
                              const Text("Traditional Story Characters", style: TextStyle(color: Colors.white70, fontSize: 16, letterSpacing: 1)),
                              const SizedBox(height: 28),
                              Container(
                                padding: const EdgeInsets.all(20),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(color: Colors.white24),
                                ),
                                child: const Column(
                                  children: [
                                    Text(
                                      "Discover timeless Indian legends and world folklore - from Krishna's wisdom to Tenali Rama's wit. Explore stories, save favorites, take quizzes, and celebrate cultural heritage.",
                                      textAlign: TextAlign.center,
                                      style: TextStyle(color: Colors.white, height: 1.7, fontSize: 15),
                                    ),
                                    SizedBox(height: 14),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                      children: [
                                        _Feat(icon: "\u{1F4D6}", label: "Stories"),
                                        _Feat(icon: "\u{2764}\u{FE0F}", label: "Favorites"),
                                        _Feat(icon: "\u{1F9E0}", label: "Quizzes"),
                                        _Feat(icon: "\u{1F516}", label: "Bookmarks"),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 30),
                              SizedBox(
                                width: double.infinity,
                                height: 54,
                                child: FilledButton(
                                  onPressed: _continueGuest,
                                  style: FilledButton.styleFrom(
                                    backgroundColor: const Color(0xFFF7DFA5),
                                    foregroundColor: const Color(0xFF5C1A0A),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                                  ),
                                  child: const Text("Continue as Guest", style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
                                ),
                              ),
                              const SizedBox(height: 12),
                              const Text("No login required - Works offline", style: TextStyle(color: Colors.white70)),
                              const SizedBox(height: 18),
                              const Text("Stories are the bridge of culture", style: TextStyle(color: Color(0xFFF7DFA5), fontSize: 14, fontStyle: FontStyle.italic)),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
    );
  }
}

class _Feat extends StatelessWidget {
  final String icon;
  final String label;
  const _Feat({required this.icon, required this.label});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(icon, style: const TextStyle(fontSize: 26)),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(color: Colors.white, fontSize: 12)),
      ],
    );
  }
}

