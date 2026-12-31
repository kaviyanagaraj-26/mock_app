import "package:flutter/material.dart";
import "screens/home_screen.dart";
import "screens/explore_screen.dart";
import "screens/favorites_screen.dart";
import "screens/quiz_screen.dart";
import "screens/profile_screen.dart";

class CharivaApp extends StatefulWidget {
  const CharivaApp({super.key});
  @override
  State<CharivaApp> createState() => _CharivaAppState();
}

class _CharivaAppState extends State<CharivaApp> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(onExplore: () => setState(() => _index = 1), onFavorites: () => setState(() => _index = 2), onQuiz: () => setState(() => _index = 3)),
      const ExploreScreen(),
      const FavoritesScreen(),
      const QuizScreen(),
      const ProfileScreen(),
    ];
    return Scaffold(
      body: IndexedStack(index: _index, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: "Home"),
          NavigationDestination(icon: Icon(Icons.explore_outlined), selectedIcon: Icon(Icons.explore), label: "Explore"),
          NavigationDestination(icon: Icon(Icons.favorite_border), selectedIcon: Icon(Icons.favorite), label: "Saved"),
          NavigationDestination(icon: Icon(Icons.quiz_outlined), selectedIcon: Icon(Icons.quiz), label: "Quiz"),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
