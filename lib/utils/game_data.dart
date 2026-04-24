import 'package:flutter/material.dart';
import '../models/shape_model.dart';

class GameData {
  static const Map<ShapeType, ShapeData> shapes = {
    ShapeType.cube: ShapeData(type: ShapeType.cube, name: 'Cube', emoji: '⬛', color: Color(0xFF6C63FF)),
    ShapeType.sphere: ShapeData(type: ShapeType.sphere, name: 'Sphere', emoji: '⚫', color: Color(0xFFFF6B6B)),
    ShapeType.pyramid: ShapeData(type: ShapeType.pyramid, name: 'Pyramid', emoji: '🔺', color: Color(0xFFFFD93D)),
    ShapeType.cylinder: ShapeData(type: ShapeType.cylinder, name: 'Cylinder', emoji: '🥫', color: Color(0xFF6BCB77)),
    ShapeType.star: ShapeData(type: ShapeType.star, name: 'Star', emoji: '⭐', color: Color(0xFFFFD93D)),
    ShapeType.heart: ShapeData(type: ShapeType.heart, name: 'Heart', emoji: '❤️', color: Color(0xFFFF6B6B)),
    ShapeType.diamond: ShapeData(type: ShapeType.diamond, name: 'Diamond', emoji: '💎', color: Color(0xFF4ECDC4)),
    ShapeType.cross: ShapeData(type: ShapeType.cross, name: 'Cross', emoji: '✚', color: Color(0xFFFF6B6B)),
    ShapeType.arrow: ShapeData(type: ShapeType.arrow, name: 'Arrow', emoji: '➡️', color: Color(0xFF6C63FF)),
    ShapeType.moon: ShapeData(type: ShapeType.moon, name: 'Moon', emoji: '🌙', color: Color(0xFFFFD93D)),
    ShapeType.hexagon: ShapeData(type: ShapeType.hexagon, name: 'Hexagon', emoji: '⬡', color: Color(0xFF6BCB77)),
    ShapeType.triangle: ShapeData(type: ShapeType.triangle, name: 'Triangle', emoji: '🔻', color: Color(0xFF4ECDC4)),
  };

