/// Unified model for a game round (for tomorrow's rounds from cloud)
class GameRound {
  final String title;
  final Map<String, dynamic> parameters;
  final double scoreChange;

  GameRound({
    required this.title,
    required this.parameters,
    required this.scoreChange,
  });

  factory GameRound.fromJson(Map<String, dynamic> json) {
    return GameRound(
      title: json['title'] ?? '',
      parameters: Map<String, dynamic>.from(json['parameters'] ?? {}),
      scoreChange: (json['score_change'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
    'title': title,
    'parameters': parameters,
    'score_change': scoreChange,
  };
}
