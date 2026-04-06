import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import '../theme.dart';
import '../components/raya_decorations.dart';

class AdabPage extends StatelessWidget {
  final VoidCallback onBack;
  const AdabPage({super.key, required this.onBack});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        body: Stack(
          children: [
            Container(color: AppTheme.emerald50),
            const RayaDecorations(),
            SafeArea(
              child: Column(
                children: [
                  _buildHeader(),
                  const SizedBox(height: 10),
                  _buildTabBar(),
                  Expanded(
                    child: TabBarView(
                      children: [
                        _buildAuratTab(),
                        _buildSalamTab(),
                        _buildAmalanTab(),
                        _buildLaranganTab(),
                        _buildDapurTab(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        gradient: LinearGradient(colors: [AppTheme.emerald950, AppTheme.emerald900]),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
      ),
      child: Row(
        children: [
          IconButton(onPressed: onBack, icon: const Icon(Icons.arrow_back, color: Colors.white)),
          const SizedBox(width: 10),
          const Text("Adab & Akhlak", style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      height: 45,
      decoration: BoxDecoration(color: Colors.white.withOpacity(0.5), borderRadius: BorderRadius.circular(25)),
      child: TabBar(
        isScrollable: true,
        indicator: BoxDecoration(color: AppTheme.emerald800, borderRadius: BorderRadius.circular(25)),
        labelColor: Colors.white,
        unselectedLabelColor: AppTheme.emerald900,
        dividerColor: Colors.transparent,
        tabAlignment: TabAlignment.start,
        tabs: const [
          Tab(text: "Aurat"),
          Tab(text: "Salam"),
          Tab(text: "Amalan"),
          Tab(text: "Larangan"),
          Tab(text: "Dapur"),
        ],
      ),
    );
  }

  Widget _buildContentCard(String title, IconData icon, List<Widget> children, {Color? headerColor}) {
    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(20),
      decoration: AppTheme.glassDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: headerColor ?? AppTheme.emerald600),
              const SizedBox(width: 8),
              Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: headerColor ?? AppTheme.emerald900)),
            ],
          ),
          const Divider(height: 20),
          ...children
        ],
      ),
    );
  }

  Widget _buildAuratTab() {
    return ListView(children: [
      _buildContentCard("Batas Aurat", LucideIcons.shield, [
        const Text("Lelaki: Pusat ke lutut.\nWanita: Seluruh tubuh kecuali muka & tapak tangan.")
      ]),
      _buildContentCard("Kesalahan Lazim", LucideIcons.circle_alert, [
        const Text("Lelaki: Seluar pendek atas lutut.\nWanita: Lengan baju tersingkap, baju ketat.")
      ], headerColor: Colors.redAccent),
    ]);
  }

  Widget _buildSalamTab() {
    return ListView(children: [
      _buildContentCard("Mahram vs Muhrim", LucideIcons.handshake, [
        const Text("Mahram: Haram dinikahi (Boleh salam).\nMuhrim: Orang dalam ihram.")
      ]),
    ]);
  }

  Widget _buildAmalanTab() => ListView(children: [_buildContentCard("6 Sunnah Raya", LucideIcons.sun, [const Text("Mandi Sunat, Pakai Wangian, Makan Sedikit, Jalan Berbeza.")])]);
  Widget _buildLaranganTab() => ListView(children: [_buildContentCard("9 Larangan", LucideIcons.circle_x, [const Text("Membazir, Dedah Aurat, Tinggal Solat.")])]);
  Widget _buildDapurTab() => ListView(children: [_buildContentCard("Adab Memasak", LucideIcons.chef_hat, [const Text("Berwuduk, Baca Bismillah, Jangan Membazir.")])]);
}