import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:intl/intl.dart';
import '../theme.dart';

class ChecklistPage extends StatefulWidget {
  final VoidCallback onBack;
  final List<Map<String, dynamic>> items;
  final Function(String, DateTime) onAdd;
  final Function(int) onToggle;
  final Function(int) onDelete;
  final bool isDarkMode; // Added Dark Mode Prop

  const ChecklistPage({
    super.key,
    required this.onBack,
    required this.items,
    required this.onAdd,
    required this.onToggle,
    required this.onDelete,
    required this.isDarkMode, // Require this
  });

  @override
  State<ChecklistPage> createState() => _ChecklistPageState();
}

class _ChecklistPageState extends State<ChecklistPage> {
  bool isEditing = false;

  void _showAddModal() {
    String newTask = "";
    DateTime selectedDate = DateTime.now();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) {
          // Modal Colors
          final modalBg = widget.isDarkMode ? AppTheme.emerald900 : Colors.white;
          final textColor = widget.isDarkMode ? Colors.white : AppTheme.emerald950;
          final inputFill = widget.isDarkMode ? Colors.black26 : AppTheme.emerald50;

          return Container(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom + 20,
              top: 20,
              left: 20,
              right: 20,
            ),
            decoration: BoxDecoration(
              color: modalBg,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Tambah Checklist", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: textColor)),
                const SizedBox(height: 15),
                // Task Input
                TextField(
                  autofocus: true,
                  style: TextStyle(color: textColor),
                  decoration: InputDecoration(
                    hintText: "Contoh: Beli Kuih Raya...",
                    hintStyle: TextStyle(color: textColor.withOpacity(0.5)),
                    filled: true,
                    fillColor: inputFill,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  ),
                  onChanged: (val) => newTask = val,
                ),
                const SizedBox(height: 15),
                // Date Picker Row
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () async {
                          final picked = await showDatePicker(
                            context: context,
                            initialDate: selectedDate,
                            firstDate: DateTime.now(),
                            lastDate: DateTime(2030),
                            builder: (context, child) {
                              return Theme(
                                data: widget.isDarkMode ? ThemeData.dark() : ThemeData.light().copyWith(
                                  primaryColor: AppTheme.emerald600,
                                  colorScheme: const ColorScheme.light(primary: AppTheme.emerald600),
                                ),
                                child: child!,
                              );
                            },
                          );
                          if (picked != null) {
                            setModalState(() => selectedDate = picked);
                          }
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                          decoration: BoxDecoration(
                            border: Border.all(color: widget.isDarkMode ? Colors.white24 : Colors.grey.shade300),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            children: [
                              const Icon(LucideIcons.calendar, size: 18, color: AppTheme.emerald600),
                              const SizedBox(width: 8),
                              Text(
                                DateFormat('dd MMM yyyy').format(selectedDate), 
                                style: TextStyle(fontWeight: FontWeight.w500, color: textColor)
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: () {
                        if (newTask.isNotEmpty) {
                          widget.onAdd(newTask, selectedDate);
                          Navigator.pop(context);
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.emerald600,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      ),
                      child: const Text("Simpan", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    )
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    int completedCount = widget.items.where((i) => i['completed'] == true).length;
    double progress = widget.items.isEmpty ? 0 : completedCount / widget.items.length;

    // Theme Colors
    final overlayColors = widget.isDarkMode 
        ? [AppTheme.emerald950.withOpacity(0.95), AppTheme.emerald900.withOpacity(0.9)] 
        : [AppTheme.emerald950.withOpacity(0.4), AppTheme.emerald800.withOpacity(0.2), AppTheme.emerald100.withOpacity(0.7)];
    
    final textColor = widget.isDarkMode ? Colors.white : const Color(0xFF1B4D3E);
    final cardColor = widget.isDarkMode ? AppTheme.emerald900.withOpacity(0.8) : Colors.white;
    final subTextColor = widget.isDarkMode ? Colors.white70 : Colors.grey;

    return Scaffold(
      extendBodyBehindAppBar: true, // For background image
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white), // Always white on dark overlay
          onPressed: widget.onBack,
        ),
        title: const Text("Senarai Semak", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: () => setState(() => isEditing = !isEditing),
            child: Text(
              isEditing ? "Selesai" : "Edit",
              style: TextStyle(color: isEditing ? Colors.redAccent : AppTheme.emerald300, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(width: 10),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddModal,
        backgroundColor: AppTheme.emerald600,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text("Tambah", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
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
          // 2. Overlay (Dynamic Dark Mode)
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: overlayColors,
                ),
              ),
            ),
          ),

          // 3. Content
          SafeArea(
            child: Column(
              children: [
                // Progress Header
                Container(
                  margin: const EdgeInsets.fromLTRB(20, 10, 20, 20),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: AppTheme.cardGradient, // Keep consistent green gradient
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 10, offset: const Offset(0, 5))
                    ],
                    border: Border.all(color: Colors.white.withOpacity(0.1)),
                  ),
                  child: Row(
                    children: [
                      CircularProgressIndicator(
                        value: progress,
                        backgroundColor: Colors.white24,
                        color: AppTheme.emerald300,
                        strokeWidth: 6,
                      ),
                      const SizedBox(width: 20),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("$completedCount daripada ${widget.items.length} Selesai", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                          const SizedBox(height: 4),
                          Text(
                            progress == 1.0 ? "Tahniah! Semua selesai." : "Teruskan usaha anda!",
                            style: const TextStyle(color: AppTheme.emerald100, fontSize: 12),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // List Items
                Expanded(
                  child: widget.items.isEmpty 
                    ? Center(child: Text("Tiada senarai lagi.\nTekan + untuk tambah.", textAlign: TextAlign.center, style: TextStyle(color: Colors.white.withOpacity(0.7))))
                    : ListView.builder(
                      padding: const EdgeInsets.only(bottom: 100),
                      itemCount: widget.items.length,
                      itemBuilder: (context, index) {
                        final item = widget.items[index];
                        bool isDone = item['completed'];

                        return Dismissible(
                          key: Key(item['text'] + index.toString()),
                          direction: DismissDirection.endToStart,
                          background: Container(
                            alignment: Alignment.centerRight,
                            padding: const EdgeInsets.only(right: 20),
                            color: Colors.redAccent.withOpacity(0.8),
                            child: const Icon(Icons.delete, color: Colors.white),
                          ),
                          onDismissed: (_) => widget.onDelete(index),
                          child: Container(
                            margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
                            decoration: BoxDecoration(
                              color: cardColor, // Dynamic Card Color
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5, offset: const Offset(0, 2))],
                            ),
                            child: ListTile(
                              onTap: () => widget.onToggle(index),
                              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                              leading: GestureDetector(
                                onTap: () => widget.onToggle(index),
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 200),
                                  width: 28, height: 28,
                                  decoration: BoxDecoration(
                                    color: isDone ? AppTheme.emerald500 : Colors.transparent,
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(color: isDone ? AppTheme.emerald500 : (widget.isDarkMode ? Colors.grey : Colors.grey.shade400), width: 2),
                                  ),
                                  child: isDone ? const Icon(Icons.check, size: 18, color: Colors.white) : null,
                                ),
                              ),
                              title: Text(
                                item['text'],
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: isDone ? (widget.isDarkMode ? Colors.white30 : Colors.grey) : textColor,
                                  decoration: isDone ? TextDecoration.lineThrough : null,
                                  decorationColor: isDone ? (widget.isDarkMode ? Colors.white30 : Colors.grey) : null,
                                ),
                              ),
                              subtitle: Text(
                                item['date'], 
                                style: TextStyle(fontSize: 12, color: subTextColor),
                              ),
                              trailing: isEditing 
                                ? IconButton(
                                    icon: const Icon(LucideIcons.trash_2, color: Colors.redAccent),
                                    onPressed: () => widget.onDelete(index),
                                  )
                                : null,
                            ),
                          ),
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
}