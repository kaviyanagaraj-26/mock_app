class StoryCharacter {
  final String id;
  final String name;
  final String origin;
  final String era;
  final String category;
  final String tagline;
  final String description;
  final String traits;
  final String imageEmoji;
  final List<String> stories;

  const StoryCharacter({
    required this.id,
    required this.name,
    required this.origin,
    required this.era,
    required this.category,
    required this.tagline,
    required this.description,
    required this.traits,
    required this.imageEmoji,
    required this.stories,
  });
}
