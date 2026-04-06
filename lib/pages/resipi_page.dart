import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:intl/intl.dart';
import '../theme.dart';

// --- DATA MODEL ---
class Recipe {
  final String id;
  final String title;
  final String category; // 'Biskut', 'Lauk', 'Nasi'
  final List<String> ingredients;
  final List<String> instructions;

  Recipe({
    required this.id,
    required this.title,
    required this.category,
    required this.ingredients,
    required this.instructions,
  });
}

// --- RECIPE DATABASE (30 Recipes) ---
final List<Recipe> allRecipes = [
  // --- KUIH & BISKUT RAYA ---
  Recipe(
    id: '1',
    title: 'Ferrero Malaysia',
    category: 'Biskut',
    ingredients: ['Almond nibs', 'Coklat Beryl\'s'],
    instructions: [
      'Sangai (goreng tanpa minyak) almond hingga masak atau keperangan.',
      'Cairkan coklat masakan secara double boiler.',
      'Satukan almond yang telah disangai dengan coklat.',
      'Gaul rata kemudian masukkan ke dalam paper cup.',
      'Tips: Sebelum satukan pastikan almond dan coklat sejuk.'
    ],
  ),
  Recipe(
    id: '2',
    title: 'Popia Nestum',
    category: 'Biskut',
    ingredients: [
      '1 bungkus kulit popia',
      '1 cawan nestum (kisar halus)',
      '1/2 cawan horlicks',
      '1/2 cawan gula halus',
      'Gam: 2 sudu besar tepung & 1/4 cawan air'
    ],
    instructions: [
      'Bancuh tepung bersama air untuk gam.',
      'Gulung kulit popia guna lidi/chopstick. Tinggalkan ruang di tengah.',
      'Gam hujung kulit popia. Gunting menyerong (jarak 1.5cm).',
      'Goreng sehingga kekuningan.',
      'Tabur dengan nestum, gula dan horlicks. Gaul sebati.'
    ],
  ),
  Recipe(
    id: '3',
    title: 'Cornflakes Madu',
    category: 'Biskut',
    ingredients: [
      '1 ketul buttercup',
      '1 cawan gula perang',
      '500gm cornflakes',
      '10 sudu makan madu'
    ],
    instructions: [
      'Cairkan buttercup dengan gula perang. Tutup api bila cair.',
      'Masukkan madu dan kacau rata.',
      'Masukkan cornflakes dan gaul rata.',
      'Sudukan ke dalam cawan kertas. Hias ikut suka.',
      'Bakar 150°C selama 10 minit.'
    ],
  ),
  Recipe(
    id: '4',
    title: 'Cornflakes Coklat',
    category: 'Biskut',
    ingredients: ['200gm bijirin cornflakes', '150gm bubble rice', '1 bar coklat masakan'],
    instructions: [
      'Sangai cornflakes dan bubble rice berasingan.',
      'Cairkan coklat masakan (double boiler).',
      'Masukkan bijirin ke dalam coklat cair, gaul rata.',
      'Sudukan ke dalam cawan kertas dan biarkan sejuk.'
    ],
  ),
  Recipe(
    id: '5',
    title: 'Biskut Sarang Semut',
    category: 'Biskut',
    ingredients: ['250gm butter/marjerin', '1 cawan tepung gandum', '1 cawan tepung jagung', '2 cawan tepung kastard', '1 cawan gula halus', '1 biji kuning telur', 'Esen vanilla & Coklat Rice'],
    instructions: [
      'Pukul gula dan butter hingga kembang.',
      'Masukkan kuning telur dan esen vanilla.',
      'Masukkan 3 jenis tepung, gaul jadi doh.',
      'Parut doh, masukkan dalam paper cup.',
      'Tabur coklat rice. Bakar 180°C selama 25 minit.'
    ],
  ),
  Recipe(
    id: '6',
    title: 'Almond London',
    category: 'Biskut',
    ingredients: ['500g butter', '150g gula aising', '2 biji kuning telur', '1 cawan serbuk badam', '900g tepung gandum', 'Badam biji (disangai)', 'Salutan: Coklat Beryl\'s & Almond nibs'],
    instructions: [
      'Satukan butter, gula, telur, minyak, esen. Kacau sebati.',
      'Masukkan bahan kering. Uli jadi doh.',
      'Isikan badam dalam doh, bentukkan bujur.',
      'Bakar 170°C (20-25 min).',
      'Celup coklat cair, tabur almond nibs.'
    ],
  ),
  Recipe(
    id: '7',
    title: 'Biskut Semperit',
    category: 'Biskut',
    ingredients: ['250gm butter', '2 biji kuning telur', '1 cawan gula aising', '1 cawan tepung jagung', '1 1/2 cawan tepung kastard', '1/2 cawan tepung gandum', 'Ceri merah'],
    instructions: [
      'Kacau butter, gula, telur & esen vanilla sebati.',
      'Masukkan tepung sedikit demi sedikit, uli jadi doh.',
      'Terap guna acuan semperit, hias dengan ceri.',
      'Bakar 180°C selama 15-20 minit.'
    ],
  ),
  Recipe(
    id: '8',
    title: 'Biskut Makmur',
    category: 'Biskut',
    ingredients: ['1 tin kecil ghee (cairkan)', 'Tepung secukupnya (goreng tanpa minyak)', 'Inti: Kacang tanah goreng tumbuk, gula, susu tepung', 'Salut: Gula halus & susu tepung'],
    instructions: [
      'Campur ghee, gula, bahan inti. Gaul sebati.',
      'Masukkan tepung goreng hingga doh tak melekat.',
      'Bulatkan doh.',
      'Bakar 150°C (10-15 min).',
      'Salut dengan gula dan susu tepung.'
    ],
  ),
  Recipe(
    id: '9',
    title: 'Tart Nenas',
    category: 'Biskut',
    ingredients: ['1 cawan mentega', '2 sudu besar minyak sapi', '2 cawan tepung gandum', '2 sudu besar tepung kastard', '1/2 cawan tepung jagung', 'Inti jem nenas'],
    instructions: [
      'Satukan mentega, gula, minyak sapi, esen.',
      'Masukkan telur dan pewarna kuning.',
      'Masukkan tepung, uli jadi doh.',
      'Terap acuan, letak inti nenas.',
      'Sapu kuning telur. Bakar 160-170°C (20-25 min).'
    ],
  ),
  Recipe(
    id: '10',
    title: 'Biskut Mazola',
    category: 'Biskut',
    ingredients: ['2 1/2 cawan tepung gandum', '1/2 cawan gula ising', '2 cawan kacang tanah kisar', '1 cawan minyak jagung'],
    instructions: [
      'Satukan tepung, gula, kacang.',
      'Tuang minyak jagung sedikit demi sedikit hingga jadi doh.',
      'Bulatkan, sapu kuning telur, letak kacang hiasan.',
      'Bakar 150-180°C (20-25 min).'
    ],
  ),
  Recipe(
    id: '11',
    title: 'Biskut Nestum',
    category: 'Biskut',
    ingredients: ['250g mentega', '250g tepung gandum', '40g nestum kisar', '130g tepung jagung', '120g gula aising'],
    instructions: [
      'Putar mentega dan gula aising.',
      'Masukkan tepung dan nestum, gaul jadi doh.',
      'Bulatkan/terap acuan.',
      'Sapu kuning telur, tabur nestum.',
      'Bakar 170°C (20 min).'
    ],
  ),
  Recipe(
    id: '12',
    title: 'Biskut Jejari Oat',
    category: 'Biskut',
    ingredients: ['225g butter', '100g quaker oat', '250g tepung gandum', '2 sudu besar serbuk koko'],
    instructions: [
      'Putar gula dan butter.',
      'Masukkan telur dan esen.',
      'Masukkan tepung dan oat, uli sebati.',
      'Canai bentuk jejari.',
      'Bakar. Sejukkan dan salut susu tepung.'
    ],
  ),
  Recipe(
    id: '13',
    title: 'Marble Shortbread',
    category: 'Biskut',
    ingredients: ['300g mentega', '100g gula ising', '410g tepung gandum', 'Topping: Coklat masakan & White chocolate'],
    instructions: [
      'Gaul mentega dan gula. Masukkan tepung.',
      'Tekan padat dalam loyang.',
      'Bakar 180°C (25-30 min).',
      'Tuang coklat cair, lorek dengan white chocolate (marble).',
      'Sejukkan dan potong.'
    ],
  ),
  Recipe(
    id: '14',
    title: 'Biskut Buah Pinggang',
    category: 'Biskut',
    ingredients: ['2 cawan mentega', '1 cawan gula', '2 cawan tepung gandum', '2 cawan biskut marie blend', '1 cawan oat'],
    instructions: [
      'Putar mentega dan gula. Masukkan telur.',
      'Masukkan tepung, biskut marie, oat.',
      'Uli jadi doh, terap bentuk buah pinggang.',
      'Sapu kuning telur, tabur cornflakes.',
      'Bakar 180°C (10 min).'
    ],
  ),
  Recipe(
    id: '15',
    title: 'Rempeyek',
    category: 'Biskut',
    ingredients: ['2 cawan tepung beras', '1/2 kotak santan', 'Ikan bilis & Kacang tanah', 'Jintan manis & putih'],
    instructions: [
      'Bancuh tepung, telur, santan, rempah, garam.',
      'Panaskan minyak dan sudip.',
      'Letak adunan dalam sudip, letak kacang & bilis.',
      'Celup dalam minyak panas, biarkan tanggal.',
      'Goreng hingga kekuningan.'
    ],
  ),
  Recipe(
    id: '16',
    title: 'Rendang Ayam',
    category: 'Lauk',
    ingredients: ['1 ekor ayam', '1kg santan', '2 sudu besar kerisik', 'Daun kunyit', 'Bahan kisar (cili, bawang, serai, lengkuas)'],
    instructions: [
      'Tumis bahan kisar hingga pecah minyak.',
      'Masukkan ayam, masak hingga kecut.',
      'Masukkan santan, masak hingga pekat.',
      'Masukkan kerisik, garam, gula, asam keping.',
      'Tabur daun kunyit.'
    ],
  ),
  Recipe(
    id: '17',
    title: 'Ayam Masak Merah',
    category: 'Lauk',
    ingredients: ['1 ekor ayam (goreng separuh masak)', 'Cili kisar', 'Sos tomato', 'Susu cair', 'Bahan tumis (serai, bawang, halia)'],
    instructions: [
      'Tumis bahan kisar dan cili hingga pecah minyak.',
      'Masukkan sos, gula, garam.',
      'Masukkan ayam goreng.',
      'Masukkan sedikit susu cair.',
      'Hias dengan daun ketumbar.'
    ],
  ),
  Recipe(
    id: '18',
    title: 'Soto Ayam',
    category: 'Lauk',
    ingredients: ['1 ekor ayam', 'Rempah sup & kurma', 'Nasi Impit', 'Bahan Begedil (Kentang, daun sup)', 'Sambal Kicap'],
    instructions: [
      'Sup: Tumis rempah, masukkan ayam & air. Reneh hingga empuk.',
      'Sambal Kicap: Kisar cili padi goreng, bawang putih, kicap, limau.',
      'Begedil: Lenyek kentang goreng, gaul daun sup, celup telur, goreng.'
    ],
  ),
  Recipe(
    id: '19',
    title: 'Tomyam Campur',
    category: 'Lauk',
    ingredients: ['Udang/Sotong', 'Pes Tomyam', 'Serai, Daun Limau', 'Sayur (Lobak, Bunga Kubis)', 'Susu cair (opsional)'],
    instructions: [
      'Didihkan air dengan pes tomyam dan bahan aromatik.',
      'Masukkan lauk (udang/sotong) dan sayur.',
      'Perasakan dengan garam/gula.',
      'Tambah susu cair jika mahu tomyam putih.'
    ],
  ),
  Recipe(
    id: '20',
    title: 'Laksa Kedah',
    category: 'Lauk',
    ingredients: ['1kg Ikan Kembung (rebus & kisar)', 'Laksa beras', 'Cili kering, Belacan', 'Asam keping, Daun kesum', 'Ulaman'],
    instructions: [
      'Masak isi ikan kisar dengan bahan kisar (cili/bawang).',
      'Masukkan asam keping dan daun kesum. Masak lama hingga sebati.',
      'Hidang dengan laksa, telur rebus, dan ulam.'
    ],
  ),
  Recipe(
    id: '21',
    title: 'Mee Kari',
    category: 'Lauk',
    ingredients: ['Mee kuning', 'Ayam/Udang/Kerang', 'Rempah Kari Ayam', 'Santan', 'Tauhu pok, Fishball'],
    instructions: [
      'Tumis rempah kari hingga pecah minyak.',
      'Masukkan ayam, air, santan.',
      'Masukkan udang, kerang, tauhu.',
      'Perasakan. Hidang dengan mee celur.'
    ],
  ),
  Recipe(
    id: '22',
    title: 'Mee Kuah',
    category: 'Lauk',
    ingredients: ['Mee kuning', 'Udang & Ayam', 'Ubi keledek (rebus & lenyek)', 'Kacang tanah kisar', 'Sos cili/tomato'],
    instructions: [
      'Tumis bahan kisar. Masukkan air rebusan udang/ayam.',
      'Masukkan ubi keledek lenyek (untuk pekatkan).',
      'Masukkan udang/ayam, sos.',
      'Hidang dengan mee, sawi, telur rebus.'
    ],
  ),
  Recipe(
    id: '23',
    title: 'Bihun Sup',
    category: 'Lauk',
    ingredients: ['Bihun (rendam kunyit)', 'Sup Bunjut', 'Ayam', 'Sambal Merah (Cili kisar, cuka/asam)'],
    instructions: [
      'Rebus bihun dengan air kunyit.',
      'Masak sup ayam tumis darat.',
      'Sambal: Masak cili kisar, gula, cuka hingga pekat.',
      'Hidang dengan daun sup & bawang goreng.'
    ],
  ),
  Recipe(
    id: '24',
    title: 'Nasi Impit & Kuah Kacang',
    category: 'Nasi',
    ingredients: ['Nasi Impit: Beras, Air', 'Kuah Kacang: Kacang tanah goreng kisar, Cili kisar, Gula Melaka, Santan'],
    instructions: [
      'Nasi Impit: Masak nasi lembik, lenyek, tekan dalam bekas, sejukkan.',
      'Kuah: Tumis cili, masukkan kacang kisar, santan, gula melaka. Masak hingga pecah minyak.'
    ],
  ),
  Recipe(
    id: '25',
    title: 'Mee Bandung',
    category: 'Lauk',
    ingredients: ['Mee kuning', 'Daging', 'Udang', 'Sos Tiram', 'Kacang tanah (opsional)', 'Telur pecah'],
    instructions: [
      'Tumis cili kisar. Masukkan air rebusan daging.',
      'Masukkan daging, udang, sos.',
      'Pecahkan telur dalam kuah mendidih.',
      'Pekatkan dengan sedikit tepung jagung/ubi keledek.'
    ],
  ),
  Recipe(
    id: '26',
    title: 'Nasi Ayam',
    category: 'Nasi',
    ingredients: ['Ayam (rebus & goreng)', 'Beras (masak dengan air rebusan)', 'Sos Cili (cili, bawang putih, cuka)', 'Kicap'],
    instructions: [
      'Ayam: Rebus, perap kicap/madu, goreng sekejap.',
      'Nasi: Tumis rempah, masak beras dengan air rebusan ayam.',
      'Sos: Kisar cili, bawang putih, cuka, gula.',
      'Sup: Guna baki air rebusan, tambah daun sup.'
    ],
  ),
  Recipe(
    id: '27',
    title: 'Nasi Tomato',
    category: 'Nasi',
    ingredients: ['Beras Basmathi', 'Tomato Puri', 'Susu Cair', 'Rempah 4 sekawan', 'Minyak Sapi'],
    instructions: [
      'Tumis rempah 4 sekawan dengan minyak sapi.',
      'Masukkan tomato puri, susu cair, air.',
      'Masukkan beras, masak hingga kering.',
      'Hidang dengan Ayam Masak Merah & Acar Timun.'
    ],
  ),
  Recipe(
    id: '28',
    title: 'Nasi Beriyani',
    category: 'Nasi',
    ingredients: ['Beras Basmathi', 'Rempah Beriyani', 'Minyak Sapi', 'Susu Cair', 'Kismis/Gajus'],
    instructions: [
      'Tumis rempah beriyani & 4 sekawan.',
      'Masukkan beras, air, susu cair.',
      'Masak nasi. Bila kering, titis pewarna kuning/safron.',
      'Tabur kismis dan gajus.'
    ],
  ),
  Recipe(
    id: '29',
    title: 'Nasi Daging',
    category: 'Nasi',
    ingredients: ['Daging (rebus empuk)', 'Beras', 'Rempah Kurma', 'Air rebusan daging', 'Air Asam Kerisik'],
    instructions: [
      'Tumis rempah kurma. Masukkan air rebusan daging & daging.',
      'Masak nasi dengan kuah tersebut.',
      'Air Asam: Kisar cili, tomato, belacan, kerisik, air asam jawa.'
    ],
  ),
  Recipe(
    id: '30',
    title: 'Air Asam Kerisik',
    category: 'Lauk',
    ingredients: ['Cili merah & padi', 'Belacan', 'Tomato & Bawang besar (hiris)', 'Kerisik', 'Air asam jawa'],
    instructions: [
      'Kisar atau tumbuk cili dan belacan.',
      'Gaul dengan bahan hiris (tomato/bawang).',
      'Masukkan air asam jawa dan kerisik.',
      'Perasakan dengan garam dan gula.'
    ],
  ),
];

