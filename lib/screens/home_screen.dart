import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../providers/user_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('لغز العرب'),
        elevation: 0,
        actions: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Consumer<UserProvider>(
              builder: (context, userProvider, _) {
                return Row(
                  children: [
                    Text(
                      '💰 ${userProvider.coins}',
                      style: GoogleFonts.cairo(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 16),
                    GestureDetector(
                      onTap: () => Navigator.pushNamed(context, '/profile'),
                      child: const CircleAvatar(
                        backgroundColor: Colors.white,
                        child: Icon(Icons.person, color: Color(0xFF4A90E2)),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Welcome message
              Consumer<UserProvider>(
                builder: (context, userProvider, _) {
                  return Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF4A90E2), Color(0xFF357ABD)],
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'أهلاً، ${userProvider.name}! 👋',
                          style: GoogleFonts.cairo(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                          textDirection: TextDirection.rtl,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'المستوى: ${userProvider.level}',
                          style: GoogleFonts.cairo(
                            fontSize: 14,
                            color: Colors.white70,
                          ),
                          textDirection: TextDirection.rtl,
                        ),
                      ],
                    ),
                  );
                },
              ),
              const SizedBox(height: 24),
              // Game buttons
              _buildGameButton(
                context,
                title: 'الألغاز',
                icon: '🧩',
                description: 'حل الألغاز واكسب العملات',
                onTap: () => Navigator.pushNamed(context, '/riddles'),
              ),
              const SizedBox(height: 12),
              _buildGameButton(
                context,
                title: 'المفردات',
                icon: '📚',
                description: 'تعلم كلمات عربية جديدة',
                onTap: () => Navigator.pushNamed(context, '/vocabulary'),
              ),
              const SizedBox(height: 12),
              _buildGameButton(
                context,
                title: 'الكلمات المتقاطعة',
                icon: '⬜',
                description: 'حل الكلمات المتقاطعة',
                onTap: () => Navigator.pushNamed(context, '/crosswords'),
              ),
              const SizedBox(height: 12),
              _buildGameButton(
                context,
                title: 'لغز اليوم',
                icon: '⭐',
                description: 'حل لغز جديد كل يوم',
                onTap: () => Navigator.pushNamed(context, '/daily-riddle'),
              ),
              const SizedBox(height: 12),
              _buildGameButton(
                context,
                title: 'المكافأة اليومية',
                icon: '🎁',
                description: 'احصل على عملات مجانية',
                onTap: () => Navigator.pushNamed(context, '/daily-reward'),
              ),
              const SizedBox(height: 24),
              // Admin button
              ElevatedButton.icon(
                onPressed: () => Navigator.pushNamed(context, '/admin'),
                icon: const Icon(Icons.admin_panel_settings),
                label: const Text('لوحة التحكم الإدارية'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey[700],
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGameButton(
    BuildContext context, {
    required String title,
    required String icon,
    required String description,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.2),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            textDirection: TextDirection.rtl,
            children: [
              Text(
                icon,
                style: const TextStyle(fontSize: 32),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.cairo(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF4A90E2),
                      ),
                      textDirection: TextDirection.rtl,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: GoogleFonts.cairo(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                      textDirection: TextDirection.rtl,
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, color: Color(0xFF4A90E2)),
            ],
          ),
        ),
      ),
    );
  }
}
