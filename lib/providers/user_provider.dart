import 'package:flutter/material.dart';
import '../database/db_helper.dart';

class UserProvider extends ChangeNotifier {
  final DBHelper _dbHelper = DBHelper();
  Map<String, dynamic>? _user;
  bool _isLoading = true;

  Map<String, dynamic>? get user => _user;
  bool get isLoading => _isLoading;
  int get coins => _user?['coins'] ?? 0;
  int get level => _user?['level'] ?? 1;
  String get name => _user?['name'] ?? 'لاعب';

  Future<void> initUser() async {
    _isLoading = true;
    notifyListeners();
    
    try {
      _user = await _dbHelper.getUser(1);
      if (_user == null) {
        // Create default user if doesn't exist
        final db = await _dbHelper.database;
        await db.insert('users', {
          'name': 'لاعب',
          'coins': 100,
          'level': 1,
          'totalScore': 0,
          'createdAt': DateTime.now().toIso8601String(),
          'updatedAt': DateTime.now().toIso8601String(),
        });
        _user = await _dbHelper.getUser(1);
      }
    } catch (e) {
      print('Error initializing user: $e');
    }
    
    _isLoading = false;
    notifyListeners();
  }

  Future<void> updateUserName(String name) async {
    await _dbHelper.updateUser(1, {'name': name});
    _user?['name'] = name;
    notifyListeners();
  }

  Future<void> addCoins(int amount) async {
    await _dbHelper.addCoins(1, amount);
    _user?['coins'] = (_user?['coins'] ?? 0) + amount;
    notifyListeners();
  }

  Future<bool> deductCoins(int amount) async {
    final success = await _dbHelper.deductCoins(1, amount);
    if (success) {
      _user?['coins'] = (_user?['coins'] ?? 0) - amount;
      notifyListeners();
    }
    return success;
  }

  Future<void> updateLevel(int newLevel) async {
    await _dbHelper.updateUser(1, {'level': newLevel});
    _user?['level'] = newLevel;
    notifyListeners();
  }

  Future<void> claimDailyReward() async {
    final success = await _dbHelper.claimDailyReward(1);
    if (success) {
      _user?['coins'] = (_user?['coins'] ?? 0) + 50;
      notifyListeners();
    }
  }

  Future<bool> canClaimDailyReward() async {
    final reward = await _dbHelper.getDailyRewardForToday(1);
    return reward == null || reward['claimed'] == 0;
  }
}
