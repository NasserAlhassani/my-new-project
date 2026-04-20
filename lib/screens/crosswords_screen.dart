import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../providers/game_provider.dart';
import '../providers/user_provider.dart';

class CrosswordsScreen extends StatefulWidget {
  const CrosswordsScreen({Key? key}) : super(key: key);

  @override
  State<CrosswordsScreen> createState() => _CrosswordsScreenState();
}

class _CrosswordsScreenState extends State<CrosswordsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final userProvider = context.read<UserProvider>();
      context.read<GameProvider>().loadCrosswordsByLevel(userProvider.level);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الكلمات المتقاطعة'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: Text(
          'قريباً...',
          style: GoogleFonts.cairo(fontSize: 18),
          textDirection: TextDirection.rtl,
        ),
      ),
    );
  }
}
