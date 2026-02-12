
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class RatingScreen extends StatefulWidget {
  const RatingScreen({super.key});

  @override
  State<RatingScreen> createState() => _RatingScreenState();
}

class _RatingScreenState extends State<RatingScreen> {
  int _rating = 0;

  String _getRatingText() {
    switch (_rating) {
      case 1:
        return "Yah Kamu Tidak Suka Fiturnya??";
      case 2:
        return "Apa Yang Masih Kurang??";
      case 3:
        return "Walah!! Kamu Puas Ya Dengan Aplikasi Kami??";
      case 4:
        return "Terimakasih!! Kamu Pasti Sangat Puas Dengan Aplikasi Kami";
      case 5:
        return "Luar Biasa!! Terimakasih Telah Menggunakan Aplikasi Kami";
      default:
        return "Ada Kritik & Saran ??";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Rating Aplikasi Se Bali',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context), // Go back
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Stars
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (index) {
                  return IconButton(
                    icon: Icon(
                      index < _rating ? Icons.star : Icons.star_border,
                      size: 40,
                      color: Colors.amber,
                    ),
                    onPressed: () {
                      setState(() {
                        _rating = index + 1;
                      });
                    },
                  );
                }),
              ),
              const SizedBox(height: 32),
              
              // Animated Container for Text
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Icon(Icons.star, color: Colors.amber, size: 30),
                    const SizedBox(height: 10),
                    Text(
                      _getRatingText(),
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 20),
              
              // "Ada Kritik & Saran ??" text if rating is low?
              // Figma shows separate "Kritik & Saran" screen.
            ],
          ),
        ),
      ),
    );
  }
}
