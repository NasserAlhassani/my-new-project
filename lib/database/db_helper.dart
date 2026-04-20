import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'dart:convert';
import 'package:flutter/services.dart';

class DBHelper {
  static final DBHelper _instance = DBHelper._internal();
  static Database? _database;

  factory DBHelper() {
    return _instance;
  }

  DBHelper._internal();

  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final databasesPath = await getDatabasesPath();
    final path = join(databasesPath, 'lugz_al_arab.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    // Users table
    await db.execute('''
      CREATE TABLE users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        coins INTEGER DEFAULT 100,
        level INTEGER DEFAULT 1,
        totalScore INTEGER DEFAULT 0,
        createdAt TEXT NOT NULL,
        updatedAt TEXT NOT NULL
      )
    ''');

    // Riddles table
    await db.execute('''
      CREATE TABLE riddles (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        question TEXT NOT NULL,
        answer TEXT NOT NULL,
        difficulty TEXT DEFAULT 'easy',
        level INTEGER NOT NULL,
        createdAt TEXT NOT NULL,
        updatedAt TEXT NOT NULL
      )
    ''');

    // Vocabulary table
    await db.execute('''
      CREATE TABLE vocabulary (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        word TEXT NOT NULL,
        meaning TEXT NOT NULL,
        correctAnswer TEXT NOT NULL,
        wrongAnswers TEXT NOT NULL,
        level INTEGER NOT NULL,
        createdAt TEXT NOT NULL,
        updatedAt TEXT NOT NULL
      )
    ''');

    // Crosswords table
    await db.execute('''
      CREATE TABLE crosswords (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        grid TEXT NOT NULL,
        questions TEXT NOT NULL,
        answers TEXT NOT NULL,
        level INTEGER NOT NULL,
        createdAt TEXT NOT NULL,
        updatedAt TEXT NOT NULL
      )
    ''');

    // User progress table
    await db.execute('''
      CREATE TABLE user_progress (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        userId INTEGER NOT NULL,
        riddleId INTEGER,
        vocabularyId INTEGER,
        crosswordId INTEGER,
        completed BOOLEAN DEFAULT 0,
        createdAt TEXT NOT NULL,
        FOREIGN KEY(userId) REFERENCES users(id)
      )
    ''');

    // Daily rewards table
    await db.execute('''
      CREATE TABLE daily_rewards (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        userId INTEGER NOT NULL,
        coinsAwarded INTEGER DEFAULT 50,
        claimed BOOLEAN DEFAULT 0,
        claimedDate TEXT,
        createdAt TEXT NOT NULL,
        FOREIGN KEY(userId) REFERENCES users(id)
      )
    ''');

    // Daily riddles table
    await db.execute('''
      CREATE TABLE daily_riddles (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        userId INTEGER NOT NULL,
        riddleId INTEGER NOT NULL,
        completed BOOLEAN DEFAULT 0,
        completedDate TEXT,
        createdAt TEXT NOT NULL,
        FOREIGN KEY(userId) REFERENCES users(id),
        FOREIGN KEY(riddleId) REFERENCES riddles(id)
      )
    ''');

    // Seed initial data
    await _seedData(db);
  }

  Future<void> _seedData(Database db) async {
    try {
      // Load riddles from JSON
      final riddlesJson = await rootBundle.loadString('assets/data/riddles.json');
      final riddlesList = jsonDecode(riddlesJson) as List;
      
      for (var riddle in riddlesList) {
        await db.insert('riddles', {
          'question': riddle['question'],
          'answer': riddle['answer'],
          'difficulty': riddle['difficulty'] ?? 'easy',
          'level': riddle['level'] ?? 1,
          'createdAt': DateTime.now().toIso8601String(),
          'updatedAt': DateTime.now().toIso8601String(),
        });
      }

      // Load vocabulary from JSON
      final vocabJson = await rootBundle.loadString('assets/data/vocabulary.json');
      final vocabList = jsonDecode(vocabJson) as List;
      
      for (var vocab in vocabList) {
        await db.insert('vocabulary', {
          'word': vocab['word'],
          'meaning': vocab['meaning'],
          'correctAnswer': vocab['correctAnswer'],
          'wrongAnswers': jsonEncode(vocab['wrongAnswers']),
          'level': vocab['level'] ?? 1,
          'createdAt': DateTime.now().toIso8601String(),
          'updatedAt': DateTime.now().toIso8601String(),
        });
      }

      // Load crosswords from JSON
      final crosswordsJson = await rootBundle.loadString('assets/data/crosswords.json');
      final crosswordsList = jsonDecode(crosswordsJson) as List;
      
      for (var crossword in crosswordsList) {
        await db.insert('crosswords', {
          'title': crossword['title'],
          'grid': jsonEncode(crossword['grid']),
          'questions': jsonEncode(crossword['questions']),
          'answers': jsonEncode(crossword['answers']),
          'level': crossword['level'] ?? 1,
          'createdAt': DateTime.now().toIso8601String(),
          'updatedAt': DateTime.now().toIso8601String(),
        });
      }

      // Create default user
      await db.insert('users', {
        'name': 'لاعب',
        'coins': 100,
        'level': 1,
        'totalScore': 0,
        'createdAt': DateTime.now().toIso8601String(),
        'updatedAt': DateTime.now().toIso8601String(),
      });
    } catch (e) {
      print('Error seeding data: $e');
    }
  }

