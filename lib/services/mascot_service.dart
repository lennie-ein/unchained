import 'dart:math';

class MascotService {
  static const String diceBearApiUrl = 'https://api.dicebear.com/7.x';

  static const List<String> avatarStyles = [
    'adventurer',
    'adventurer-neutral',
    'avataaars',
    'avataaars-neutral',
    'big-ears',
    'big-ears-neutral',
    'big-smile',
    'bottts',
    'bottts-neutral',
    'croodles',
    'croodles-neutral',
    'fun-emoji',
    'icons',
    'identicon',
    'initials',
    'lorelei',
    'lorelei-neutral',
    'micah',
    'miniavs',
    'notionists',
    'notionists-neutral',
    'open-peeps',
    'personas',
    'pixel-art',
    'pixel-art-neutral',
  ];

  String generateMascotUrl({String? seed, String? style}) {
    final random = Random();
    final selectedStyle = style ?? avatarStyles[random.nextInt(avatarStyles.length)];
    final selectedSeed = seed ?? DateTime.now().millisecondsSinceEpoch.toString();

    return '$diceBearApiUrl/$selectedStyle/svg?seed=$selectedSeed&backgroundColor=transparent&size=200';
  }

  String generateRandomMascot() {
    final random = Random();
    final seed = random.nextInt(1000000).toString();
    return generateMascotUrl(seed: seed);
  }

  String getMascotUrlWithStyle(String style) {
    final random = Random();
    final seed = random.nextInt(1000000).toString();
    return generateMascotUrl(seed: seed, style: style);
  }

  List<String> generateMultipleMascots(int count) {
    return List.generate(count, (index) => generateRandomMascot());
  }
}
