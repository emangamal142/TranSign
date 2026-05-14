import 'package:flutter/material.dart';

class AlpabetTab extends StatefulWidget {
  const AlpabetTab({super.key});

  @override
  State<AlpabetTab> createState() => _AlpabetTabState();
}

class _AlpabetTabState extends State<AlpabetTab>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _isArabic = false;

  final List<String> letters = List.generate(
    26,
    (index) => String.fromCharCode(65 + index),
  );

  final List<String> numbers = [
    '0', '1', '2', '3', '4', '5', '6', '7', '8', '9', '10'
  ];

  final List<String> arabicLetters = [
    'أ', 'ب', 'ت', 'ث', 'ج', 'ح', 'خ', 'د', 'ذ', 'ر',
    'ز', 'س', 'ش', 'ص', 'ض', 'ط', 'ظ', 'ع', 'غ', 'ف',
    'ق', 'ك', 'ل', 'م', 'ن', 'ه', 'و', 'ي'
  ];

  final List<String> arabicLetterFiles = [
    'ar_alef', 'ar_ba', 'ar_ta', 'ar_tha', 'ar_gem', 'ar_haa',
    'ar_khaa', 'ar_dal', 'ar_zal', 'ar_raa', 'ar_zaa', 'ar_seen',
    'ar_sheen', 'ar_saad', 'ar_daad', 'ar_ta', 'ar_taa', 'ar_3en',
    'ar_8en', 'ar_faaa', 'ar_qaf', 'ar_kaf', 'ar_laam', 'ar_mem',
    'ar_non', 'ar_hee', 'ar_wow', 'ar_yaa'
  ];

  final List<String> arabicNumbers = [
    '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩', '١٠'
  ];

  final List<String> arabicNumberFiles = [
    'ar_1', 'ar_2', 'ar_3', 'ar_4', 'ar_5',
    'ar_6', 'ar_7', 'ar_8', 'ar_9', 'ar_10'
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _toggleLanguage() {
    setState(() {
      _isArabic = !_isArabic;
      _tabController.dispose();
      _tabController = TabController(length: 2, vsync: this);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F6FA),
      appBar: AppBar(
        toolbarHeight: 100,
        backgroundColor: Colors.white,
        centerTitle: false,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Learning Mode",
              style: TextStyle(
                fontSize: 22,
                color: Color(0xff3D6FE8),
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              "Tap any sign to see the gesture",
              style: TextStyle(fontSize: 13, color: Colors.grey),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: GestureDetector(
              onTap: _toggleLanguage,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xff3D6FE8),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text("🌐", style: TextStyle(fontSize: 14)),
                    const SizedBox(width: 4),
                   Text(
  _isArabic ? "العربية" : "English",
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          labelColor: const Color(0xff3D6FE8),
          unselectedLabelColor: Colors.grey,
          indicatorColor: const Color(0xff3D6FE8),
          indicatorWeight: 3,
          labelStyle: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 15,
          ),
          tabs: _isArabic
              ? const [Tab(text: "الحروف"), Tab(text: "الأرقام")]
              : const [Tab(text: "Alphabet"), Tab(text: "Numbers")],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: _isArabic
            ? [
                _buildGrid(
                  items: arabicLetters,
                  files: arabicLetterFiles,
                  isArabic: true,
                  label: "حرف",
                ),
                _buildGrid(
                  items: arabicNumbers,
                  files: arabicNumberFiles,
                  isArabic: true,
                  label: "رقم",
                ),
              ]
            : [
                _buildGrid(
                  items: letters,
                  files: letters,
                  isArabic: false,
                  label: "Letter",
                ),
                _buildGrid(
                  items: numbers,
                  files: numbers,
                  isArabic: false,
                  label: "Number",
                ),
              ],
      ),
    );
  }

  Widget _buildGrid({
    required List<String> items,
    required List<String> files,
    required bool isArabic,
    required String label,
  }) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: ListView(
        children: [
          Directionality(
            textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: items.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 0.85,
              ),
              itemBuilder: (context, index) {
                final item = items[index];
                final file = files[index];
                final path = "assets/animations/$file.gif";

                return GestureDetector(
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: Text(
                          "$label $item",
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        content: Image.asset(
                          path,
                          height: 200,
                          fit: BoxFit.contain,
                          errorBuilder: (_, __, ___) => const Icon(
                            Icons.sign_language,
                            size: 80,
                            color: Color(0xff3D6FE8),
                          ),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text("Close"),
                          ),
                        ],
                      ),
                    );
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 5,
                          offset: Offset(2, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset(
                            path,
                            height: 70,
                            width: 70,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => const Icon(
                              Icons.sign_language,
                              size: 50,
                              color: Color(0xff3D6FE8),
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          item,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xff3D6FE8),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xff3D6FE8).withOpacity(0.08),
              borderRadius: BorderRadius.circular(15),
              border: Border.all(
                color: const Color(0xff3D6FE8).withOpacity(0.3),
                width: 2,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isArabic ? "نصيحة 💡" : "Learning Tip 💡",
                  style: const TextStyle(
                    color: Color(0xff3D6FE8),
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  isArabic
                      ? "تدرب على كل إشارة ببطء وركز على وضع اليد. الاستمرارية هي مفتاح إتقان لغة الإشارة!"
                      : "Practice each sign slowly and focus on hand position. Consistency is key to mastering sign language!",
                  style: const TextStyle(color: Colors.black87, fontSize: 14),
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }
}