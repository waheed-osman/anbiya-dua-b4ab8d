class ProphetDua {
  final String id;
  final String prophetId;
  final String prophetName;
  final String title;
  final String text;
  final String source;
  final String explanation;
  final String category; // 'الكل', 'من القرآن', 'جوامع الدعاء', 'الاستغفار والتوبة', 'تفريج الكرب', 'الثبات وحسن الخاتمة', 'أذكار اليوم والليلة'
  bool isFavorite;

  ProphetDua({
    required this.id,
    required this.prophetId,
    required this.prophetName,
    required this.title,
    required this.text,
    required this.source,
    required this.explanation,
    required this.category,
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
        'category': category,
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
        category: json['category'] as String? ?? 'من القرآن',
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
