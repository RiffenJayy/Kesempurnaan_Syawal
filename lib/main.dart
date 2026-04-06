import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:hijri/hijri_calendar.dart';

import 'theme.dart';
import 'components/raya_decorations.dart';

// Import Pages
import 'pages/zakat_page.dart';
import 'pages/adab_page.dart';
import 'pages/solat_page.dart';
import 'pages/resipi_page.dart';
import 'pages/checklist_page.dart';
import 'pages/faq_page.dart';
import 'pages/settings_page.dart';
import 'pages/landing_page.dart';
import 'pages/meal_planner_page.dart';

void main() {
  runApp(const MyApp());
}

// 1. MY APP
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isDarkMode = false;
  double _textScale = 1.0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kesempurnaan Syawal',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        primaryColor: AppTheme.emerald600,
        textTheme: GoogleFonts.interTextTheme(),
        brightness: _isDarkMode ? Brightness.dark : Brightness.light,
      ),
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: TextScaler.linear(_textScale),
          ),
          child: child!,
        );
      },
      home: AppRoot(
        isDarkMode: _isDarkMode,
        onThemeChanged: (val) => setState(() => _isDarkMode = val),
        textScale: _textScale,
        onTextScaleChanged: (val) => setState(() => _textScale = val),
      ),
    );
  }
}

// 2. APP ROOT
class AppRoot extends StatefulWidget {
  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;
  final double textScale;
  final ValueChanged<double> onTextScaleChanged;

  const AppRoot({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged,
    required this.textScale,
    required this.onTextScaleChanged,
  });

  @override
  State<AppRoot> createState() => _AppRootState();
}

class _AppRootState extends State<AppRoot> {
  bool _showLanding = true;

  // --- GLOBAL DATA STATE ---
  final List<Map<String, dynamic>> _checklistItems = [
    {'text': 'Bayar Zakat Fitrah', 'date': '29 Ramadhan', 'completed': false},
    {'text': 'Mandi Sunat Aidilfitri', 'date': '1 Syawal', 'completed': false},
    {'text': 'Solat Sunat Aidilfitri', 'date': '1 Syawal', 'completed': false},
  ];

  void _addChecklistItem(String text, DateTime date) {
    setState(() {
      _checklistItems.add({
        'text': text,
        'date': DateFormat('d MMM').format(date),
        'completed': false,
      });
    });
  }

  void _toggleChecklistItem(int index) {
    setState(() {
      _checklistItems[index]['completed'] = !_checklistItems[index]['completed'];
    });
  }

  void _deleteChecklistItem(int index) {
    setState(() {
      _checklistItems.removeAt(index);
    });
  }

  final Set<String> _bookmarkedRecipes = {};

  void _toggleRecipeBookmark(String id) {
    setState(() {
      if (_bookmarkedRecipes.contains(id)) {
        _bookmarkedRecipes.remove(id);
      } else {
        _bookmarkedRecipes.add(id);
      }
    });
  }

  // --- MEAL PLAN STATE ---
  final Map<DateTime, List<String>> _mealPlan = {};

  void _addToMealPlan(DateTime date, String recipeId) {
    setState(() {
      final d = DateTime(date.year, date.month, date.day);
      if (_mealPlan.containsKey(d)) {
        _mealPlan[d]!.add(recipeId);
      } else {
        _mealPlan[d] = [recipeId];
      }
    });
  }

