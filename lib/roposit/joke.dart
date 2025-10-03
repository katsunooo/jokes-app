class Joke {
  final bool error;
  final String category;
  final String type;
  final String joke;
  final Map<String, bool> flags;
  final int id;
  final bool safe;
  final String lang;

  Joke({
    required this.error,
    required this.category,
    required this.type,
    required this.joke,
    required this.flags,
    required this.id,
    required this.safe,
    required this.lang,
  });

  factory Joke.fromJson(Map<String, dynamic> json) {
    return Joke(
      error: json['error'],
      category: json['category'],
      type: json['type'],
      joke: json['joke'],
      flags: Map<String, bool>.from(json['flags']),
      id: json['id'],
      safe: json['safe'],
      lang: json['lang'],
    );
  }
}