  static const List<PuzzleLevel> levels = [
    // EASY
    PuzzleLevel(levelNumber: 1, difficulty: Difficulty.easy, correctShape: ShapeType.cube,
        options: [ShapeType.cube, ShapeType.sphere, ShapeType.pyramid], rotationAngle: 0, hint: 'It has 4 equal sides'),
    PuzzleLevel(levelNumber: 2, difficulty: Difficulty.easy, correctShape: ShapeType.sphere,
        options: [ShapeType.sphere, ShapeType.cube, ShapeType.cylinder], rotationAngle: 0, hint: 'It is perfectly round'),
    PuzzleLevel(levelNumber: 3, difficulty: Difficulty.easy, correctShape: ShapeType.pyramid,
        options: [ShapeType.pyramid, ShapeType.triangle, ShapeType.cube], rotationAngle: 0, hint: 'It has a point on top'),
    PuzzleLevel(levelNumber: 4, difficulty: Difficulty.easy, correctShape: ShapeType.star,
        options: [ShapeType.star, ShapeType.moon, ShapeType.diamond], rotationAngle: 15, hint: 'It shines in the night sky'),
    PuzzleLevel(levelNumber: 5, difficulty: Difficulty.easy, correctShape: ShapeType.heart,
        options: [ShapeType.heart, ShapeType.sphere, ShapeType.moon], rotationAngle: 0, hint: 'Symbol of love'),
    PuzzleLevel(levelNumber: 6, difficulty: Difficulty.easy, correctShape: ShapeType.triangle,
        options: [ShapeType.triangle, ShapeType.pyramid, ShapeType.arrow], rotationAngle: 0, hint: 'It has 3 sides'),
    PuzzleLevel(levelNumber: 7, difficulty: Difficulty.easy, correctShape: ShapeType.cylinder,
        options: [ShapeType.cylinder, ShapeType.cube, ShapeType.sphere], rotationAngle: 30, hint: 'Like a can of soda'),
    PuzzleLevel(levelNumber: 8, difficulty: Difficulty.easy, correctShape: ShapeType.diamond,
        options: [ShapeType.diamond, ShapeType.star, ShapeType.hexagon], rotationAngle: 0, hint: 'Very precious gem shape'),
    // MEDIUM
    PuzzleLevel(levelNumber: 9, difficulty: Difficulty.medium, correctShape: ShapeType.moon,
        options: [ShapeType.moon, ShapeType.heart, ShapeType.star, ShapeType.sphere], rotationAngle: 45, hint: 'Appears at night'),
    PuzzleLevel(levelNumber: 10, difficulty: Difficulty.medium, correctShape: ShapeType.hexagon,
        options: [ShapeType.hexagon, ShapeType.star, ShapeType.diamond, ShapeType.cube], rotationAngle: 30, hint: 'Honeycombs are made of this'),
    PuzzleLevel(levelNumber: 11, difficulty: Difficulty.medium, correctShape: ShapeType.cross,
        options: [ShapeType.cross, ShapeType.star, ShapeType.arrow, ShapeType.diamond], rotationAngle: 45, hint: 'Plus sign shape'),
    PuzzleLevel(levelNumber: 12, difficulty: Difficulty.medium, correctShape: ShapeType.arrow,
        options: [ShapeType.arrow, ShapeType.triangle, ShapeType.cross, ShapeType.hexagon], rotationAngle: 0, hint: 'Points the way'),
    PuzzleLevel(levelNumber: 13, difficulty: Difficulty.medium, correctShape: ShapeType.cube,
        options: [ShapeType.cube, ShapeType.hexagon, ShapeType.diamond, ShapeType.cross], rotationAngle: 45, hint: 'A box shape from the side'),
    PuzzleLevel(levelNumber: 14, difficulty: Difficulty.medium, correctShape: ShapeType.star,
        options: [ShapeType.star, ShapeType.hexagon, ShapeType.cross, ShapeType.moon], rotationAngle: 60, hint: 'Has 5 points'),
    PuzzleLevel(levelNumber: 15, difficulty: Difficulty.medium, correctShape: ShapeType.pyramid,
        options: [ShapeType.pyramid, ShapeType.triangle, ShapeType.arrow, ShapeType.diamond], rotationAngle: 20, hint: 'Ancient Egyptian wonder'),
    PuzzleLevel(levelNumber: 16, difficulty: Difficulty.medium, correctShape: ShapeType.heart,
        options: [ShapeType.heart, ShapeType.moon, ShapeType.sphere, ShapeType.hexagon], rotationAngle: 10, hint: 'Valentine shape'),
    // HARD
    PuzzleLevel(levelNumber: 17, difficulty: Difficulty.hard, correctShape: ShapeType.cylinder,
        options: [ShapeType.cylinder, ShapeType.cube, ShapeType.sphere, ShapeType.hexagon], rotationAngle: 60, hint: 'Circle from above'),
    PuzzleLevel(levelNumber: 18, difficulty: Difficulty.hard, correctShape: ShapeType.moon,
        options: [ShapeType.moon, ShapeType.star, ShapeType.sphere, ShapeType.heart], rotationAngle: 90, hint: 'Crescent shape'),
    PuzzleLevel(levelNumber: 19, difficulty: Difficulty.hard, correctShape: ShapeType.hexagon,
        options: [ShapeType.hexagon, ShapeType.cube, ShapeType.diamond, ShapeType.star], rotationAngle: 15, hint: 'Six sided polygon'),
    PuzzleLevel(levelNumber: 20, difficulty: Difficulty.hard, correctShape: ShapeType.diamond,
        options: [ShapeType.diamond, ShapeType.hexagon, ShapeType.star, ShapeType.arrow], rotationAngle: 75, hint: 'Tilted square shape'),
  ];
}