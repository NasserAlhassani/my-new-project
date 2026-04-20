import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../providers/game_provider.dart';
import '../providers/user_provider.dart';

class VocabularyScreen extends StatefulWidget {
  const VocabularyScreen({Key? key}) : super(key: key);

  @override
  State<VocabularyScreen> createState() => _VocabularyScreenState();
}

class _VocabularyScreenState extends State<VocabularyScreen> {
  int? _selectedAnswer;
  String _message = '';
  Color _messageColor = Colors.transparent;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final userProvider = context.read<UserProvider>();
      context.read<GameProvider>().loadVocabularyByLevel(userProvider.level);
    });
  }

  void _checkAnswer() {
    final gameProvider = context.read<GameProvider>();
    final userProvider = context.read<UserProvider>();
    
    if (_selectedAnswer == null) {
      _showMessage('الرجاء اختيار إجابة', Colors.orange);
      return;
    }

    final vocab = gameProvider.currentVocab;
    final answers = (vocab!['wrongAnswers'] as String).split(',');
    final selectedText = _selectedAnswer == 0 ? vocab['correctAnswer'] : answers[_selectedAnswer! - 1];

    if (selectedText == vocab['correctAnswer']) {
      _showMessage('ممتاز! الإجابة صحيحة! 🎉', Colors.green);
      userProvider.addCoins(5);
      
      Future.delayed(const Duration(seconds: 2), () {
        setState(() => _selectedAnswer = null);
        gameProvider.nextVocabulary();
      });
    } else {
      _showMessage('الإجابة غير صحيحة، حاول مرة أخرى', Colors.red);
    }
  }

  void _showMessage(String message, Color color) {
    setState(() {
      _message = message;
      _messageColor = color;
    });
    
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          _messageColor = Colors.transparent;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('المفردات'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Consumer2<GameProvider, UserProvider>(
        builder: (context, gameProvider, userProvider, _) {
          if (gameProvider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (gameProvider.vocabulary.isEmpty) {
            return Center(
              child: Text(
                'لا توجد مفردات متاحة',
                style: GoogleFonts.cairo(fontSize: 16),
                textDirection: TextDirection.rtl,
              ),
            );
          }

          if (gameProvider.currentVocabIndex >= gameProvider.vocabulary.length) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'مبروك! 🎉',
                    style: GoogleFonts.cairo(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                    textDirection: TextDirection.rtl,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'لقد أكملت جميع المفردات في هذا المستوى',
                    style: GoogleFonts.cairo(fontSize: 16),
                    textDirection: TextDirection.rtl,
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('العودة للرئيسية'),
                  ),
                ],
              ),
            );
          }

          final vocab = gameProvider.currentVocab;
          final answers = (vocab!['wrongAnswers'] as String).split(',');
          final allAnswers = [vocab['correctAnswer'], ...answers];
          allAnswers.shuffle();

          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Progress
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    textDirection: TextDirection.rtl,
                    children: [
                      Text(
                        'المستوى ${userProvider.level}',
                        style: GoogleFonts.cairo(fontSize: 14, color: Colors.grey),
                        textDirection: TextDirection.rtl,
                      ),
                      Text(
                        '${gameProvider.currentVocabIndex + 1}/${gameProvider.vocabulary.length}',
                        style: GoogleFonts.cairo(fontSize: 14, color: Colors.grey),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: (gameProvider.currentVocabIndex + 1) / gameProvider.vocabulary.length,
                      minHeight: 8,
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Word card
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF4A90E2), Color(0xFF357ABD)],
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        Text(
                          'الكلمة',
                          style: GoogleFonts.cairo(
                            fontSize: 14,
                            color: Colors.white70,
                          ),
                          textDirection: TextDirection.rtl,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          vocab['word'],
                          style: GoogleFonts.cairo(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                          textAlign: TextAlign.center,
                          textDirection: TextDirection.rtl,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Question
                  Text(
                    'ما معنى هذه الكلمة؟',
                    style: GoogleFonts.cairo(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                    textDirection: TextDirection.rtl,
                  ),
                  const SizedBox(height: 16),
                  // Answer options
                  ...List.generate(allAnswers.length, (index) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12.0),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: () => setState(() => _selectedAnswer = index),
                          borderRadius: BorderRadius.circular(8),
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: _selectedAnswer == index
                                    ? const Color(0xFF4A90E2)
                                    : Colors.grey[300]!,
                                width: _selectedAnswer == index ? 2 : 1,
                              ),
                              borderRadius: BorderRadius.circular(8),
                              color: _selectedAnswer == index
                                  ? const Color(0xFF4A90E2).withOpacity(0.1)
                                  : Colors.transparent,
                            ),
                            child: Row(
                              textDirection: TextDirection.rtl,
                              children: [
                                Container(
                                  width: 24,
                                  height: 24,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: _selectedAnswer == index
                                          ? const Color(0xFF4A90E2)
                                          : Colors.grey,
                                    ),
                                  ),
                                  child: _selectedAnswer == index
                                      ? const Center(
                                          child: Icon(Icons.check,
                                              size: 16,
                                              color: Color(0xFF4A90E2)),
                                        )
                                      : null,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    allAnswers[index],
                                    style: GoogleFonts.cairo(fontSize: 14),
                                    textDirection: TextDirection.rtl,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                  const SizedBox(height: 24),
                  // Message
                  if (_messageColor != Colors.transparent)
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: _messageColor.withOpacity(0.2),
                        border: Border.all(color: _messageColor),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        _message,
                        style: GoogleFonts.cairo(
                          color: _messageColor,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                        textDirection: TextDirection.rtl,
                      ),
                    ),
                  const SizedBox(height: 16),
                  // Check answer button
                  ElevatedButton(
                    onPressed: _checkAnswer,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF4A90E2),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: Text(
                      'تحقق من الإجابة',
                      style: GoogleFonts.cairo(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
