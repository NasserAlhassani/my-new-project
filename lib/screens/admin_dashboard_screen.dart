import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('لوحة التحكم الإدارية'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildAdminButton(
                context,
                title: 'إدارة الألغاز',
                icon: '🧩',
                onTap: () => _showComingSoon(context),
              ),
              const SizedBox(height: 12),
              _buildAdminButton(
                context,
                title: 'إدارة المفردات',
                icon: '📚',
                onTap: () => _showComingSoon(context),
              ),
              const SizedBox(height: 12),
              _buildAdminButton(
                context,
                title: 'إدارة الكلمات المتقاطعة',
                icon: '⬜',
                onTap: () => _showComingSoon(context),
              ),
              const SizedBox(height: 12),
              _buildAdminButton(
                context,
                title: 'إحصائيات المستخدمين',
                icon: '📊',
                onTap: () => _showComingSoon(context),
              ),
              const SizedBox(height: 12),
              _buildAdminButton(
                context,
                title: 'إدارة لغز اليوم',
                icon: '⭐',
                onTap: () => _showComingSoon(context),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAdminButton(
    BuildContext context, {
    required String title,
    required String icon,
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
              ),
            ],
          ),
          child: Row(
            textDirection: TextDirection.rtl,
            children: [
              Text(icon, style: const TextStyle(fontSize: 28)),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  title,
                  style: GoogleFonts.cairo(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF4A90E2),
                  ),
                  textDirection: TextDirection.rtl,
                ),
              ),
              const Icon(Icons.arrow_forward_ios, color: Color(0xFF4A90E2)),
            ],
          ),
        ),
      ),
    );
  }

  void _showComingSoon(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'هذه الميزة قريباً...',
          style: GoogleFonts.cairo(),
          textDirection: TextDirection.rtl,
        ),
      ),
    );
  }
}
