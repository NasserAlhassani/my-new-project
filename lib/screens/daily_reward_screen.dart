import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../providers/user_provider.dart';

class DailyRewardScreen extends StatefulWidget {
  const DailyRewardScreen({Key? key}) : super(key: key);

  @override
  State<DailyRewardScreen> createState() => _DailyRewardScreenState();
}

class _DailyRewardScreenState extends State<DailyRewardScreen> {
  bool _claimed = false;

  @override
  void initState() {
    super.initState();
    _checkRewardStatus();
  }

  Future<void> _checkRewardStatus() async {
    final userProvider = context.read<UserProvider>();
    final canClaim = await userProvider.canClaimDailyReward();
    setState(() => _claimed = !canClaim);
  }

  void _claimReward() async {
    final userProvider = context.read<UserProvider>();
    await userProvider.claimDailyReward();
    setState(() => _claimed = true);
    
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'تم الحصول على 50 عملة! 🎁',
            style: GoogleFonts.cairo(),
            textDirection: TextDirection.rtl,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('المكافأة اليومية'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '🎁',
              style: const TextStyle(fontSize: 80),
            ),
            const SizedBox(height: 24),
            Text(
              'المكافأة اليومية',
              style: GoogleFonts.cairo(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
              textDirection: TextDirection.rtl,
            ),
            const SizedBox(height: 16),
            Text(
              'احصل على 50 عملة مجانية كل يوم!',
              style: GoogleFonts.cairo(
                fontSize: 16,
                color: Colors.grey[600],
              ),
              textDirection: TextDirection.rtl,
            ),
            const SizedBox(height: 48),
            ElevatedButton(
              onPressed: _claimed ? null : _claimReward,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF4A90E2),
                padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 16),
              ),
              child: Text(
                _claimed ? 'تم الحصول على المكافأة' : 'احصل على المكافأة',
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
  }
}
