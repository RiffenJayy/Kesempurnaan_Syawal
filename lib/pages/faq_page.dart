import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import '../theme.dart';
import '../components/raya_decorations.dart';

class FaqPage extends StatefulWidget {
  final VoidCallback onBack;
  const FaqPage({super.key, required this.onBack});

  @override
  State<FaqPage> createState() => _FaqPageState();
}

class _FaqPageState extends State<FaqPage> {
  String searchQuery = '';

  // Sample Data (Matches likely content in your FAQPage.tsx)
  final List<Map<String, dynamic>> faqData = [
    {
      'category': 'Umum',
      'questions': [
        {
          'q': 'Bilakah tarikh melihat anak bulan Syawal?',
          'a': 'Tarikh melihat anak bulan Syawal ditetapkan pada petang 29 Ramadan. Penyimpan Mohor Besar Raja-Raja akan mengisytiharkan tarikh Hari Raya Puasa melalui radio dan televisyen.'
        },
        {
          'q': 'Apakah hukum ziarah kubur di pagi Raya?',
          'a': 'Hukumnya adalah HARUS dan digalakkan sebagai peringatan kepada kematian, asalkan tidak melakukan perkara khurafat atau meratapi kematian.'
        },
      ]
    },
    {
      'category': 'Ibadah & Zakat',
      'questions': [
        {
          'q': 'Bolehkah menggabungkan Niat Puasa Ganti & Puasa 6?',
          'a': 'Mazhab Syafi’i membenarkan penggabungan niat puasa sunat dan wajib (Qada) jika dilakukan pada hari-hari yang disunatkan berpuasa, namun pahala yang lebih sempurna diperolehi jika dilakukan secara berasingan.'
        },
        {
          'q': 'Bilakah waktu akhir bayar Zakat Fitrah?',
          'a': 'Waktu wajib adalah apabila terbenam matahari akhir Ramadan. Waktu afdal adalah sebelum solat sunat Aidilfitri. Haram jika dilewatkan sehingga selesai solat sunat Aidilfitri tanpa uzur syarie.'
        },
      ]
    },
    {
      'category': 'Adab & Tradisi',
      'questions': [
        {
          'q': 'Apakah adab menerima tetamu di Hari Raya?',
          'a': 'Disunatkan memaniskan muka, menyediakan jamuan sekadar mampu, memakai pakaian bersih/cantik, dan menjaga batas pergaulan antara bukan mahram.'
        },
      ]
    },
  ];

  @override
  Widget build(BuildContext context) {
    // Filter logic
    final filteredFaq = faqData.map((cat) {
      final questions = (cat['questions'] as List).where((q) {
        return q['q'].toString().toLowerCase().contains(searchQuery.toLowerCase()) ||
               q['a'].toString().toLowerCase().contains(searchQuery.toLowerCase());
      }).toList();
      return {'category': cat['category'], 'questions': questions};
    }).where((cat) => (cat['questions'] as List).isNotEmpty).toList();

    return Scaffold(
      body: Stack(
        children: [
          // Background
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: NetworkImage('https://images.unsplash.com/photo-1681597087914-84eb955855a5?ixlib=rb-4.1.0&q=80&w=1080'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Container(color: AppTheme.emerald950.withOpacity(0.8)),
          const RayaDecorations(),

          SafeArea(
            child: Column(
              children: [
                _buildHeader(),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(20),
                    itemCount: filteredFaq.length,
                    itemBuilder: (context, index) {
                      final category = filteredFaq[index];
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
                            child: Text(
                              category['category'],
                              style: const TextStyle(color: AppTheme.emerald200, fontWeight: FontWeight.bold, fontSize: 14, letterSpacing: 1),
                            ),
                          ),
                          ...category['questions'].map<Widget>((q) => _buildFaqItem(q['q'], q['a'])).toList(),
                          const SizedBox(height: 10),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        gradient: LinearGradient(colors: [AppTheme.emerald950, AppTheme.emerald900]),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
        boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 10)],
      ),
      child: Column(
        children: [
          Row(
            children: [
              IconButton(onPressed: widget.onBack, icon: const Icon(Icons.arrow_back, color: Colors.white)),
              const SizedBox(width: 10),
              const Text("Soalan Lazim", style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 16),
          // Search Bar
          Container(
            height: 50,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10)],
            ),
            child: TextField(
              onChanged: (value) => setState(() => searchQuery = value),
              decoration: InputDecoration(
                hintText: "Cari topik...",
                hintStyle: TextStyle(color: Colors.grey[400], fontSize: 14),
                prefixIcon: const Icon(LucideIcons.search, color: AppTheme.emerald700, size: 20),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 15),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFaqItem(String question, String answer) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: AppTheme.glassDecoration, // Reusing your theme's glass style
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          iconColor: AppTheme.emerald700,
          collapsedIconColor: AppTheme.emerald600,
          tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          title: Text(
            question,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: AppTheme.emerald950),
          ),
          children: [
            Text(
              answer,
              style: TextStyle(fontSize: 13, color: Colors.grey[800], height: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}