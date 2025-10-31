class Decision {
  final String id;
  final String title;
  final String description;
  final int peace;
  final int joy;
  final int clarity;
  final int complexity;
  final int intuitionScore;
  final List<String> tags;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String status; // evaluating, completed, archived

  Decision({
    required this.id,
    required this.title,
    required this.description,
    required this.peace,
    required this.joy,
    required this.clarity,
    required this.complexity,
    required this.intuitionScore,
    required this.tags,
    required this.createdAt,
    required this.updatedAt,
    this.status = 'evaluating',
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'peace': peace,
      'joy': joy,
      'clarity': clarity,
      'complexity': complexity,
      'intuitionScore': intuitionScore,
      'tags': tags,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'status': status,
    };
  }

  factory Decision.fromJson(Map<String, dynamic> json) {
    return Decision(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      peace: json['peace'],
      joy: json['joy'],
      clarity: json['clarity'],
      complexity: json['complexity'],
      intuitionScore: json['intuitionScore'],
      tags: List<String>.from(json['tags']),
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
      status: json['status'] ?? 'evaluating',
    );
  }

  double get overallScore => (peace + joy + clarity) / 3.0;
  
  bool get isAligned {
    final emotionalScore = overallScore;
    final simplicityScore = 100 - complexity;
    final total = (emotionalScore + simplicityScore + intuitionScore) / 3;
    return total >= 70;
  }
}