  // User operations
  Future<Map<String, dynamic>?> getUser(int id) async {
    final db = await database;
    final result = await db.query('users', where: 'id = ?', whereArgs: [id]);
    return result.isNotEmpty ? result.first : null;
  }

  Future<void> updateUser(int id, Map<String, dynamic> data) async {
    final db = await database;
    data['updatedAt'] = DateTime.now().toIso8601String();
    await db.update('users', data, where: 'id = ?', whereArgs: [id]);
  }

  // Riddles operations
  Future<List<Map<String, dynamic>>> getRiddlesByLevel(int level) async {
    final db = await database;
    return await db.query('riddles', where: 'level = ?', whereArgs: [level]);
  }

  Future<Map<String, dynamic>?> getRiddleById(int id) async {
    final db = await database;
    final result = await db.query('riddles', where: 'id = ?', whereArgs: [id]);
    return result.isNotEmpty ? result.first : null;
  }

  // Vocabulary operations
  Future<List<Map<String, dynamic>>> getVocabularyByLevel(int level) async {
    final db = await database;
    return await db.query('vocabulary', where: 'level = ?', whereArgs: [level]);
  }

  // Crosswords operations
  Future<List<Map<String, dynamic>>> getCrosswordsByLevel(int level) async {
    final db = await database;
    return await db.query('crosswords', where: 'level = ?', whereArgs: [level]);
  }

  // Progress operations
  Future<void> saveProgress(int userId, int? riddleId, int? vocabularyId, int? crosswordId) async {
    final db = await database;
    await db.insert('user_progress', {
      'userId': userId,
      'riddleId': riddleId,
      'vocabularyId': vocabularyId,
      'crosswordId': crosswordId,
      'completed': 1,
      'createdAt': DateTime.now().toIso8601String(),
    });
  }

  // Coins operations
  Future<void> addCoins(int userId, int coins) async {
    final db = await database;
    final user = await getUser(userId);
    if (user != null) {
      await updateUser(userId, {'coins': (user['coins'] as int) + coins});
    }
  }

  Future<bool> deductCoins(int userId, int coins) async {
    final db = await database;
    final user = await getUser(userId);
    if (user != null && (user['coins'] as int) >= coins) {
      await updateUser(userId, {'coins': (user['coins'] as int) - coins});
      return true;
    }
    return false;
  }

  // Daily reward operations
  Future<Map<String, dynamic>?> getDailyRewardForToday(int userId) async {
    final db = await database;
    final today = DateTime.now().toString().split(' ')[0];
    final result = await db.query(
      'daily_rewards',
      where: 'userId = ? AND date(claimedDate) = ?',
      whereArgs: [userId, today],
    );
    return result.isNotEmpty ? result.first : null;
  }

  Future<bool> claimDailyReward(int userId) async {
    final reward = await getDailyRewardForToday(userId);
    if (reward != null && reward['claimed'] == 1) {
      return false;
    }

    final db = await database;
    if (reward == null) {
      await db.insert('daily_rewards', {
        'userId': userId,
        'coinsAwarded': 50,
        'claimed': 1,
        'claimedDate': DateTime.now().toIso8601String(),
        'createdAt': DateTime.now().toIso8601String(),
      });
    } else {
      await db.update(
        'daily_rewards',
        {'claimed': 1, 'claimedDate': DateTime.now().toIso8601String()},
        where: 'id = ?',
        whereArgs: [reward['id']],
      );
    }

    await addCoins(userId, 50);
    return true;
  }

  Future<void> close() async {
    final db = await database;
    await db.close();
  }
}
