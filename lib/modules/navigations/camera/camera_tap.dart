import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:io';
import 'dart:async';

class CameraTap extends StatefulWidget {
  const CameraTap({super.key});

  @override
  State<CameraTap> createState() => _CameraTapState();
}

class _CameraTapState extends State<CameraTap> {
  CameraController? _controller;
  List<CameraDescription> _cameras = [];
  int _selectedCameraIndex = 0; // 0 = خلفية, 1 = أمامية
  String _prediction = "Show a sign...";
  double _confidence = 0.0;
  bool _isStreaming = false;
  bool _isSending = false;
  bool _isArabic = false;
  bool _ttsEnabled = true;
  bool _isLetterMode = true;
  String _lastSpoken = "";
  String _builtWord = "";
  String _lastPrediction = "";
  int _sameCount = 0;
  Timer? _timer;
  final FlutterTts _tts = FlutterTts();
  final List<Map<String, dynamic>> _history = [];

  final String apiUrl = "https://payroll-hazing-figure.ngrok-free.dev/predict";

  @override
  void initState() {
    super.initState();
    _initCamera();
    _initTts();
  }

  Future<void> _initTts() async {
    await _tts.setLanguage(_isArabic ? 'ar-SA' : 'en-US');
    await _tts.setSpeechRate(0.5);
    await _tts.setVolume(1.0);
  }

  Future<void> _speak(String text) async {
    if (!_ttsEnabled) return;
    if (text == _lastSpoken) return;
    if (text == "No hand detected" || text == "لم يتم اكتشاف يد") return;
    if (text == "Detecting..." || text == "جاري الكشف...") return;
    _lastSpoken = text;
    await _tts.setLanguage(_isArabic ? 'ar-SA' : 'en-US');
    await _tts.speak(text);
  }

  Future<void> _speakBuiltWord() async {
    if (_builtWord.isEmpty) return;
    await _tts.stop();
    await _tts.setLanguage(_isArabic ? 'ar-SA' : 'en-US');
    await _tts.setSpeechRate(0.5);
   await _tts.speak(_builtWord.toLowerCase());
  }

  Future<void> _initCamera() async {
    _cameras = await availableCameras();
    await _startCamera(_selectedCameraIndex);
  }

  Future<void> _startCamera(int index) async {
    if (_controller != null) {
      await _controller!.dispose();
    }
    _controller = CameraController(
      _cameras[index],
      ResolutionPreset.low,
      enableAudio: false,
    );
    await _controller!.initialize();
    if (mounted) setState(() {});
  }

  Future<void> _switchCamera() async {
    if (_cameras.length < 2) return;
    if (_isStreaming) _stopStreaming();
    setState(() {
      _selectedCameraIndex = _selectedCameraIndex == 0 ? 1 : 0;
    });
    await _startCamera(_selectedCameraIndex);
  }

  void _startStreaming() {
    setState(() {
      _isStreaming = true;
      _prediction = _isArabic ? "جاري الكشف..." : "Detecting...";
      _confidence = 0.0;
      _lastSpoken = "";
      _lastPrediction = "";
      _sameCount = 0;
    });
    _timer = Timer.periodic(const Duration(seconds: 2), (_) => _sendFrame());
  }

  void _stopStreaming() {
    _timer?.cancel();
    _tts.stop();
    setState(() {
      _isStreaming = false;
      _prediction = _isArabic ? "أظهر إشارة..." : "Show a sign...";
      _confidence = 0.0;
    });
    if (_builtWord.isNotEmpty && !_isLetterMode) {
      Future.delayed(const Duration(milliseconds: 800), () {
        _speakBuiltWord();
      });
    }
  }

  bool _isValidPrediction(String p) {
    return p.isNotEmpty &&
        p != "Show a sign..." &&
        p != "أظهر إشارة..." &&
        p != "Detecting..." &&
        p != "جاري الكشف..." &&
        p != "Unclear..." &&
        p != "غير واضح..." &&
        p != "No hand detected" &&
        p != "لم يتم اكتشاف يد" &&
        p != "API offline" &&
        p != "API غير متاح";
  }

  void _addToWord() {
    if (!_isValidPrediction(_prediction)) return;
    setState(() {
      _builtWord = _builtWord.isEmpty ? _prediction : "$_builtWord $_prediction";
      if (_history.isEmpty || _history.last['prediction'] != _prediction) {
        _history.insert(0, {
          'prediction': _prediction,
          'confidence': _confidence,
          'language': _isArabic ? 'AR' : 'EN',
        });
        if (_history.length > 5) _history.removeLast();
      }
    });
  }

