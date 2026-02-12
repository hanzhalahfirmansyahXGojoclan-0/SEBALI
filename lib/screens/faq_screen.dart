
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class FAQScreen extends StatelessWidget {
  const FAQScreen({super.key});

  @override
  Widget build(BuildContext context) {
    
    // Sample Data
    final List<Map<String, String>> faqs = [
      {
        "question": "Apa saja tempat wisata terkenal di Bali?",
        "answer": "Beberapa tempat wisata populer di Bali meliputi Pantai Kuta, Ubud, Tanah Lot, Uluwatu, Tegallalang Rice Terrace, dan Nusa Penida."
      },
      {
        "question": "Kapan waktu terbaik untuk berkunjung ke Bali?",
        "answer": "Waktu terbaik adalah musim kemarau, yaitu antara April hingga Oktober, saat cuaca cerah dan minim hujan."
      },
      {
        "question": "Apa perbedaan antara Ubud, Kuta, dan Seminyak?",
        "answer": "Ubud adalah pusat budaya dan alam. Kuta ramai, cocok untuk pesta dan selancar. Seminyak lebih modern, mewah untuk kuliner, belanja, dan beach club."
      },
      {
        "question": "Apa saja tarian tradisional Bali yang terkenal?",
        "answer": "Beberapa yang terkenal: Tari Kecak, Tari Barong, Tari Legong, Tari Pendet, dan Tari Topeng."
      },
      {
        "question": "Apakah semua turis di Bali memiliki makna religius?",
        "answer": "Sebagian besar tarian Bali memiliki makna religius dan digerakkan dalam upacara adat, tapi ada juga yang bersifat hiburan."
      },
      {
        "question": "Apa makanan khas Bali yang paling terkenal?",
        "answer": "Bebek Betutu, Lawar, Sate Lilit, dan Nasi Campur Bali."
      }
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Pertanyaan Yang\nSering Muncul',
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 18),
          onPressed: () => Navigator.pop(context), // Or maybe exit app?
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () => Navigator.pushNamed(context, '/profile'),
          ),
        ],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16.0),
        itemCount: faqs.length,
        separatorBuilder: (context, index) => const Divider(height: 1, color: Colors.grey),
        itemBuilder: (context, index) {
          return ExpansionTile(
            tilePadding: const EdgeInsets.symmetric(horizontal: 0, vertical: 8),
            title: Text(
              faqs[index]['question']!,
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: Text(
                  faqs[index]['answer']!,
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    color: Colors.grey[700],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
