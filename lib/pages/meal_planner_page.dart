import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:intl/intl.dart';
import '../theme.dart';
import 'resipi_page.dart'; // Ensure this matches your file name exactly

class MealPlannerPage extends StatelessWidget {
  final VoidCallback onBack;
  final Map<DateTime, List<String>> mealPlan;
  final Function(DateTime, String) onRemoveFromPlan;
  final bool isDarkMode;

  const MealPlannerPage({
    super.key,
    required this.onBack,
    required this.mealPlan,
    required this.onRemoveFromPlan,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    // Determine colors
    final bgColor = isDarkMode ? AppTheme.emerald950 : const Color(0xFFE8F5E9);
    final cardColor = isDarkMode ? AppTheme.emerald900.withOpacity(0.8) : Colors.white;
    final textColor = isDarkMode ? Colors.white : const Color(0xFF1B4D3E);
    final subTextColor = isDarkMode ? Colors.white70 : Colors.grey[600];

    // Sort dates
    final sortedDates = mealPlan.keys.toList()..sort();

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new, color: textColor),
          onPressed: onBack,
        ),
        title: Text(
          "Jadual Menu",
          style: AppTheme.fontTitle.copyWith(
            color: textColor,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: mealPlan.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(LucideIcons.calendar_off, size: 64, color: subTextColor),
                  const SizedBox(height: 16),
                  Text(
                    "Tiada menu dijadualkan",
                    style: TextStyle(color: subTextColor, fontSize: 16),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: sortedDates.length,
              itemBuilder: (context, index) {
                final date = sortedDates[index];
                final recipeIds = mealPlan[date]!;
                
                // FIXED: Removed 'ms_MY' to prevent Locale Data error
                final dateStr = DateFormat('EEEE, d MMM yyyy').format(date);

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Date Header
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: Row(
                        children: [
                          const Icon(LucideIcons.calendar_days, size: 18, color: AppTheme.emerald500),
                          const SizedBox(width: 8),
                          Text(
                            dateStr,
                            style: TextStyle(
                              color: textColor,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Recipes for this date
                    ...recipeIds.map((id) {
                      // Safety check if recipe exists
                      final recipe = allRecipes.firstWhere(
                        (r) => r.id == id, 
                        orElse: () => allRecipes[0] // Fallback
                      );
                      
                      return Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: cardColor,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 5,
                              offset: const Offset(0, 2),
                            )
                          ],
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: isDarkMode ? Colors.black26 : AppTheme.emerald50,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(LucideIcons.utensils, color: AppTheme.emerald600, size: 20),
                            ),
                            const SizedBox(width: 15),
                            Expanded(
                              child: Text(
                                recipe.title,
                                style: TextStyle(
                                  color: textColor,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 15,
                                ),
                              ),
                            ),
                            IconButton(
                              icon: const Icon(LucideIcons.trash_2, color: Colors.redAccent, size: 20),
                              onPressed: () => onRemoveFromPlan(date, id),
                            ),
                          ],
                        ),
                      );
                    }),
                    const SizedBox(height: 10),
                  ],
                );
              },
            ),
    );
  }
}