import 'package:flutter/material.dart';
import 'dart:math';

class PracticeTap extends StatefulWidget {
  const PracticeTap({super.key});

  @override
  State<PracticeTap> createState() => _PracticeTapState();
}

class _PracticeTapState extends State<PracticeTap>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Map<String, String>> wordSigns = [
    {'word': 'HUNGRY', 'gif': 'assets/animations/hungry.gif'},
    {'word': 'THIRSTY', 'gif': 'assets/animations/thirsty.gif'},
    {'word': 'TIRED', 'gif': 'assets/animations/tired.gif'},
    {'word': 'PLEASE', 'gif': 'assets/animations/please.gif'},
    {'word': 'HELLO', 'gif': 'assets/animations/hello.gif'},
    {'word': 'SORRY', 'gif': 'assets/animations/sorry.gif'},
    {'word': 'HAPPY', 'gif': 'assets/animations/happy.gif'},
    {'word': 'TOMORROW', 'gif': 'assets/animations/tomorrow.gif'},
  ];

  final List<Map<String, String>> numberSigns = [
    {'word': '0', 'gif': 'assets/animations/0.gif'},
    {'word': '1', 'gif': 'assets/animations/1.gif'},
    {'word': '2', 'gif': 'assets/animations/2.gif'},
    {'word': '3', 'gif': 'assets/animations/3.gif'},
    {'word': '4', 'gif': 'assets/animations/4.gif'},
    {'word': '5', 'gif': 'assets/animations/5.gif'},
    {'word': '6', 'gif': 'assets/animations/6.gif'},
    {'word': '7', 'gif': 'assets/animations/7.gif'},
    {'word': '8', 'gif': 'assets/animations/8.gif'},
    {'word': '9', 'gif': 'assets/animations/9.gif'},
    {'word': '10', 'gif': 'assets/animations/10.gif'},
  ];

  final List<Map<String, String>> arabicSigns = [
    {'word': 'أ', 'gif': 'assets/animations/ar_alef.gif'},
    {'word': 'ب', 'gif': 'assets/animations/ar_ba.gif'},
    {'word': 'ت', 'gif': 'assets/animations/ar_ta.gif'},
    {'word': 'ث', 'gif': 'assets/animations/ar_tha.gif'},
    {'word': 'ج', 'gif': 'assets/animations/ar_gem.gif'},
    {'word': 'ح', 'gif': 'assets/animations/ar_haa.gif'},
    {'word': 'خ', 'gif': 'assets/animations/ar_khaa.gif'},
    {'word': 'د', 'gif': 'assets/animations/ar_dal.gif'},
    {'word': 'ذ', 'gif': 'assets/animations/ar_zal.gif'},
    {'word': 'ر', 'gif': 'assets/animations/ar_raa.gif'},
    {'word': 'ز', 'gif': 'assets/animations/ar_zaa.gif'},
    {'word': 'س', 'gif': 'assets/animations/ar_seen.gif'},
    {'word': 'ش', 'gif': 'assets/animations/ar_sheen.gif'},
    {'word': 'ص', 'gif': 'assets/animations/ar_saad.gif'},
    {'word': 'ض', 'gif': 'assets/animations/ar_daad.gif'},
    {'word': 'ط', 'gif': 'assets/animations/ar_ta.gif'},
    {'word': 'ظ', 'gif': 'assets/animations/ar_taa.gif'},
    {'word': 'ع', 'gif': 'assets/animations/ar_3en.gif'},
    {'word': 'غ', 'gif': 'assets/animations/ar_8en.gif'},
    {'word': 'ف', 'gif': 'assets/animations/ar_faaa.gif'},
    {'word': 'ق', 'gif': 'assets/animations/ar_qaf.gif'},
    {'word': 'ك', 'gif': 'assets/animations/ar_kaf.gif'},
    {'word': 'ل', 'gif': 'assets/animations/ar_laam.gif'},
    {'word': 'م', 'gif': 'assets/animations/ar_mem.gif'},
    {'word': 'ن', 'gif': 'assets/animations/ar_non.gif'},
    {'word': 'ه', 'gif': 'assets/animations/ar_hee.gif'},
    {'word': 'و', 'gif': 'assets/animations/ar_wow.gif'},
    {'word': 'ي', 'gif': 'assets/animations/ar_yaa.gif'},
  ];

  late Map<String, String> currentSign;
  late List<String> choices;
  int correct = 0;
  int incorrect = 0;
  int questionNumber = 1;
  String _result = "";
  String? selectedAnswer;
  int _currentTab = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        setState(() {
          _currentTab = _tabController.index;
          correct = 0;
          incorrect = 0;
          questionNumber = 1;
        });
        _nextQuestion();
      }
    });
    _nextQuestion();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<Map<String, String>> get currentList {
    if (_currentTab == 0) return wordSigns;
    if (_currentTab == 1) return numberSigns;
    return arabicSigns;
  }

  void _nextQuestion() {
    final random = Random();
    final list = currentList;
    currentSign = list[random.nextInt(list.length)];

    Set<String> choiceSet = {currentSign['word']!};
    while (choiceSet.length < 4) {
      choiceSet.add(list[random.nextInt(list.length)]['word']!);
    }

    choices = choiceSet.toList()..shuffle();

    setState(() {
      _result = "";
      selectedAnswer = null;
    });
  }

  void _checkAnswer(String answer) {
    if (selectedAnswer != null) return;

    setState(() {
      selectedAnswer = answer;
      if (answer == currentSign['word']) {
        correct++;
        _result = _currentTab == 2 ? "صح! ✅" : "Correct! ✅";
      } else {
        incorrect++;
        _result = _currentTab == 2
            ? "غلط! الإجابة الصح: ${currentSign['word']} ❌"
            : "Wrong! It was ${currentSign['word']} ❌";
      }
    });

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() => questionNumber++);
        _nextQuestion();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F6FA),
      appBar: AppBar(
        toolbarHeight: 100,
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Practice Mode",
                style: TextStyle(
                    fontSize: 22,
                    color: Color(0xff3D6FE8),
                    fontWeight: FontWeight.bold)),
            Text("Identify the correct sign",
                style: TextStyle(fontSize: 13, color: Colors.grey)),
          ],
        ),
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
          tabs: const [
            Tab(text: "Words"),
            Tab(text: "Numbers"),
            Tab(text: "عربي"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildPractice(),
          _buildPractice(),
          _buildPractice(),
        ],
      ),
    );
  }

  Widget _buildPractice() {
    final isArabic = _currentTab == 2;
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [
                  BoxShadow(color: Colors.black12, blurRadius: 10)
                ],
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: const Color(0xff3D6FE8).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      isArabic ? "سؤال $questionNumber" : "Question $questionNumber",
                      style: const TextStyle(
                          fontSize: 14, color: Color(0xff3D6FE8)),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    isArabic ? "ما هذه الإشارة؟" : "What sign is this?",
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      currentSign['gif']!,
                      height: 200,
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) => const Icon(
                        Icons.sign_language,
                        size: 100,
                        color: Color(0xff3D6FE8),
                      ),
                    ),
                  ),
                  if (_result.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    Text(
                      _result,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: _result.contains("✅")
                            ? Colors.green
                            : Colors.red,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 20),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 2.5,
              children: choices.map((word) {
                Color bgColor = Colors.white;
                if (selectedAnswer != null) {
                  if (word == currentSign['word']) {
                    bgColor = Colors.green.shade100;
                  } else if (word == selectedAnswer) {
                    bgColor = Colors.red.shade100;
                  }
                }
                return GestureDetector(
                  onTap: () => _checkAnswer(word),
                  child: Container(
                    decoration: BoxDecoration(
                      color: bgColor,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: selectedAnswer != null &&
                                word == currentSign['word']
                            ? Colors.green
                            : selectedAnswer == word
                                ? Colors.red
                                : const Color(0xff3D6FE8),
                        width: 2,
                      ),
                      boxShadow: const [
                        BoxShadow(color: Colors.black12, blurRadius: 5)
                      ],
                    ),
                    child: Center(
                      child: Text(
                        word,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xff3D6FE8),
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildStat(
                  correct.toString(),
                  isArabic ? "صح" : "Correct",
                  Colors.green,
                ),
                _buildStat(
                  incorrect.toString(),
                  isArabic ? "غلط" : "Incorrect",
                  Colors.red,
                ),
              ],
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildStat(String number, String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 5)],
      ),
      child: Column(
        children: [
          Text(number,
              style: TextStyle(
                  fontSize: 28, fontWeight: FontWeight.bold, color: color)),
          Text(label,
              style: const TextStyle(fontSize: 14, color: Colors.black54)),
        ],
      ),
    );
  }
}