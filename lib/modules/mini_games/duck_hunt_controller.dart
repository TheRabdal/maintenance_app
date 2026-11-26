import 'dart:async';
import 'dart:math';

import 'package:material_ui/material_ui.dart';

class DuckHuntController extends ChangeNotifier {
  static const int gameDuration = 30;

  final Random _random = Random();
  Timer? _timer;

  int _score = 0;
  int _timeLeft = gameDuration;
  int _highScore = 0;
  bool _isPlaying = false;
  double _duckX = 0.5;
  double _duckY = 0.5;

  int get score => _score;
  int get timeLeft => _timeLeft;
  int get highScore => _highScore;
  bool get isPlaying => _isPlaying;
  double get duckX => _duckX;
  double get duckY => _duckY;

  void startGame() {
    _timer?.cancel();
    _score = 0;
    _timeLeft = gameDuration;
    _isPlaying = true;
    _moveDuck();
    notifyListeners();

    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_timeLeft > 0) {
        _timeLeft--;
        _moveDuck();
        notifyListeners();
      } else {
        _endGame();
      }
    });
  }

  void tapDuck() {
    if (!_isPlaying) return;
    _score++;
    _moveDuck();
    notifyListeners();
  }

  void _moveDuck() {
    _duckX = _random.nextDouble() * 0.75 + 0.125;
    _duckY = _random.nextDouble() * 0.6 + 0.2;
  }

  void _endGame() {
    _timer?.cancel();
    _isPlaying = false;
    if (_score > _highScore) {
      _highScore = _score;
    }
    notifyListeners();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
