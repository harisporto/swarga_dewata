class UserModel {
  final String id;
  final String fullName;
  final String email;
  final String? photoUrl;
  final DateTime createdAt;
  final int totalQuizPlayed;
  final int bestScore;
  final List<String> completedQuizIds;

  const UserModel({
    required this.id,
    required this.fullName,
    required this.email,
    this.photoUrl,
    required this.createdAt,
    this.totalQuizPlayed = 0,
    this.bestScore = 0,
    this.completedQuizIds = const [],
  });

  UserModel copyWith({
    String? id,
    String? fullName,
    String? email,
    String? photoUrl,
    DateTime? createdAt,
    int? totalQuizPlayed,
    int? bestScore,
    List<String>? completedQuizIds,
  }) {
    return UserModel(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      photoUrl: photoUrl ?? this.photoUrl,
      createdAt: createdAt ?? this.createdAt,
      totalQuizPlayed: totalQuizPlayed ?? this.totalQuizPlayed,
      bestScore: bestScore ?? this.bestScore,
      completedQuizIds: completedQuizIds ?? this.completedQuizIds,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'full_name': fullName,
      'email': email,
      'photo_url': photoUrl,
      'created_at': createdAt.toIso8601String(),
      'total_quiz_played': totalQuizPlayed,
      'best_score': bestScore,
      'completed_quiz_ids': completedQuizIds,
    };
  }

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      fullName: json['full_name'],
      email: json['email'],
      photoUrl: json['photo_url'],
      createdAt: DateTime.parse(json['created_at']),
      totalQuizPlayed: json['total_quiz_played'] ?? 0,
      bestScore: json['best_score'] ?? 0,
      completedQuizIds: List<String>.from(json['completed_quiz_ids'] ?? []),
    );
  }

  String get initials {
    final parts = fullName.split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return fullName.isNotEmpty ? fullName[0].toUpperCase() : 'U';
  }
}