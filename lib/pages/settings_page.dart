import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import '../theme.dart';

class SettingsPage extends StatefulWidget {
  final VoidCallback onBack;
  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;
  final double textScale;
  final ValueChanged<double> onTextScaleChanged;

  const SettingsPage({
    super.key,
    required this.onBack,
    required this.isDarkMode,
    required this.onThemeChanged,
    required this.textScale,
    required this.onTextScaleChanged,
  });

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool bgMusic = false;
  bool notifSound = true;
  double volume = 0.7;
  bool zakatReminder = true;
  bool checklistReminder = true;

  @override
  Widget build(BuildContext context) {
    final bgColor = widget.isDarkMode ? AppTheme.emerald950 : const Color(0xFFE8F5E9);
    final cardColor = widget.isDarkMode ? AppTheme.emerald900.withOpacity(0.8) : Colors.white;
    final textColor = widget.isDarkMode ? Colors.white : const Color(0xFF1B4D3E);
    final iconColor = widget.isDarkMode ? AppTheme.emerald400 : AppTheme.emerald800;
    
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new, color: textColor),
          onPressed: widget.onBack,
        ),
        title: Text("Tetapan", style: TextStyle(color: textColor, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          children: [
            _buildSectionHeader("PENAMPILAN", textColor),
            _buildCard(
              cardColor,
              children: [
                _buildSwitchRow("Mod Gelap", LucideIcons.moon, widget.isDarkMode, (val) {
                  widget.onThemeChanged(val);
                }, textColor, iconColor),
                Divider(height: 1, indent: 50, color: textColor.withOpacity(0.1)),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 0),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: widget.isDarkMode ? Colors.white.withOpacity(0.1) : AppTheme.emerald50,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(LucideIcons.type, size: 20, color: iconColor),
                      ),
                      const SizedBox(width: 15),
                      Text("Saiz Teks", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: textColor)),
                      const Spacer(),
                      Container(
                        decoration: BoxDecoration(
                          color: widget.isDarkMode ? Colors.black26 : Colors.grey[200],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.all(4),
                        child: Row(
                          children: [
                            _textSizeBtn("A", 0.85, widget.textScale == 0.85),
                            _textSizeBtn("A", 1.0, widget.textScale == 1.0),
                            _textSizeBtn("A", 1.15, widget.textScale == 1.15),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),
            _buildSectionHeader("BUNYI", textColor),
            _buildCard(
              cardColor,
              children: [
                _buildSwitchRow("Muzik Latar", LucideIcons.music, bgMusic, (val) => setState(() => bgMusic = val), textColor, iconColor),
                Divider(height: 1, indent: 50, color: textColor.withOpacity(0.1)),
                _buildSwitchRow("Bunyi Notifikasi", LucideIcons.bell, notifSound, (val) => setState(() => notifSound = val), textColor, iconColor),
                if (notifSound) ...[
                  Divider(height: 1, indent: 50, color: textColor.withOpacity(0.1)),
                  Padding(
                    padding: const EdgeInsets.only(top: 16, bottom: 8),
                    child: Row(
                      children: [
                        Icon(LucideIcons.volume_2, size: 20, color: iconColor.withOpacity(0.7)),
                        const SizedBox(width: 15),
                        Expanded(
                          child: Slider(
                            value: volume,
                            activeColor: AppTheme.emerald500,
                            inactiveColor: widget.isDarkMode ? Colors.white10 : AppTheme.emerald100,
                            onChanged: (val) => setState(() => volume = val),
                          ),
                        ),
                      ],
                    ),
                  )
                ]
              ],
            ),

            const SizedBox(height: 25),
            _buildSectionHeader("NOTIFIKASI", textColor),
            _buildCard(
              cardColor,
              children: [
                _buildSwitchRow("Peringatan Zakat", LucideIcons.wallet, zakatReminder, (val) => setState(() => zakatReminder = val), textColor, iconColor),
                Divider(height: 1, indent: 50, color: textColor.withOpacity(0.1)),
                _buildSwitchRow("Peringatan Checklist", LucideIcons.list_checks, checklistReminder, (val) => setState(() => checklistReminder = val), textColor, iconColor),
              ],
            ),

            const SizedBox(height: 25),
            _buildSectionHeader("UMUM", textColor),
            _buildCard(
              cardColor,
              children: [
                // "Tentang Aplikasi" removed from here
                _buildNavRow("Dasar Privasi", LucideIcons.shield, textColor, iconColor),
                Divider(height: 1, indent: 50, color: textColor.withOpacity(0.1)),
                _buildNavRow("Terma & Syarat", LucideIcons.file_text, textColor, iconColor),
              ],
            ),

            const SizedBox(height: 30),
            Center(
              child: Text(
                "Versi 1.0.0",
                style: TextStyle(color: textColor.withOpacity(0.5), fontSize: 12),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _textSizeBtn(String label, double value, bool isSelected) {
    double size = value == 0.85 ? 14 : (value == 1.15 ? 20 : 17);
    return GestureDetector(
      onTap: () => widget.onTextScaleChanged(value),
      child: Container(
        width: 40,
        height: 35,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          boxShadow: isSelected ? [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4)] : [],
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: size,
            fontWeight: FontWeight.bold,
            color: isSelected ? Colors.black : Colors.grey,
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, Color color) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(bottom: 10, left: 10),
      child: Text(
        title,
        style: TextStyle(
          color: color.withOpacity(0.6),
          fontSize: 12,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildCard(Color color, {required List<Widget> children}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Column(children: children),
    );
  }

  Widget _buildSwitchRow(String title, IconData icon, bool value, ValueChanged<bool> onChanged, Color textColor, Color iconColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: widget.isDarkMode ? Colors.white.withOpacity(0.1) : AppTheme.emerald50,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 20, color: iconColor),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: textColor)),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeThumbColor: AppTheme.emerald500,
          ),
        ],
      ),
    );
  }

  Widget _buildNavRow(String title, IconData icon, Color textColor, Color iconColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: widget.isDarkMode ? Colors.white.withOpacity(0.1) : AppTheme.emerald50,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 20, color: iconColor),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: textColor)),
          ),
          Icon(Icons.chevron_right, color: textColor.withOpacity(0.4)),
        ],
      ),
    );
  }
}