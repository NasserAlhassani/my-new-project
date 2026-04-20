import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DailyRiddleScreen extends StatelessWidget {
  const DailyRiddleScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('لغز اليوم'),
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
