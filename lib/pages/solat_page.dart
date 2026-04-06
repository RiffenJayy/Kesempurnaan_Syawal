import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme.dart';
import '../components/raya_decorations.dart';

class SolatPage extends StatefulWidget {
  final VoidCallback onBack;
  const SolatPage({super.key, required this.onBack});

  @override
  State<SolatPage> createState() => _SolatPageState();
}

class _SolatPageState extends State<SolatPage> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        body: Stack(
          children: [
            Container(color: AppTheme.emerald50),
            const RayaDecorations(),
            SafeArea(
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(colors: [AppTheme.emerald950, AppTheme.emerald900]),
                      borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
                    ),
                    child: Row(
                      children: [
                        IconButton(onPressed: widget.onBack, icon: const Icon(Icons.arrow_back, color: Colors.white)),
                        const SizedBox(width: 10),
                        const Text("Solat & Doa", style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    decoration: BoxDecoration(color: Colors.white.withOpacity(0.5), borderRadius: BorderRadius.circular(25)),
                    child: TabBar(
                      indicator: BoxDecoration(color: AppTheme.emerald800, borderRadius: BorderRadius.circular(25)),
                      labelColor: Colors.white,
                      unselectedLabelColor: AppTheme.emerald900,
                      dividerColor: Colors.transparent,
                      tabs: const [Tab(text: "Panduan"), Tab(text: "Bacaan"), Tab(text: "Niat")],
                    ),
                  ),
                  Expanded(
                    child: TabBarView(
                      children: [
                        _buildPanduan(),
                        _buildBacaan(),
                        _buildNiat(),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPanduan() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _buildCard("Info Solat", LucideIcons.sun, [const Text("Dilakukan pagi hari raya. Sunat Muakkad.")]),
        const SizedBox(height: 10),
        _buildCard("Rakaat Pertama", null, [
          _stepRow(1, "Takbiratul Ihram & Niat"),
          _stepRow(2, "Lafaz Takbir 7 Kali (diselang Tasbih)"),
          _stepRow(3, "Baca Al-Fatihah & Surah"),
        ]),
         const SizedBox(height: 10),
        _buildCard("Rakaat Kedua", null, [
          _stepRow(1, "Takbir Intiqalat (Bangun sujud)"),
          _stepRow(2, "Lafaz Takbir 5 Kali"),
          _stepRow(3, "Baca Al-Fatihah & Surah"),
        ]),
      ],
    );
  }

  Widget _buildBacaan() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(gradient: AppTheme.cardGradient, borderRadius: BorderRadius.circular(24)),
          child: Column(
            children: [
              const Text("TASBIH (Selang Takbir)", style: TextStyle(color: AppTheme.emerald200, fontSize: 12)),
              const SizedBox(height: 10),
              Text("سُبْحَانَ اللهِ وَالْحَمْدُ لِلَّهِ وَلَا إِلَهَ إِلَّا اللَّهُ وَاللَّهُ أَكْبَر", 
                textAlign: TextAlign.center, style: GoogleFonts.amiri(fontSize: 24, color: Colors.white, height: 2)),
              const SizedBox(height: 10),
              const Text("Subhanallah walhamdulillah...", style: TextStyle(color: Colors.white70, fontSize: 12, fontStyle: FontStyle.italic)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildNiat() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _buildCard("Mandi Sunat", LucideIcons.droplets, [
           Text("نويت الْغُسْلَ لِعَيْدِ الْفِطْرِ...", style: GoogleFonts.amiri(fontSize: 20)),
           const Text("Sahaja aku mandi sunat Aidilfitri kerana Allah Taala."),
        ]),
      ],
    );
  }

  Widget _buildCard(String title, IconData? icon, List<Widget> content) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: AppTheme.glassDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if(icon != null) ...[
            Row(children: [Icon(icon, color: AppTheme.emerald600), const SizedBox(width: 10), Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16))]),
            const Divider(),
          ] else 
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppTheme.emerald800)),
          ...content
        ],
      ),
    );
  }

  Widget _stepRow(int step, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(children: [
        CircleAvatar(radius: 10, backgroundColor: AppTheme.emerald100, child: Text("$step", style: const TextStyle(fontSize: 10, color: AppTheme.emerald800))),
        const SizedBox(width: 10),
        Text(text),
      ]),
    );
  }
}