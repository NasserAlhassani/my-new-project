import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../providers/game_provider.dart';
import '../providers/user_provider.dart';

class RiddlesScreen extends StatefulWidget {
  const RiddlesScreen({Key? key}) : super(key: key);

  @override
  State<RiddlesScreen> createState() => _RiddlesScreenState();
}

class _RiddlesScreenState extends State<RiddlesScreen> {
  late TextEditingController _answerController;
  String _message = '';
  Color _messageColor = Colors.transparent;

  @override
  void initState() {
    super.initState();
    _answerController = TextEditingController();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final userProvider = context.read<UserProvider>();
      context.read<GameProvider>().loadRiddlesByLevel(userProvider.level);
    });
  }

  @override
  void dispose() {
    _answerController.dispose();
    super.dispose();
  }

  void _checkAnswer() {
    final gameProvider = context.read<GameProvider>();
    final userProvider = context.read<UserProvider>();
    
    if (_answerController.text.isEmpty) {
      _showMessage('الرجاء إدخال إجابة', Colors.orange);
      return;
    }

    if (gameProvider.checkRiddleAnswer(_answerController.text)) {
      _showMessage('ممتاز! الإجابة صحيحة! 🎉', Colors.green);
      userProvider.addCoins(10);
      
      Future.delayed(const Duration(seconds: 2), () {
        _answerController.clear();
        gameProvider.nextRiddle();
      });
    } else {
      _showMessage('الإجابة غير صحيحة، حاول مرة أخرى', Colors.red);
    }
  }

  void _useHint() async {
    final gameProvider = context.read<GameProvider>();
    final userProvider = context.read<UserProvider>();
    
    final success = await userProvider.deductCoins(5);
    if (success) {
      final hint = gameProvider.getHint(gameProvider.currentRiddle!['answer']);
      _showMessage('تلميح: $hint', Colors.blue);
    } else {
      _showMessage('عملات غير كافية', Colors.red);
    }
  }

  void _skip() async {
    final gameProvider = context.read<GameProvider>();
    final userProvider = context.read<UserProvider>();
    
    final success = await userProvider.deductCoins(20);
    if (success) {
      _showMessage('تم التخطي', Colors.orange);
      _answerController.clear();
      Future.delayed(const Duration(seconds: 1), () {
        gameProvider.nextRiddle();
      });
    } else {
      _showMessage('عملات غير كافية', Colors.red);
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
        title: const Text('الألغاز'),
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

          if (gameProvider.riddles.isEmpty) {
            return Center(
              child: Text(
                'لا توجد ألغاز متاحة',
                style: GoogleFonts.cairo(fontSize: 16),
                textDirection: TextDirection.rtl,
              ),
            );
          }

          if (gameProvider.currentRiddleIndex >= gameProvider.riddles.length) {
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
                    'لقد أكملت جميع الألغاز في هذا المستوى',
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

          final riddle = gameProvider.currentRiddle;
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
                        '${gameProvider.currentRiddleIndex + 1}/${gameProvider.riddles.length}',
                        style: GoogleFonts.cairo(fontSize: 14, color: Colors.grey),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: (gameProvider.currentRiddleIndex + 1) / gameProvider.riddles.length,
                      minHeight: 8,
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Riddle card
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
                          'اللغز',
                          style: GoogleFonts.cairo(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white70,
                          ),
                          textDirection: TextDirection.rtl,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          riddle!['question'],
                          style: GoogleFonts.cairo(
                            fontSize: 20,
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
                  // Answer input
                  TextField(
                    controller: _answerController,
                    textDirection: TextDirection.rtl,
                    decoration: InputDecoration(
                      hintText: 'اكتب الإجابة هنا...',
                      hintTextDirection: TextDirection.rtl,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    ),
                    onSubmitted: (_) => _checkAnswer(),
                  ),
                  const SizedBox(height: 16),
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
                  const SizedBox(height: 24),
                  // Action buttons
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: _useHint,
                          icon: const Icon(Icons.lightbulb),
                          label: const Text('تلميح\n(5 عملات)'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.amber,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () => _answerController.clear(),
                          icon: const Icon(Icons.refresh),
                          label: const Text('حذف'),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: _skip,
                          icon: const Icon(Icons.skip_next),
                          label: const Text('تخطي\n(20 عملة)'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.grey,
                          ),
                        ),
                      ),
                    ],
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