class ResipiPage extends StatefulWidget {
  final VoidCallback onBack;
  final Set<String> bookmarkedIds;
  final Function(String) onToggleBookmark;
  final bool isDarkMode;
  
  // MERGED: Meal Planner Props
  final VoidCallback onOpenMealPlanner;
  final Function(DateTime, String) onAddToMealPlan;

  const ResipiPage({
    super.key,
    required this.onBack,
    required this.bookmarkedIds,
    required this.onToggleBookmark,
    required this.isDarkMode,
    required this.onOpenMealPlanner,
    required this.onAddToMealPlan,
  });

  @override
  State<ResipiPage> createState() => _ResipiPageState();
}

class _ResipiPageState extends State<ResipiPage> {
  String searchQuery = '';
  String selectedFilter = 'Semua';
  bool showBookmarkedOnly = false;

  @override
  Widget build(BuildContext context) {
    // Colors
    final bgColor = widget.isDarkMode ? AppTheme.emerald950 : const Color(0xFFE8F5E9);
    final cardColor = widget.isDarkMode ? AppTheme.emerald900.withOpacity(0.8) : Colors.white;
    final textColor = widget.isDarkMode ? Colors.white : const Color(0xFF1B4D3E);
    final subTextColor = widget.isDarkMode ? Colors.white70 : Colors.grey[500];
    final iconColor = widget.isDarkMode ? AppTheme.emerald400 : const Color(0xFF1B4D3E);

    final filteredRecipes = allRecipes.where((recipe) {
      final matchesSearch = recipe.title.toLowerCase().contains(searchQuery.toLowerCase());
      final matchesFilter = selectedFilter == 'Semua' || recipe.category == selectedFilter;
      final matchesBookmark = !showBookmarkedOnly || widget.bookmarkedIds.contains(recipe.id);
      return matchesSearch && matchesFilter && matchesBookmark;
    }).toList();

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new, color: textColor),
          onPressed: widget.onBack,
        ),
        // STYLING: Fancy Title
        title: Text(
          "Resipi Syawal",
          style: AppTheme.fontTitle.copyWith(
            color: textColor,
            fontSize: 24,
            fontWeight: FontWeight.bold
          ),
        ),
        centerTitle: true,
        actions: [
          // MEAL PLANNER BUTTON
          IconButton(
            icon: Icon(LucideIcons.calendar_days, color: textColor),
            onPressed: widget.onOpenMealPlanner,
            tooltip: "Jadual Menu",
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: Column(
        children: [
          // Search & Bookmark Filter Row
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    style: TextStyle(color: textColor),
                    decoration: InputDecoration(
                      hintText: "Cari resepi...",
                      hintStyle: TextStyle(color: subTextColor),
                      prefixIcon: Icon(LucideIcons.search, color: iconColor),
                      filled: true,
                      fillColor: cardColor,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
                      contentPadding: const EdgeInsets.symmetric(vertical: 0),
                    ),
                    onChanged: (val) => setState(() => searchQuery = val),
                  ),
                ),
                const SizedBox(width: 10),
                // BOOKMARK FILTER TOGGLE
                Container(
                  decoration: BoxDecoration(
                    color: showBookmarkedOnly ? AppTheme.emerald600 : cardColor,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: IconButton(
                    icon: Icon(
                      showBookmarkedOnly ? Icons.bookmark : Icons.bookmark_border,
                      color: showBookmarkedOnly ? Colors.white : iconColor,
                    ),
                    onPressed: () => setState(() => showBookmarkedOnly = !showBookmarkedOnly),
                    tooltip: "Tunjuk Bookmark Sahaja",
                  ),
                ),
              ],
            ),
          ),

          // Filter Chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: ['Semua', 'Biskut', 'Lauk', 'Nasi'].map((filter) {
                final isActive = selectedFilter == filter;
                return Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: ChoiceChip(
                    label: Text(filter),
                    selected: isActive,
                    onSelected: (val) => setState(() => selectedFilter = filter),
                    selectedColor: AppTheme.emerald600,
                    labelStyle: TextStyle(color: isActive ? Colors.white : textColor),
                    backgroundColor: cardColor,
                    side: BorderSide(color: widget.isDarkMode ? Colors.transparent : AppTheme.emerald600.withOpacity(0.2)),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 10),

          // Recipe List
          Expanded(
            child: filteredRecipes.isEmpty 
              ? Center(child: Text("Tiada resepi dijumpai", style: TextStyle(color: subTextColor)))
              : ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                itemCount: filteredRecipes.length,
                itemBuilder: (context, index) {
                  final recipe = filteredRecipes[index];
                  final isBookmarked = widget.bookmarkedIds.contains(recipe.id);

                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => RecipeDetailPage(
                            recipe: recipe, 
                            isDarkMode: widget.isDarkMode,
                            onAddToMealPlan: widget.onAddToMealPlan,
                          ),
                        ),
                      );
                    },
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 15),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: cardColor,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              color: widget.isDarkMode ? Colors.black26 : AppTheme.emerald50,
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Icon(
                              recipe.category == 'Biskut' ? LucideIcons.cookie : (recipe.category == 'Nasi' ? LucideIcons.utensils : LucideIcons.soup),
                              color: AppTheme.emerald600,
                              size: 30,
                            ),
                          ),
                          const SizedBox(width: 15),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  recipe.title,
                                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: textColor),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  "${recipe.ingredients.length} Bahan",
                                  style: TextStyle(color: subTextColor, fontSize: 12),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            icon: Icon(
                              isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                              color: isBookmarked ? AppTheme.emerald600 : (widget.isDarkMode ? Colors.white30 : Colors.grey[400]),
                            ),
                            onPressed: () => widget.onToggleBookmark(recipe.id),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
          ),
        ],
      ),
    );
  }
}

