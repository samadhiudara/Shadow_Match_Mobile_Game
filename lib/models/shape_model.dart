import 'package:flutter/material.dart';

enum ShapeType {
  cube, sphere, pyramid, cylinder, star, heart,
  diamond, cross, arrow, moon, hexagon, triangle,
}

enum Difficulty { easy, medium, hard }

class ShapeData {
  final ShapeType type;
  final String name;
  final String emoji;
  final Color color;
  const ShapeData({required this.type, required this.name, required this.emoji, required this.color});
}

class PuzzleLevel {
  final int levelNumber;
  final Difficulty difficulty;
  final ShapeType correctShape;
  final List<ShapeType> options;
  final double rotationAngle;
  final String hint;
  const PuzzleLevel({
    required this.levelNumber, required this.difficulty, required this.correctShape,
    required this.options, required this.rotationAngle, required this.hint,
  });
}

class GameState {
  int currentLevel;
  int score;
  int lives;
  int hintsRemaining;
  List<bool> levelsCompleted;
  int highScore;
  int totalStars;

  GameState({
    this.currentLevel = 0, this.score = 0, this.lives = 3,
    this.hintsRemaining = 3, List<bool>? levelsCompleted, this.highScore = 0, this.totalStars = 0,
  }) : levelsCompleted = levelsCompleted ?? List.filled(50, false);

  GameState copyWith({int? currentLevel, int? score, int? lives, int? hintsRemaining,
    List<bool>? levelsCompleted, int? highScore, int? totalStars}) {
    return GameState(
      currentLevel: currentLevel ?? this.currentLevel, score: score ?? this.score,
      lives: lives ?? this.lives, hintsRemaining: hintsRemaining ?? this.hintsRemaining,
      levelsCompleted: levelsCompleted ?? List.from(this.levelsCompleted),
      highScore: highScore ?? this.highScore, totalStars: totalStars ?? this.totalStars,
    );
  }
}