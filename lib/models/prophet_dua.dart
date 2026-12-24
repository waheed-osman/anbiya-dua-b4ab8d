class ProphetDua {
  final String id;
  final String prophetId;
  final String prophetName;
  final String title;
  final String text;
  final String source;
  final String explanation;
  bool isFavorite;

  ProphetDua({
    required this.id,
    required this.prophetId,
    required this.prophetName,
    required this.title,
    required this.text,
    required this.source,
    required this.explanation,
    this.isFavorite = false,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'prophetId': prophetId,
        'prophetName': prophetName,
        'title': title,
        'text': text,
        'source': source,
        'explanation': explanation,
        'isFavorite': isFavorite,
      };

  factory ProphetDua.fromJson(Map<String, dynamic> json) => ProphetDua(
        id: json['id'] as String,
        prophetId: json['prophetId'] as String,
        prophetName: json['prophetName'] as String,
        title: json['title'] as String,
        text: json['text'] as String,
        source: json['source'] as String,
        explanation: json['explanation'] as String,
        isFavorite: json['isFavorite'] as bool? ?? false,
      );
}

class ProphetInfo {
  final String id;
  final String name;
  final String title;
  final String quranicMention;
  final String description;
  final int duaCount;

  ProphetInfo({
    required this.id,
    required this.name,
    required this.title,
    required this.quranicMention,
    required this.description,
    required this.duaCount,
  });
}