  void _removeFromMealPlan(DateTime date, String recipeId) {
    setState(() {
      if (_mealPlan.containsKey(date)) {
        _mealPlan[date]!.remove(recipeId);
        if (_mealPlan[date]!.isEmpty) {
          _mealPlan.remove(date);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_showLanding) {
      return LandingPage(
        onFinished: () => setState(() => _showLanding = false),
      );
    }
    
    return MainScreen(
      isDarkMode: widget.isDarkMode,
      onThemeChanged: widget.onThemeChanged,
      textScale: widget.textScale,
      onTextScaleChanged: widget.onTextScaleChanged,
      checklistItems: _checklistItems,
      onAddChecklist: _addChecklistItem,
      onToggleChecklist: _toggleChecklistItem,
      onDeleteChecklist: _deleteChecklistItem,
      bookmarkedRecipeIds: _bookmarkedRecipes,
      onToggleRecipeBookmark: _toggleRecipeBookmark,
      mealPlan: _mealPlan,
      onAddToMealPlan: _addToMealPlan,
      onRemoveFromMealPlan: _removeFromMealPlan,
    );
  }
}

// 3. MAIN SCREEN
class MainScreen extends StatefulWidget {
  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;
  final double textScale;
  final ValueChanged<double> onTextScaleChanged;
  
  final List<Map<String, dynamic>> checklistItems;
  final Function(String, DateTime) onAddChecklist;
  final Function(int) onToggleChecklist;
  final Function(int) onDeleteChecklist;

  final Set<String> bookmarkedRecipeIds;
  final Function(String) onToggleRecipeBookmark;

  final Map<DateTime, List<String>> mealPlan;
  final Function(DateTime, String) onAddToMealPlan;
  final Function(DateTime, String) onRemoveFromMealPlan;

  const MainScreen({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged,
    required this.textScale,
    required this.onTextScaleChanged,
    required this.checklistItems,
    required this.onAddChecklist,
    required this.onToggleChecklist,
    required this.onDeleteChecklist,
    required this.bookmarkedRecipeIds,
    required this.onToggleRecipeBookmark,
    required this.mealPlan,
    required this.onAddToMealPlan,
    required this.onRemoveFromMealPlan,
  });

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  String activePage = 'home';
  int activeFooterIndex = 0;
  
  DateTime currentTime = DateTime.now();
  String hijriDateStr = "Loading..."; 
  int daysUntilSyawal = 0;          
  bool hasPaidZakat = false; 

  @override
  void initState() {
    super.initState();
    _updateTime(); 
    Stream.periodic(const Duration(seconds: 1)).listen((_) {
      if (mounted) _updateTime();
    });
  }

  void _updateTime() {
    final now = DateTime.now();
    final hijri = HijriCalendar.fromDate(now);
    const List<String> malayMonths = ["Muharram", "Safar", "Rabiulawal", "Rabiulakhir", "Jamadilawal", "Jamadilakhir", "Rejab", "Syaaban", "Ramadhan", "Syawal", "Zulkaedah", "Zulhijjah"];
    HijriCalendar syawalDate = HijriCalendar();
    syawalDate.hYear = hijri.hYear; syawalDate.hMonth = 10; syawalDate.hDay = 1;
    DateTime syawalGreg = syawalDate.hijriToGregorian(syawalDate.hYear, 10, 1);
    DateTime nowMidnight = DateTime(now.year, now.month, now.day);
    if (syawalGreg.isBefore(nowMidnight)) {
       syawalDate.hYear = hijri.hYear + 1;
       syawalGreg = syawalDate.hijriToGregorian(syawalDate.hYear, 10, 1);
    }
    int diffDays = syawalGreg.difference(nowMidnight).inDays;
    setState(() {
      currentTime = now;
      hijriDateStr = "${hijri.hDay} ${malayMonths[hijri.hMonth - 1]} ${hijri.hYear}H";
      daysUntilSyawal = diffDays;
    });
  }

  String formatTime(DateTime time) => DateFormat('hh:mm:ss').format(time);
  String formatAmPm(DateTime time) => DateFormat('a').format(time).replaceAll('PM', 'PTG').replaceAll('AM', 'PG');
  String formatDate(DateTime time) => DateFormat('EEEE, d MMMM yyyy').format(time);

  // --- APP INFO DIALOG ---
  void _showAppInfo() {
    showDialog(
      context: context,
      builder: (context) {
        final isDark = widget.isDarkMode;
        final textColor = isDark ? Colors.white : AppTheme.emerald950;
        final bgColor = isDark ? AppTheme.emerald900 : Colors.white;

        return Dialog(
          backgroundColor: bgColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(LucideIcons.book_open_check, size: 48, color: AppTheme.emerald500),
                const SizedBox(height: 16),
                Text(
                  "Tentang Aplikasi",
                  style: TextStyle(
                    fontSize: 20, 
                    fontWeight: FontWeight.bold, 
                    color: textColor
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  "Aplikasi ini dibangunkan berdasarkan rujukan daripada buku terbitan Murtadha Dakwah Centre (MADAD):",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: textColor.withOpacity(0.8)),
                ),
                const SizedBox(height: 20),
                _buildBookCredit("Perfect Syawal", "Ustaz Mohammad Yaakub Yusra", isDark),
                const SizedBox(height: 10),
                _buildBookCredit("30 Aneka Resepi Syawal", "Puan Noraini Binti Ahmad & Team", isDark),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.emerald600,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))
                    ),
                    onPressed: () => Navigator.pop(context),
                    child: const Text("Tutup", style: TextStyle(color: Colors.white)),
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildBookCredit(String title, String author, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark ? Colors.black26 : AppTheme.emerald50,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          const Icon(LucideIcons.book, size: 18, color: AppTheme.emerald600),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(fontWeight: FontWeight.bold, color: isDark ? Colors.white : AppTheme.emerald950)),
                Text(author, style: TextStyle(fontSize: 10, color: isDark ? Colors.white70 : Colors.grey[700])),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // ROUTING
    if (activePage == 'zakat') {
      return ZakatPage(
        daysRemaining: daysUntilSyawal, 
        onBack: () => setState(() => activePage = 'home'),
        hasPaidZakat: hasPaidZakat,
        onStatusChanged: (value) => setState(() => hasPaidZakat = value ?? false),
      );
    }
    if (activePage == 'settings') {
      return SettingsPage(
        onBack: () => setState(() { activePage = 'home'; activeFooterIndex = 0; }),
        isDarkMode: widget.isDarkMode,
        onThemeChanged: widget.onThemeChanged,
        textScale: widget.textScale,
        onTextScaleChanged: widget.onTextScaleChanged,
      );
    }
    if (activePage == 'checklist') {
      return ChecklistPage(
        onBack: () => setState(() => activePage = 'home'),
        items: widget.checklistItems,
        onAdd: widget.onAddChecklist,
        onToggle: widget.onToggleChecklist,
        onDelete: widget.onDeleteChecklist,
        isDarkMode: widget.isDarkMode,
      );
    }
    if (activePage == 'resipi') {
      return ResipiPage(
        onBack: () => setState(() => activePage = 'home'),
        bookmarkedIds: widget.bookmarkedRecipeIds,
        onToggleBookmark: widget.onToggleRecipeBookmark,
        isDarkMode: widget.isDarkMode,
        onOpenMealPlanner: () => setState(() => activePage = 'meal_planner'),
        onAddToMealPlan: widget.onAddToMealPlan,
      );
    }
    if (activePage == 'meal_planner') {
      return MealPlannerPage(
        onBack: () => setState(() => activePage = 'resipi'),
        mealPlan: widget.mealPlan,
        onRemoveFromPlan: widget.onRemoveFromMealPlan,
        isDarkMode: widget.isDarkMode,
      );
    }
    if (activePage == 'adab') return AdabPage(onBack: () => setState(() => activePage = 'home'));
    if (activePage == 'solat') return SolatPage(onBack: () => setState(() => activePage = 'home'));
    if (activePage == 'faq') return FaqPage(onBack: () => setState(() => activePage = 'home'));

    // --- VISUALS ---
    final List<Color> overlayColors = widget.isDarkMode 
        ? [AppTheme.emerald950.withOpacity(0.95), AppTheme.emerald900.withOpacity(0.9)] 
        : [AppTheme.emerald950.withOpacity(0.4), AppTheme.emerald800.withOpacity(0.2), AppTheme.emerald100.withOpacity(0.7)];
    final glassStyle = widget.isDarkMode ? AppTheme.glassDecorationDark : AppTheme.glassDecoration;
    final textColor = widget.isDarkMode ? Colors.white : AppTheme.emerald950;

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                image: DecorationImage(image: NetworkImage('https://images.unsplash.com/photo-1681597087914-84eb955855a5?ixlib=rb-4.1.0&q=80&w=1080'), fit: BoxFit.cover),
              ),
            ),
          ),
          Positioned.fill(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 500),
              decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: overlayColors)),
            ),
          ),
          const RayaDecorations(),
          SafeArea(
            child: Column(
              children: [
                _buildHeader(), // Now includes the Info Button
                const SizedBox(height: 10),
                SizedBox(
                  height: 250,
                  child: CarouselSlider(
                    options: CarouselOptions(scrollDirection: Axis.vertical, viewportFraction: 1.0, autoPlay: true, autoPlayInterval: const Duration(seconds: 5)),
                    items: [
                      _buildClockWidget(glassStyle),
                      _buildZakatWidget(glassStyle),
                      _buildChecklistWidget(glassStyle),
                      _buildQuoteWidget(glassStyle),
                    ],
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 10, 24, 100),
                    child: GridView.count(
                      crossAxisCount: 2, mainAxisSpacing: 16, crossAxisSpacing: 16, childAspectRatio: 1.0,
                      children: [
                        _buildGridButton("Adab &\nAkhlak", LucideIcons.book_open, 3, () => setState(() => activePage = 'adab'), glassStyle, textColor),
                        _buildGridButton("Zakat &\nKewangan", LucideIcons.wallet, -3, () => setState(() => activePage = 'zakat'), glassStyle, textColor),
                        _buildGridButton("Solat &\nDoa", LucideIcons.sparkles, 3, () => setState(() => activePage = 'solat'), glassStyle, textColor),
                        _buildGridButton("Resipi\nSyawal", LucideIcons.utensils, -3, () => setState(() => activePage = 'resipi'), glassStyle, textColor),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Align(alignment: Alignment.bottomCenter, child: _buildBottomNav()),
        ],
      ),
    );
  }

  // --- HEADER WIDGET (With Info Button) ---
  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
      decoration: const BoxDecoration(
        gradient: LinearGradient(colors: [AppTheme.emerald950, AppTheme.emerald900]),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
        boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 10)],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Text(
            "Kesempurnaan Syawal",
            textAlign: TextAlign.center,
            style: AppTheme.fontTitle.copyWith(color: AppTheme.emerald50, fontSize: 24, fontWeight: FontWeight.bold, letterSpacing: 0.5),
          ),
          Positioned(
            right: 0,
            child: GestureDetector(
              onTap: _showAppInfo,
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(LucideIcons.info, color: AppTheme.emerald200, size: 20),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildClockWidget(BoxDecoration decoration) {
    BoxDecoration finalDeco = widget.isDarkMode ? decoration : AppTheme.glassDecoration.copyWith(
      gradient: AppTheme.cardGradient,
      color: null,
      boxShadow: [BoxShadow(color: AppTheme.emerald900.withOpacity(0.2), blurRadius: 10)]
    );

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      decoration: finalDeco,
      child: Stack(
        children: [
          Positioned(top: -20, right: -20, child: Container(width: 100, height: 100, decoration: BoxDecoration(color: Colors.white.withOpacity(0.05), borderRadius: BorderRadius.circular(30)))),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(formatTime(currentTime).split(' ')[0], style: const TextStyle(fontSize: 56, fontWeight: FontWeight.bold, color: Colors.white, height: 1)),
                  const SizedBox(width: 5),
                  Text(formatAmPm(currentTime), style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppTheme.emerald200.withOpacity(0.8))),
                ],
              ),
              Text(formatDate(currentTime).toUpperCase(), style: TextStyle(color: AppTheme.emerald100.withOpacity(0.7), fontSize: 12, letterSpacing: 2, fontWeight: FontWeight.w500)),
              const SizedBox(height: 15),
              Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                 Expanded(child: Container(height: 1, color: Colors.white.withOpacity(0.1))),
                 Container(margin: const EdgeInsets.symmetric(horizontal: 10), width: 6, height: 6, decoration: const BoxDecoration(color: AppTheme.emerald200, shape: BoxShape.circle)),
                 Expanded(child: Container(height: 1, color: Colors.white.withOpacity(0.1))),
              ]),
              const SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(LucideIcons.calendar, color: AppTheme.emerald200, size: 16),
                  const SizedBox(width: 8),
                  const Text("HIJRIAH", style: TextStyle(color: AppTheme.emerald200, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1)),
                  const SizedBox(width: 8),
                  Text(hijriDateStr, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                ],
              )
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildZakatWidget(BoxDecoration decoration) {
    bool isPaid = hasPaidZakat;
    BoxDecoration finalDeco = widget.isDarkMode ? decoration : AppTheme.glassDecoration.copyWith(
      gradient: isPaid ? const LinearGradient(colors: [AppTheme.emerald900, AppTheme.emerald950]) : AppTheme.cardGradient,
      color: null
    );

    return GestureDetector(
      onTap: () => setState(() => activePage = 'zakat'),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
        padding: const EdgeInsets.all(24),
        decoration: finalDeco,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
             Row(
               children: [
                 Container(
                   padding: const EdgeInsets.all(10),
                   decoration: BoxDecoration(
                     color: isPaid ? AppTheme.emerald500.withOpacity(0.2) : Colors.white.withOpacity(0.1), 
                     shape: BoxShape.circle
                   ),
                   child: Icon(LucideIcons.bell_ring, color: isPaid ? AppTheme.emerald400 : Colors.white, size: 20),
                 ),
                 const SizedBox(width: 12),
                 const Text("Peringatan Zakat", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
               ],
             ),
             Expanded(
               child: Center(
                 child: isPaid 
                  ? Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                         Container(
                           padding: const EdgeInsets.all(12),
                           decoration: BoxDecoration(
                             gradient: const LinearGradient(colors: [AppTheme.emerald400, AppTheme.emerald600]),
                             shape: BoxShape.circle,
                             border: Border.all(color: AppTheme.emerald300, width: 2),
                           ),
                           child: const Icon(Icons.check, color: Colors.white, size: 30),
                         ),
                         const SizedBox(height: 10),
                         const Text("Alhamdulillah", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20)),
                         const Text("Zakat Fitrah Ditunaikan", style: TextStyle(color: AppTheme.emerald200, fontSize: 12)),
                      ],
                    )
                  : Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.baseline,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Text("$daysUntilSyawal", style: const TextStyle(color: Colors.white, fontSize: 48, fontWeight: FontWeight.bold, height: 1)),
                            const SizedBox(width: 8),
                            const Text("hari lagi", style: TextStyle(color: AppTheme.emerald200, fontSize: 18, fontWeight: FontWeight.w500)),
                          ],
                        ),
                        const SizedBox(height: 15),
                        const Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                           Text("Sekarang", style: TextStyle(color: AppTheme.emerald200, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1)),
                           Text("1 Syawal", style: TextStyle(color: AppTheme.emerald200, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1)),
                        ]),
                        const SizedBox(height: 5),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: LinearProgressIndicator(
                            value: (30 - (daysUntilSyawal > 30 ? 0 : daysUntilSyawal)) / 30, 
                            backgroundColor: Colors.black26, 
                            color: AppTheme.emerald400, 
                            minHeight: 8
                          ),
                        ),
                      ],
                    ),
               ),
             ),
          ],
        ),
      ),
    );
  }

  Widget _buildChecklistWidget(BoxDecoration decoration) {
    int completedCount = widget.checklistItems.where((i) => i['completed'] == true).length;
    BoxDecoration finalDeco = widget.isDarkMode ? decoration : AppTheme.glassDecoration.copyWith(
        gradient: AppTheme.cardGradient, 
        color: null
    );

    return GestureDetector(
      onTap: () => setState(() => activePage = 'checklist'),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
        padding: const EdgeInsets.all(24),
        decoration: finalDeco,
        child: Column(
          children: [
             Row(
               mainAxisAlignment: MainAxisAlignment.spaceBetween,
               children: [
                 Row(
                   children: [
                     Container(
                       padding: const EdgeInsets.all(10),
                       decoration: BoxDecoration(color: Colors.white.withOpacity(0.1), shape: BoxShape.circle),
                       child: const Icon(LucideIcons.list_checks, color: Colors.white, size: 20),
                     ),
                     const SizedBox(width: 12),
                     const Text("Checklist", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                   ],
                 ),
                 Container(
                   padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                   decoration: BoxDecoration(color: Colors.white.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                   child: Text("$completedCount/${widget.checklistItems.length}", style: const TextStyle(color: AppTheme.emerald100, fontSize: 12, fontWeight: FontWeight.bold)),
                 )
               ],
             ),
             const Spacer(),
             ...widget.checklistItems.take(3).map((item) => Padding(
               padding: const EdgeInsets.only(bottom: 8),
               child: Row(
                 children: [
                   Container(
                     width: 18, height: 18,
                     decoration: BoxDecoration(
                       color: item['completed'] ? AppTheme.emerald400 : Colors.white.withOpacity(0.05),
                       borderRadius: BorderRadius.circular(5),
                       border: Border.all(color: item['completed'] ? AppTheme.emerald400 : AppTheme.emerald200.withOpacity(0.3)),
                     ),
                     child: item['completed'] ? const Icon(Icons.check, size: 14, color: AppTheme.emerald950) : null,
                   ),
                   const SizedBox(width: 10),
                   Expanded(
                     child: Text(item['text'], 
                       overflow: TextOverflow.ellipsis,
                       style: TextStyle(
                         color: item['completed'] ? Colors.white.withOpacity(0.5) : Colors.white, 
                         decoration: item['completed'] ? TextDecoration.lineThrough : null, 
                         fontSize: 13
                       )
                     ),
                   ),
                 ],
               ),
             )),
             const SizedBox(height: 4),
             Row(
               mainAxisAlignment: MainAxisAlignment.center,
               children: [
                 Text("Lihat Semua", style: TextStyle(color: AppTheme.emerald200.withOpacity(0.7), fontSize: 10, fontWeight: FontWeight.bold)),
                 Icon(Icons.chevron_right, color: AppTheme.emerald200.withOpacity(0.7), size: 14)
               ],
             )
          ],
        ),
      ),
    );
  }

  Widget _buildQuoteWidget(BoxDecoration decoration) {
    BoxDecoration finalDeco = widget.isDarkMode ? decoration : AppTheme.glassDecoration.copyWith(
        gradient: AppTheme.cardGradient, 
        color: null
    );

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      padding: const EdgeInsets.all(24),
      decoration: finalDeco,
      child: Stack(
        children: [
          Positioned(top: -10, left: -10, child: Text("“", style: TextStyle(fontSize: 80, color: Colors.white.withOpacity(0.05), fontFamily: 'Serif', height: 1))),
          Positioned(bottom: -30, right: -10, child: Text("”", style: TextStyle(fontSize: 80, color: Colors.white.withOpacity(0.05), fontFamily: 'Serif', height: 1))),
          Column(
            children: [
              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(LucideIcons.sparkles, color: AppTheme.emerald300, size: 14),
                  SizedBox(width: 8),
                  Text("AYAT PILIHAN", style: TextStyle(color: AppTheme.emerald200, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 2)),
                  SizedBox(width: 8),
                  Icon(LucideIcons.sparkles, color: AppTheme.emerald300, size: 14),
                ],
              ),
              const Spacer(),
              Text(
                "رَبَّنَا آتِنَا فِي الدُّنْيَا حَسَنَةً",
                textAlign: TextAlign.center,
                textDirection: ui.TextDirection.rtl, 
                style: GoogleFonts.amiri(fontSize: 26, color: Colors.white, height: 1.5, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Container(width: 40, height: 1, color: AppTheme.emerald400.withOpacity(0.5)),
              const SizedBox(height: 10),
              Text(
                '"Ya Tuhan kami, berilah kami kebaikan di dunia..."',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppTheme.emerald100.withOpacity(0.9), fontSize: 12, fontStyle: FontStyle.italic),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(color: Colors.black.withOpacity(0.2), borderRadius: BorderRadius.circular(20)),
                child: const Text("Al-Baqarah: 201", style: TextStyle(color: AppTheme.emerald300, fontSize: 9, fontWeight: FontWeight.bold, letterSpacing: 1)),
              )
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildGridButton(String title, IconData icon, double rotationAngle, VoidCallback onTap, BoxDecoration glassStyle, Color textColor) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(32),
        child: BackdropFilter(
          filter: ui.ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            decoration: glassStyle,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Transform.rotate(
                  angle: rotationAngle * (3.14159 / 180),
                  child: Container(
                    width: 60, height: 60,
                    decoration: BoxDecoration(
                      color: widget.isDarkMode ? AppTheme.emerald900 : AppTheme.emerald50,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0,4))]
                    ),
                    child: Icon(icon, color: widget.isDarkMode ? AppTheme.emerald400 : AppTheme.emerald700, size: 28),
                  ),
                ),
                const SizedBox(height: 16),
                Text(title, textAlign: TextAlign.center, style: TextStyle(color: textColor, fontWeight: FontWeight.bold, fontSize: 13, height: 1.2)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
      decoration: BoxDecoration(
        color: widget.isDarkMode ? AppTheme.emerald950.withOpacity(0.95) : Colors.white.withOpacity(0.95),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20, offset: const Offset(0, -5))],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _navItem(LucideIcons.house, "Home", 0, () => setState(() => activePage = 'home')),
          _navItem(LucideIcons.list_checks, "Checklist", 1, () => setState(() => activePage = 'checklist')),
          _navItem(Icons.help_outline, "FAQ", 2, () => setState(() => activePage = 'faq')),
          _navItem(LucideIcons.settings, "Tetapan", 3, () => setState(() => activePage = 'settings')),
        ],
      ),
    );
  }

  Widget _navItem(IconData icon, String label, int index, VoidCallback onTap) {
    bool isActive = activeFooterIndex == index || (index == 3 && activePage == 'settings') || (index == 0 && activePage == 'home');
    Color activeColor = widget.isDarkMode ? AppTheme.emerald400 : AppTheme.emerald700;
    Color inactiveColor = widget.isDarkMode ? Colors.white54 : Colors.grey[400]!;

    return GestureDetector(
      onTap: () {
        setState(() => activeFooterIndex = index);
        onTap();
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.all(5),
            decoration: isActive 
              ? BoxDecoration(color: widget.isDarkMode ? AppTheme.emerald900 : AppTheme.emerald100, borderRadius: BorderRadius.circular(12)) 
              : BoxDecoration(color: Colors.transparent, borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, size: 24, color: isActive ? activeColor : inactiveColor),
          ),
          const SizedBox(height: 4),
          Text(label, style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: isActive ? activeColor : inactiveColor)),
        ],
      ),
    );
  }
}