  Future<void> _sendFrame() async {
    if (_controller == null || !_controller!.value.isInitialized) return;
    if (_isSending) return;
    _isSending = true;

    try {
      final image = await _controller!.takePicture();
      final bytes = await File(image.path).readAsBytes();
      final base64Image = base64Encode(bytes);

      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {
          'Content-Type': 'application/json',
          'ngrok-skip-browser-warning': 'true',
        },
        body: jsonEncode({
          'image': base64Image,
          'language': _isArabic ? 'arabic' : 'english',
        }),
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final prediction = data['prediction'] ?? '';
        final confidence = (data['confidence'] ?? 0.0).toDouble();

        if (mounted && confidence > 60) {
          setState(() {
            _prediction = prediction;
            _confidence = confidence;
          });

          if (confidence > 80) {
            _speak(prediction);
            // Auto Add في Letter Mode فقط
            if (_isLetterMode) {
              if (prediction == _lastPrediction) {
                _sameCount++;
                if (_sameCount == 2) {
                  setState(() => _builtWord += _prediction);
                  _sameCount = 0;
                }
              } else {
                _lastPrediction = prediction;
                _sameCount = 1;
              }
            }
          }
        } else if (mounted) {
          setState(() {
            _prediction = _isArabic ? "غير واضح..." : "Unclear...";
            _confidence = confidence;
          });
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _prediction = _isArabic ? "API غير متاح" : "API offline";
          _confidence = 0.0;
        });
      }
    }
    _isSending = false;
  }

  Color _confidenceColor() {
    if (_confidence >= 80) return Colors.green;
    if (_confidence >= 60) return Colors.orange;
    return Colors.red;
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller?.dispose();
    _tts.stop();
    super.dispose();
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
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _isArabic ? "ترجمة الإشارات" : "Camera Translation",
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xff3D6FE8)),
            ),
            Text(
              _isArabic ? "وجّه الكاميرا نحو إشارة يدك" : "Point camera at a sign gesture",
              style: const TextStyle(fontSize: 13, color: Colors.grey),
            ),
          ],
        ),
        actions: [
          // زرار تبديل الكاميرا
          IconButton(
            onPressed: _switchCamera,
            icon: const Icon(Icons.flip_camera_ios, color: Color(0xff3D6FE8)),
          ),
          IconButton(
            onPressed: () => setState(() => _ttsEnabled = !_ttsEnabled),
            icon: Icon(
              _ttsEnabled ? Icons.volume_up : Icons.volume_off,
              color: _ttsEnabled ? const Color(0xff3D6FE8) : Colors.grey,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: GestureDetector(
              onTap: () {
                if (_isStreaming) _stopStreaming();
                setState(() => _isArabic = !_isArabic);
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xff3D6FE8).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xff3D6FE8)),
                ),
                child: Row(
                  children: [
                    Text(_isArabic ? "🇸🇦" : "🇺🇸", style: const TextStyle(fontSize: 16)),
                    const SizedBox(width: 6),
                    Text(
                      _isArabic ? "عربي" : "English",
                      style: const TextStyle(color: Color(0xff3D6FE8), fontWeight: FontWeight.bold, fontSize: 13),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ── Mode Toggle ──
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 5)],
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() { _isLetterMode = true; _builtWord = ""; }),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            color: _isLetterMode ? const Color(0xff3D6FE8) : Colors.white,
                            borderRadius: const BorderRadius.only(topLeft: Radius.circular(12), bottomLeft: Radius.circular(12)),
                          ),
                          child: Text(
                            _isArabic ? "حرف" : "Letter Mode",
                            textAlign: TextAlign.center,
                            style: TextStyle(color: _isLetterMode ? Colors.white : Colors.grey, fontWeight: FontWeight.bold, fontSize: 14),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() { _isLetterMode = false; _builtWord = ""; }),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            color: !_isLetterMode ? const Color(0xff3D6FE8) : Colors.white,
                            borderRadius: const BorderRadius.only(topRight: Radius.circular(12), bottomRight: Radius.circular(12)),
                          ),
                          child: Text(
                            _isArabic ? "كلمة" : "Word Mode",
                            textAlign: TextAlign.center,
                            style: TextStyle(color: !_isLetterMode ? Colors.white : Colors.grey, fontWeight: FontWeight.bold, fontSize: 14),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ── Camera Preview ──
            SizedBox(
              height: 260,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Stack(
                  children: [
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 10, spreadRadius: 2)],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: _controller != null && _controller!.value.isInitialized
                            ? CameraPreview(_controller!)
                            : const Center(child: CircularProgressIndicator(color: Colors.white)),
                      ),
                    ),
                    if (_isStreaming)
                      Positioned(
                        top: 12, right: 12,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(20)),
                          child: const Row(children: [
                            Icon(Icons.circle, color: Colors.white, size: 10),
                            SizedBox(width: 6),
                            Text("LIVE", style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                          ]),
                        ),
                      ),
                    Positioned(
                      top: 12, left: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(12)),
                        child: Text(_isArabic ? "🇸🇦 عربي" : "🇺🇸 English",
                            style: const TextStyle(color: Colors.white, fontSize: 12)),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ── Prediction Box ──
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10, spreadRadius: 2)],
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _isArabic ? "التنبؤ:" : "Prediction:",
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey),
                      ),
                      Text(
                        _prediction,
                        style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Color(0xff3D6FE8)),
                      ),
                    ],
                  ),
                  // Add button بس في Word Mode
                  if (!_isLetterMode) ...[
                    const SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xff3D6FE8),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                        onPressed: _addToWord,
                        icon: const Icon(Icons.add, color: Colors.white, size: 18),
                        label: Text(
                          _isArabic ? "أضف للجملة" : "Add to Sentence",
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                      ),
                    ),
                  ],
                  if (_confidence > 0) ...[
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Text(_isArabic ? "الدقة: " : "Confidence: ",
                            style: const TextStyle(fontSize: 13, color: Colors.grey)),
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: LinearProgressIndicator(
                              value: _confidence / 100,
                              backgroundColor: Colors.grey.shade200,
                              valueColor: AlwaysStoppedAnimation<Color>(_confidenceColor()),
                              minHeight: 8,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text("${_confidence.toStringAsFixed(1)}%",
                            style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: _confidenceColor())),
                      ],
                    ),
                  ],
                ],
              ),
            ),

            const SizedBox(height: 12),

            // ── Word Builder - بس في Letter Mode أو Word Mode ──
            if (!_isLetterMode)
Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10, spreadRadius: 2)],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _isLetterMode ? (_isArabic ? "الكلمة:" : "Word:") : (_isArabic ? "الجملة:" : "Sentence:"),
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey),
                      ),
                      Row(
                        children: [
                          if (_builtWord.isNotEmpty)
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  if (_isLetterMode) {
                                    _builtWord = _builtWord.substring(0, _builtWord.length - 1);
                                  } else {
                                    final words = _builtWord.split(' ');
                                    words.removeLast();
                                    _builtWord = words.join(' ');
                                  }
                                });
                              },
                              child: const Icon(Icons.backspace_outlined, color: Colors.orange, size: 22),
                            ),
                          const SizedBox(width: 12),
                          GestureDetector(
                            onTap: () => setState(() => _builtWord = ""),
                            child: const Text("Clear", style: TextStyle(color: Colors.red, fontSize: 13)),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xffF5F6FA),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      _builtWord.isEmpty
                          ? (_isArabic ? "ستظهر هنا تلقائياً..." : "Will appear here automatically...")
                          : _builtWord,
                      style: TextStyle(
                        fontSize: _builtWord.isEmpty ? 14 : 24,
                        fontWeight: FontWeight.bold,
                        color: _builtWord.isEmpty ? Colors.grey : const Color(0xff3D6FE8),
                      ),
                    ),
                  ),
                  // Speak Word بس في Word Mode
                  if (_builtWord.isNotEmpty && !_isLetterMode) ...[
                    const SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xff3D6FE8),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                        onPressed: _speakBuiltWord,
                        icon: const Icon(Icons.volume_up, color: Colors.white, size: 18),
                        label: Text(
                          _isArabic ? "انطق الجملة" : "Speak Sentence",
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),

            const SizedBox(height: 12),

            // ── History ──
            if (_history.isNotEmpty)
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10, spreadRadius: 2)],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(_isArabic ? "السجل:" : "History:",
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey)),
                        GestureDetector(
                          onTap: () => setState(() => _history.clear()),
                          child: const Text("Clear", style: TextStyle(fontSize: 13, color: Color(0xff3D6FE8))),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ..._history.map((item) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                decoration: BoxDecoration(
                                  color: item['language'] == 'AR'
                                      ? const Color(0xff3D6FE8).withOpacity(0.1)
                                      : Colors.green.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(item['language'],
                                    style: TextStyle(
                                        fontSize: 11, fontWeight: FontWeight.bold,
                                        color: item['language'] == 'AR' ? const Color(0xff3D6FE8) : Colors.green)),
                              ),
                              const SizedBox(width: 8),
                              Text(item['prediction'],
                                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xff3D6FE8))),
                            ],
                          ),
                          Text("${item['confidence'].toStringAsFixed(0)}%",
                              style: const TextStyle(fontSize: 13, color: Colors.grey)),
                        ],
                      ),
                    )),
                  ],
                ),
              ),

            const SizedBox(height: 12),

            // ── Start/Stop Button ──
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
              child: SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _isStreaming ? Colors.red : const Color(0xff3D6FE8),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: _isStreaming ? _stopStreaming : _startStreaming,
                  icon: Icon(_isStreaming ? Icons.stop : Icons.play_arrow, color: Colors.white),
                  label: Text(
                    _isStreaming ? (_isArabic ? "إيقاف" : "Stop") : (_isArabic ? "بدء الكشف" : "Start Detection"),
                    style: const TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}