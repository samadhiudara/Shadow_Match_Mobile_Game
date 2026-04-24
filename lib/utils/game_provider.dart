import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/shape_model.dart';
import 'game_data.dart';

class GameProvider extends ChangeNotifier {
  GameState _state = GameState();
  bool _isAnswerSelected = false;
  ShapeType? _selectedAnswer;
  bool _showResult = false;
  bool _isCorrect = false;
  int _streak = 0;
  int _timeRemaining = 30;
  bool _hintUsed = false;

  GameState get state => _state;
  bool get isAnswerSelected => _isAnswerSelected;
  ShapeType? get selectedAnswer => _selectedAnswer;
  bool get showResult => _showResult;
  bool get isCorrect => _isCorrect;
  int get streak => _streak;
  int get timeRemaining => _timeRemaining;
  bool get hintUsed => _hintUsed;

  PuzzleLevel get currentLevel => GameData.levels[_state.currentLevel % GameData.levels.length];
  int get totalLevels => GameData.levels.length;

  GameProvider() { _loadSavedData(); }

  Future<void> _loadSavedData() async {
    final prefs = await SharedPreferences.getInstance();
    _state = GameState(
      currentLevel: prefs.getInt('currentLevel') ?? 0,
      score: prefs.getInt('score') ?? 0,
      lives: prefs.getInt('lives') ?? 3,
      hintsRemaining: prefs.getInt('hints') ?? 3,
      highScore: prefs.getInt('highScore') ?? 0,
      totalStars: prefs.getInt('totalStars') ?? 0,
    );
    notifyListeners();
  }

  Future<void> _saveData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('currentLevel', _state.currentLevel);
    await prefs.setInt('score', _state.score);
    await prefs.setInt('lives', _state.lives);
    await prefs.setInt('hints', _state.hintsRemaining);
    await prefs.setInt('highScore', _state.highScore);
    await prefs.setInt('totalStars', _state.totalStars);
  }

  void selectAnswer(ShapeType shape) {
    if (_isAnswerSelected) return;
    _selectedAnswer = shape;
    _isAnswerSelected = true;
    _isCorrect = shape == currentLevel.correctShape;
    if (_isCorrect) {
      _streak++;
      int points = _calculatePoints();
      _state = _state.copyWith(score: _state.score + points);
      final completed = List<bool>.from(_state.levelsCompleted);
      completed[_state.currentLevel % GameData.levels.length] = true;
      _state = _state.copyWith(levelsCompleted: completed);
      if (_state.score > _state.highScore) {
        _state = _state.copyWith(highScore: _state.score);
      }
    } else {
      _streak = 0;
      if (_state.lives > 0) _state = _state.copyWith(lives: _state.lives - 1);
    }
    _showResult = true;
    _saveData();
    notifyListeners();
  }

  int _calculatePoints() {
    int base = 100;
    if (currentLevel.difficulty == Difficulty.medium) base = 150;
    if (currentLevel.difficulty == Difficulty.hard) base = 200;
    if (_hintUsed) base = (base * 0.5).round();
    if (_streak > 3) base = (base * 1.5).round();
    return base;
  }

  void nextLevel() {
    _isAnswerSelected = false;
    _selectedAnswer = null;
    _showResult = false;
    _hintUsed = false;
    _timeRemaining = 30;
    if (_isCorrect) _state = _state.copyWith(currentLevel: _state.currentLevel + 1);
    notifyListeners();
  }

  void useHint() {
    if (_state.hintsRemaining > 0 && !_hintUsed) {
      _hintUsed = true;
      _state = _state.copyWith(hintsRemaining: _state.hintsRemaining - 1);
      notifyListeners();
    }
  }

  void restartGame() {
    _state = GameState(highScore: _state.highScore);
    _isAnswerSelected = false;
    _selectedAnswer = null;
    _showResult = false;
    _streak = 0;
    _hintUsed = false;
    _saveData();
    notifyListeners();
  }

  void resetForNewGame() {
    _state = _state.copyWith(lives: 3, score: 0, currentLevel: 0);
    _isAnswerSelected = false;
    _selectedAnswer = null;
    _showResult = false;
    _streak = 0;
    _hintUsed = false;
    notifyListeners();
  }
}