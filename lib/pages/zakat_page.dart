import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import '../theme.dart';

class ZakatPage extends StatefulWidget {
  final VoidCallback onBack;
  final bool? hasPaidZakat;
  final ValueChanged<bool> onStatusChanged;
  final int daysRemaining;

  const ZakatPage({
    super.key,
    required this.onBack,
    required this.hasPaidZakat,
    required this.onStatusChanged,
    required this.daysRemaining,
  });

  @override
  State<ZakatPage> createState() => _ZakatPageState();
}

class _ZakatPageState extends State<ZakatPage> {
  // Data for Rates
  final List<Map<String, String>> zakatRates = [
    {'state': 'Selangor', 'rates': 'RM 7.00 / 15.00 / 22.00'},
    {'state': 'W. Persekutuan', 'rates': 'RM 7.00 / 15.00 / 22.00'},
    {'state': 'Johor', 'rates': 'RM 7.00 / 12.00 / 20.00'},
    {'state': 'Kedah', 'rates': 'RM 7.00 / 14.00'},
    {'state': 'Kelantan', 'rates': 'RM 8.00 / 14.00 / 21.00'},
    {'state': 'Terengganu', 'rates': 'RM 10.00 / 21.00'},
    {'state': 'Pahang', 'rates': 'RM 7.00 / 14.00 / 21.00'},
    {'state': 'Perak', 'rates': 'RM 10.00 / 16.00 / 27.00'},
    {'state': 'N. Sembilan', 'rates': 'RM 7.50 / 12.00 / 22.00'},
    {'state': 'Melaka', 'rates': 'RM 7.00 / 15.00 / 22.00'},
    {'state': 'Perlis', 'rates': 'RM 9.00'},
    {'state': 'P. Pinang', 'rates': 'RM 7.00 / 10.00 / 15.00 / 25.00'},
    {'state': 'Sabah', 'rates': 'RM 7.50'},
    {'state': 'Sarawak', 'rates': 'RM 7.50'},
  ];

  final List<Map<String, String>> asnafList = [
    {'title': 'Fakir', 'desc': 'Tiada harta/pendapatan, tidak cukup 50% keperluan.'},
    {'title': 'Miskin', 'desc': 'Ada pekerjaan, tapi hanya cukup 50% keperluan.'},
    {'title': 'Amil', 'desc': 'Dilantik mengurus & mengutip zakat.'},
    {'title': 'Muallaf', 'desc': 'Baru memeluk Islam (dijinakkan hati).'},
    {'title': 'Riqab', 'desc': 'Hamba yang ingin memerdekakan diri.'},
    {'title': 'Gharim', 'desc': 'Berhutang untuk keperluan asas/taat.'},
    {'title': 'Fisabilillah', 'desc': 'Berjuang di jalan Allah.'},
    {'title': 'Ibnu Sabil', 'desc': 'Musafir yang terputus bekalan.'},
  ];