// --- DETAIL PAGE ---
class RecipeDetailPage extends StatelessWidget {
  final Recipe recipe;
  final bool isDarkMode;
  final Function(DateTime, String) onAddToMealPlan;

  const RecipeDetailPage({
    super.key,
    required this.recipe,
    required this.isDarkMode,
    required this.onAddToMealPlan,
  });

  Future<void> _pickDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
      builder: (context, child) {
        return Theme(
          data: isDarkMode ? ThemeData.dark() : ThemeData.light().copyWith(
            primaryColor: AppTheme.emerald600,
            colorScheme: const ColorScheme.light(primary: AppTheme.emerald600),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      onAddToMealPlan(picked, recipe.id);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("${recipe.title} dijadualkan pada ${DateFormat('d MMM').format(picked)}"),
          backgroundColor: AppTheme.emerald600,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final bgColor = isDarkMode ? AppTheme.emerald950 : const Color(0xFFE8F5E9);
    final cardColor = isDarkMode ? AppTheme.emerald900.withOpacity(0.8) : Colors.white;
    final textColor = isDarkMode ? Colors.white : const Color(0xFF1B4D3E);
    final subTextColor = isDarkMode ? Colors.white70 : Colors.black87;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new, color: textColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(recipe.category, style: TextStyle(color: isDarkMode ? Colors.white54 : Colors.grey, fontSize: 14)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Row (Title + Add to Calendar)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    recipe.title,
                    style: AppTheme.fontTitle.copyWith(
                      fontSize: 32,
                      color: textColor,
                      height: 1.1,
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () => _pickDate(context),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: const BoxDecoration(
                      color: AppTheme.emerald100,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(LucideIcons.calendar_plus, color: AppTheme.emerald700),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Ingredients
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(LucideIcons.shopping_basket, size: 20, color: AppTheme.emerald600),
                      const SizedBox(width: 10),
                      Text("Bahan-bahan", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: textColor)),
                    ],
                  ),
                  Divider(height: 30, color: isDarkMode ? Colors.white24 : Colors.grey[300]),
                  ...recipe.ingredients.map((item) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("• ", style: TextStyle(color: AppTheme.emerald600, fontWeight: FontWeight.bold)),
                        Expanded(child: Text(item, style: TextStyle(color: subTextColor))),
                      ],
                    ),
                  )),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Instructions
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(LucideIcons.chef_hat, size: 20, color: AppTheme.emerald600),
                      const SizedBox(width: 10),
                      Text("Cara Penyediaan", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: textColor)),
                    ],
                  ),
                  Divider(height: 30, color: isDarkMode ? Colors.white24 : Colors.grey[300]),
                  ...recipe.instructions.asMap().entries.map((entry) => Padding(
                    padding: const EdgeInsets.only(bottom: 15),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 24, height: 24,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: isDarkMode ? Colors.black26 : AppTheme.emerald50,
                            shape: BoxShape.circle,
                          ),
                          child: Text("${entry.key + 1}", style: const TextStyle(color: AppTheme.emerald600, fontWeight: FontWeight.bold, fontSize: 12)),
                        ),
                        const SizedBox(width: 12),
                        Expanded(child: Text(entry.value, style: TextStyle(color: subTextColor, height: 1.5))),
                      ],
                    ),
                  )),
                ],
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}