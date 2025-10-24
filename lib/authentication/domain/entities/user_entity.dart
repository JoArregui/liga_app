import 'package:equatable/equatable.dart';

/// Entidad de Usuario - Modelo de dominio puro
class UserEntity extends Equatable {
  final String id;
  final String email;
  final String name;
  final String? phone;
  final String? photoUrl;
  final String role; // 'admin', 'player', 'coach', 'referee'
  final String? teamId;
  final DateTime createdAt;
  final DateTime? lastLoginAt;
  final bool isActive;
  final PlayerStats? playerStats;

  const UserEntity({
    required this.id,
    required this.email,
    required this.name,
    this.phone,
    this.photoUrl,
    required this.role,
    this.teamId,
    required this.createdAt,
    this.lastLoginAt,
    this.isActive = true,
    this.playerStats,
  });

  bool get isPlayer => role == 'player';
  bool get isAdmin => role == 'admin';
  bool get isCoach => role == 'coach';
  bool get isReferee => role == 'referee';
  bool get hasTeam => teamId != null && teamId!.isNotEmpty;

  UserEntity copyWith({
    String? id,
    String? email,
    String? name,
    String? phone,
    String? photoUrl,
    String? role,
    String? teamId,
    DateTime? createdAt,
    DateTime? lastLoginAt,
    bool? isActive,
    PlayerStats? playerStats,
  }) {
    return UserEntity(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      photoUrl: photoUrl ?? this.photoUrl,
      role: role ?? this.role,
      teamId: teamId ?? this.teamId,
      createdAt: createdAt ?? this.createdAt,
      lastLoginAt: lastLoginAt ?? this.lastLoginAt,
      isActive: isActive ?? this.isActive,
      playerStats: playerStats ?? this.playerStats,
    );
  }

  @override
  List<Object?> get props => [
        id,
        email,
        name,
        phone,
        photoUrl,
        role,
        teamId,
        createdAt,
        lastLoginAt,
        isActive,
        playerStats,
      ];
}

/// Estadísticas del jugador
class PlayerStats extends Equatable {
  final int matchesPlayed;
  final int goals;
  final int assists;
  final int yellowCards;
  final int redCards;
  final double rating;

  const PlayerStats({
    this.matchesPlayed = 0,
    this.goals = 0,
    this.assists = 0,
    this.yellowCards = 0,
    this.redCards = 0,
    this.rating = 0.0,
  });

  PlayerStats copyWith({
    int? matchesPlayed,
    int? goals,
    int? assists,
    int? yellowCards,
    int? redCards,
    double? rating,
  }) {
    return PlayerStats(
      matchesPlayed: matchesPlayed ?? this.matchesPlayed,
      goals: goals ?? this.goals,
      assists: assists ?? this.assists,
      yellowCards: yellowCards ?? this.yellowCards,
      redCards: redCards ?? this.redCards,
      rating: rating ?? this.rating,
    );
  }

  @override
  List<Object?> get props => [
        matchesPlayed,
        goals,
        assists,
        yellowCards,
        redCards,
        rating,
      ];
}