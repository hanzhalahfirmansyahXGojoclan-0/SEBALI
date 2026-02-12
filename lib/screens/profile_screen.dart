
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Profil',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24.0),
        children: [
          _buildSectionHeader('Akun'),
          _buildMenuItem(
            context,
            icon: Icons.person_outline,
            text: 'Detail Profil',
            onTap: () => Navigator.pushNamed(context, '/detail_profile'),
          ),
          _buildMenuItem(
            context,
            icon: Icons.notifications_none,
            text: 'Notifikasi',
            trailing: Switch(
              value: true,
              onChanged: (val) {},
              activeColor: Colors.black,
            ),
          ),
          
          const SizedBox(height: 24),
          
          _buildSectionHeader('Lainnya'),
          _buildMenuItem(
            context,
            icon: Icons.star_border,
            text: 'Rating',
            onTap: () => Navigator.pushNamed(context, '/rating'),
          ),
          _buildMenuItem(
            context,
            icon: Icons.edit_note, // OR chat_bubble_outline
            text: 'Kritik Dan Saran',
            onTap: () => Navigator.pushNamed(context, '/feedback'),
          ),
          _buildMenuItem(
            context,
            icon: Icons.help_outline,
            text: 'Pertanyaan Yang Sering Muncul',
            onTap: () => Navigator.pushNamed(context, '/faq'), // Or pop back to FAQ
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Text(
        title,
        style: GoogleFonts.poppins(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
      ),
    );
  }

  Widget _buildMenuItem(
    BuildContext context, {
    required IconData icon,
    required String text,
    VoidCallback? onTap,
    Widget? trailing,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          child: Row(
            children: [
              Icon(icon, size: 24, color: Colors.black54),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  text,
                  style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500),
                ),
              ),
              trailing ?? const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.black54),
            ],
          ),
        ),
      ),
    );
  }
}
