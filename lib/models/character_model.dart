class CharacterModel {
  CharacterModel({
    required this.id,
    required this.name,
    required this.description,
    this.personality = '',
    this.background = '',
    this.avatarEmoji = '✦',
  });

  final String id;
  String name;
  String description;
  String personality;
  String background;
  String avatarEmoji;
}