  @override
  Widget build(BuildContext context) {
    bool isPaid = widget.hasPaidZakat ?? false;

    // Calculate progress
    double progressValue = (30 - widget.daysRemaining) / 30;
    if (progressValue < 0) progressValue = 0;
    if (progressValue > 1) progressValue = 1;

    return Scaffold(
      backgroundColor: const Color(0xFF022c22),
      extendBodyBehindAppBar: true, 
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: widget.onBack,
        ),
        title: const Text(
          "Zakat & Kewangan",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          // 1. Background Image
          Positioned.fill(
            child: Image.network(
              'https://images.unsplash.com/photo-1681597087914-84eb955855a5?ixlib=rb-4.1.0&q=80&w=1080',
              fit: BoxFit.cover,
            ),
          ),
          // 2. Overlay
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    const Color(0xFF022c22).withOpacity(0.9),
                    const Color(0xFF065f46).withOpacity(0.85),
                  ],
                ),
              ),
            ),
          ),

          // 3. Content
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Column(
                children: [
                  // --- Dynamic Top Card ---
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      // Change gradient if Paid
                      gradient: isPaid 
                          ? const LinearGradient(colors: [AppTheme.emerald900, AppTheme.emerald950])
                          : null,
                      color: isPaid ? null : const Color(0xFF1B4D3E), 
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 15,
                          offset: const Offset(0, 5),
                        )
                      ],
                      border: Border.all(color: Colors.white.withOpacity(0.1)),
                    ),
                    child: isPaid 
                      // [STATE: SUDAH] - Show Success Message
                      ? Column(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: AppTheme.emerald500.withOpacity(0.2),
                                shape: BoxShape.circle,
                                border: Border.all(color: AppTheme.emerald400, width: 2),
                              ),
                              child: const Icon(Icons.check, color: Colors.white, size: 40),
                            ),
                            const SizedBox(height: 16),
                            const Text(
                              "Alhamdulillah",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              "Zakat Fitrah Telah Ditunaikan",
                              style: TextStyle(
                                color: AppTheme.emerald200,
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        )
                      // [STATE: BELUM] - Show Countdown
                      : Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "TARIKH AKHIR",
                                        style: TextStyle(
                                          color: Colors.white.withOpacity(0.7),
                                          fontSize: 12,
                                          letterSpacing: 1.0,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      const SizedBox(height: 5),
                                      const Text(
                                        "1 Syawal sebelum solat sunat raya Aidilfitri",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 18, // Reduced slightly to fit
                                          fontWeight: FontWeight.bold,
                                          height: 1.2,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Column(
                                  children: [
                                    Text(
                                      "${widget.daysRemaining}",
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 40,
                                        fontWeight: FontWeight.bold,
                                        height: 1.0,
                                      ),
                                    ),
                                    const Text(
                                      "hari lagi",
                                      style: TextStyle(color: Colors.white, fontSize: 14),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 20),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: LinearProgressIndicator(
                                value: progressValue, 
                                backgroundColor: Colors.black26, 
                                color: const Color(0xFF00E676),
                                minHeight: 8,
                              ),
                            ),
                          ],
                        ),
                  ),
                  const SizedBox(height: 16),

                  // --- Status Toggle ---
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2E5C4D),
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                         BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10, offset: const Offset(0,4))
                      ]
                    ),
                    child: Column(
                      children: [
                        const Text(
                          "Status Zakat Fitrah 2025:",
                          style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w500),
                        ),
                        const SizedBox(height: 16),
                        Container(
                          height: 55,
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Row(
                            children: [
                              // Sudah Button
                              Expanded(
                                child: GestureDetector(
                                  onTap: () => widget.onStatusChanged(true),
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 300),
                                    margin: const EdgeInsets.all(4),
                                    decoration: BoxDecoration(
                                      color: isPaid ? const Color(0xFF00E676) : Colors.transparent,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    alignment: Alignment.center,
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        if (isPaid) const Icon(Icons.check, size: 18, color: Color(0xFF022c22)),
                                        if (isPaid) const SizedBox(width: 5),
                                        Text(
                                          "Sudah",
                                          style: TextStyle(
                                            color: isPaid ? const Color(0xFF022c22) : Colors.white.withOpacity(0.6),
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              // Belum Button
                              Expanded(
                                child: GestureDetector(
                                  onTap: () => widget.onStatusChanged(false),
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 300),
                                    margin: const EdgeInsets.all(4),
                                    decoration: BoxDecoration(
                                      color: !isPaid ? const Color(0xFFEF5350) : Colors.transparent,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    alignment: Alignment.center,
                                    child: Text(
                                      "Belum",
                                      style: TextStyle(
                                        color: !isPaid ? Colors.white : Colors.white.withOpacity(0.6),
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // --- Info Accordions ---
                  _buildAccordionItem(
                    icon: LucideIcons.info,
                    title: "Apa Itu Zakat Fitrah?",
                    content: const Padding(
                      padding: EdgeInsets.all(16.0),
                      child: Text(
                        "Kadar tertentu dari harta yang wajib dikeluarkan oleh setiap mukallaf pada akhir Ramadan.",
                        style: TextStyle(color: Color(0xFF022c22), height: 1.5),
                      ),
                    ),
                  ),

                  _buildAccordionItem(
                    icon: LucideIcons.map_pin,
                    title: "Kadar Zakat 2025",
                    content: Column(
                      children: zakatRates.map((item) => Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        decoration: const BoxDecoration(
                          border: Border(bottom: BorderSide(color: Colors.black12))
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(item['state']!, style: const TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF022c22))),
                            Text(item['rates']!, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF059669))),
                          ],
                        ),
                      )).toList(),
                    ),
                  ),
                  
                  // Other accordions...
                  _buildAccordionItem(
                    icon: LucideIcons.credit_card,
                    title: "Saluran Bayar",
                    content: const Padding(
                      padding: EdgeInsets.all(16.0),
                      child: Text(
                        "Aplikasi & Online:\nTulus, TheNoor, MAE (Maybank), CIMB Clicks, MyEG, Boost, ShopeePay.\n\nAmil Fitrah:\nBayaran secara manual di masjid/surau kariah.", 
                        style: TextStyle(color: Color(0xFF022c22), height: 1.5),
                      ),
                    ),
                  ),
                  _buildAccordionItem(
                    icon: LucideIcons.users,
                    title: "8 Golongan Asnaf",
                    content: GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      padding: const EdgeInsets.all(10),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 1.1,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                      ),
                      itemCount: asnafList.length,
                      itemBuilder: (context, index) {
                        return Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: const Color(0xFFECFDF5),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: const Color(0xFF059669).withOpacity(0.2)),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                asnafList[index]['title']!,
                                style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF065f46)),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                asnafList[index]['desc']!,
                                textAlign: TextAlign.center,
                                style: const TextStyle(fontSize: 10, color: Colors.black54),
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  _buildAccordionItem(
                    icon: LucideIcons.wallet,
                    title: "Tips Kewangan Raya",
                    content: const Padding(
                      padding: EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("1. Senaraikan barang PERLU sahaja.", style: TextStyle(color: Color(0xFF022c22))),
                          SizedBox(height: 5),
                          Text("2. Sediakan & IKUT bajet.", style: TextStyle(color: Color(0xFF022c22))),
                          SizedBox(height: 5),
                          Text("3. GUNA SEMULA barang sedia ada.", style: TextStyle(color: Color(0xFF022c22))),
                          SizedBox(height: 5),
                          Text("4. JANGAN BERHUTANG untuk bergaya.", style: TextStyle(color: Color(0xFF022c22))),
                          SizedBox(height: 5),
                          Text("5. Jadi pelanggan BIJAK (Tahu nilai).", style: TextStyle(color: Color(0xFF022c22))),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAccordionItem({required IconData icon, required String title, required Widget content}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.95),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          collapsedIconColor: const Color(0xFF065f46),
          iconColor: const Color(0xFF065f46),
          leading: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFFECFDF5),
              borderRadius: BorderRadius.circular(50),
            ),
            child: Icon(icon, color: const Color(0xFF065f46)),
          ),
          title: Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Color(0xFF065f46),
              fontSize: 16,
            ),
          ),
          children: [content],
        ),
      ),
    );
  }
}