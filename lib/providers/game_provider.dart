import 'package:flutter/material.dart';
import '../database/db_helper.dart';

class GameProvider extends ChangeNotifier {
  final DBHelper _dbHelper = DBHelper();
  
  List<Map<String, dynamic>> _riddles = [];
  List<Map<String, dynamic>> _vocabulary = [];
  List<Map<String, dynamic>> _crosswords = [];
  
  int _currentRiddleIndex = 0;
  int _currentVocabIndex = 0;
  int _currentCrosswordIndex = 0;
  
  bool _isLoading = false;

  List<Map<String, dynamic>> get riddles => _riddles;
  List<Map<String, dynamic>> get vocabulary => _vocabulary;
  List<Map<String, dynamic>> get crosswords => _crosswords;
  
  int get currentRiddleIndex => _currentRiddleIndex;
  int get currentVocabIndex => _currentVocabIndex;
  int get currentCrosswordIndex => _currentCrosswordIndex;
  
  bool get isLoading => _isLoading;
  
  Map<String, dynamic>? get currentRiddle => _riddles.isNotEmpty ? _riddles[_currentRiddleIndex] : null;
  Map<String, dynamic>? get currentVocab => _vocabulary.isNotEmpty ? _vocabulary[_currentVocabIndex] : null;
  Map<String, dynamic>? get currentCrossword => _crosswords.isNotEmpty ? _crosswords[_currentCrosswordIndex] : null;

  Future<void> loadRiddlesByLevel(int level) async {
    _isLoading = true;
    notifyListeners();
    
    try {
      _riddles = await _dbHelper.getRiddlesByLevel(level);
      _currentRiddleIndex = 0;
    } catch (e) {
      print('Error loading riddles: $e');
    }
    
    _isLoading = false;
    notifyListeners();
  }

  Future<void> loadVocabularyByLevel(int level) async {
    _isLoading = true;
    notifyListeners();
    
    try {
      _vocabulary = await _dbHelper.getVocabularyByLevel(level);
      _currentVocabIndex = 0;
    } catch (e) {
      print('Error loading vocabulary: $e');
    }
    
    _isLoading = false;
    notifyListeners();
  }

  Future<void> loadCrosswordsByLevel(int level) async {
    _isLoading = true;
    notifyListeners();
    
    try {
      _crosswords = await _dbHelper.getCrosswordsByLevel(level);
      _currentCrosswordIndex = 0;
    } catch (e) {
      print('Error loading crosswords: $e');
    }
    
    _isLoading = false;
    notifyListeners();
  }

  bool checkRiddleAnswer(String answer) {
    if (currentRiddle == null) return false;
    return currentRiddle!['answer'].toString().toLowerCase().trim() == 
           answer.toLowerCase().trim();
  }

  bool checkVocabularyAnswer(String answer) {
    if (currentVocab == null) return false;
    return currentVocab!['correctAnswer'].toString().toLowerCase().trim() == 
           answer.toLowerCase().trim();
  }

  void nextRiddle() {
    if (_currentRiddleIndex < _riddles.length - 1) {
      _currentRiddleIndex++;
      notifyListeners();
    }
  }

  void nextVocabulary() {
    if (_currentVocabIndex < _vocabulary.length - 1) {
      _currentVocabIndex++;
      notifyListeners();
    }
  }

  void nextCrossword() {
    if (_currentCrosswordIndex < _crosswords.length - 1) {
      _currentCrosswordIndex++;
      notifyListeners();
    }
  }

  void resetRiddles() {
    _currentRiddleIndex = 0;
    notifyListeners();
  }

  void resetVocabulary() {
    _currentVocabIndex = 0;
    notifyListeners();
  }

  void resetCrosswords() {
    _currentCrosswordIndex = 0;
    notifyListeners();
  }

  String? getHint(String answer) {
    if (answer.isEmpty) return null;
    return answer[0] + '***';
  }
}
