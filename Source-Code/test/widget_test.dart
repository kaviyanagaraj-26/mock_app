import "package:flutter_test/flutter_test.dart";
import "package:chariva/models/character.dart";
import "package:chariva/data/character_data.dart";

void main() {
  test("Character data loads", () {
    expect(CharacterData.all.isNotEmpty, true);
    expect(CharacterData.all.first.name.isNotEmpty, true);
    expect(CharacterData.categories.contains("All"), true);
  });
}
