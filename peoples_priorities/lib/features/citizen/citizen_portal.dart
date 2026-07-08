import 'dart:js' as js;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_theme.dart';
import '../../core/providers/app_state.dart';
import '../../core/services/i18n_service.dart';
import '../../core/data/mock_repository.dart';
import '../../core/models/models.dart';

class CitizenPortal extends StatefulWidget {
  const CitizenPortal({super.key});
  @override
  State<CitizenPortal> createState() => _CitizenPortalState();
}

class _CitizenPortalState extends State<CitizenPortal>
    with TickerProviderStateMixin {
  bool _isRecording = false;
  bool _showVoiceCard = false;
  String _selectedCategory = '';
  String _recordedText = '';
  late AnimationController _micPulse;
  late AnimationController _waveAnim;
  late Animation<double> _micScale;
  late Animation<double> _wave;
  double? _trackedLat;
  double? _trackedLng;

  @override
  void initState() {
    super.initState();
    _micPulse = AnimationController(
      duration: const Duration(milliseconds: 1000), vsync: this,
    )..repeat(reverse: true);
    _waveAnim = AnimationController(
      duration: const Duration(milliseconds: 800), vsync: this,
    )..repeat(reverse: true);
    _micScale = Tween<double>(begin: 1.0, end: 1.08)
        .animate(CurvedAnimation(parent: _micPulse, curve: Curves.easeInOut));
    _wave = Tween<double>(begin: 0.3, end: 1.0)
        .animate(CurvedAnimation(parent: _waveAnim, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _micPulse.dispose();
    _waveAnim.dispose();
    super.dispose();
  }

  void _onMicTap() async {
    if (_isRecording) {
      if (kIsWeb) {
        js.context.callMethod('stopSpeechRecognition');
      }
      setState(() {
        _isRecording = false;
      });
    } else {
      setState(() {
        _trackedLat = null;
        _trackedLng = null;
        _isRecording = true;
        _showVoiceCard = false;
        _recordedText = '';
      });

      if (kIsWeb) {
        // Track the user's location
        js.context.callMethod('getUserLocation', [
          js.allowInterop((double lat, double lng) {
            if (mounted) {
              setState(() {
                _trackedLat = lat;
                _trackedLng = lng;
              });
              print('Tracked GPS Location: $lat, $lng');
            }
          }),
          js.allowInterop((String error) {
            print('GPS Tracking Error: $error');
          })
        ]);

        final state = context.read<AppState>();
        String langCode = 'hi-IN';
        if (state.language == 'en') langCode = 'en-US';
        else if (state.language == 'ta') langCode = 'ta-IN';
        else if (state.language == 'as') langCode = 'as-IN';
        else if (state.language == 'bn') langCode = 'bn-IN';

        js.context.callMethod('startSpeechRecognition', [
          langCode,
          (String result) {
            if (mounted) {
              setState(() {
                _isRecording = false;
                _showVoiceCard = true;
                _recordedText = result;
              });
            }
          }
        ]);
      } else {
        // Mock fallback
        await Future.delayed(const Duration(seconds: 3));
        if (mounted) {
          setState(() {
            _isRecording = false;
            _showVoiceCard = true;
            _recordedText = 'नमस्ते, हमारे इलाके में पानी की समस्या है।';
          });
        }
      }
    }
  }

  void _onSubmit() async {
    final state = context.read<AppState>();
    final category = _selectedCategory.isEmpty ? 'Water' : _selectedCategory;
    String text = _recordedText.isNotEmpty
        ? _recordedText
        : (state.language == 'hi' ? 'नमस्ते, हमारे इलाके में पानी की समस्या है।' : 'Hello, there is a water problem in our area.');

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(
        child: CircularProgressIndicator(color: Color(0xFF5B4FE9)),
      ),
    );

    await state.submitCitizen(
      text: text,
      language: state.language,
      category: category,
      wardId: 'W05',
      customLat: _trackedLat,
      customLng: _trackedLng,
    );

    if (mounted) {
      Navigator.pop(context); // Close loading dialog

      // Reset recording and selection states
      setState(() {
        _recordedText = '';
        _showVoiceCard = false;
        _selectedCategory = '';
        _trackedLat = null;
        _trackedLng = null;
      });

      // Show success modal dialog
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          backgroundColor: const Color(0xFF131324),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: Row(
            children: [
              const Icon(Icons.check_circle_outline, color: Color(0xFF4EDEA3), size: 24),
              const SizedBox(width: 8),
              Text('Grievance Submitted',
                style: GoogleFonts.inter(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            ],
          ),
          content: Text(
            'Your grievance regarding $category has been submitted successfully to the local authorities. Thank you for making our constituency better!',
            style: GoogleFonts.inter(color: const Color(0xFFBBBBDD), height: 1.5),
          ),
          actions: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF5B4FE9),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              onPressed: () => Navigator.pop(context),
              child: Text('OK',
                style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final lang = state.language;

    return Scaffold(
      backgroundColor: const Color(0xFF0D0D18),
      body: Row(children: [
        // ── MAIN SCROLLABLE CONTENT ──
        Expanded(
          child: Column(children: [
            // Header
            _buildHeader(state, lang),
            // Language selector
            _buildLanguageRow(state),
            // Scrollable content
            Expanded(
              child: SingleChildScrollView(
                child: Column(children: [
                  // Mic hero
                  _buildMicHero(lang),
                  // Categories
                  _buildCategoryList(lang),
                  // Voice card (shows after recording)
                  if (_showVoiceCard) _buildVoiceCard(lang),
                  // Submit button
                  _buildSubmitButton(lang),
                  const SizedBox(height: 80),
                ]),
              ),
            ),
          ]),
        ),
      ]),
    );
  }

  Widget _buildHeader(AppState state, String lang) {
    return Container(
      color: const Color(0xFF0D0D18),
      padding: const EdgeInsets.fromLTRB(16, 48, 16, 12),
      child: Center(
        child: Text(
          I18n.t('app_name', lang: lang),
          style: GoogleFonts.inter(
            color: Colors.white, fontSize: 17, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }

  Widget _buildLanguageRow(AppState state) {
    return Container(
      color: const Color(0xFF0D0D18),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: I18n.languages.map((l) {
          final isActive = state.language == l['code'];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: GestureDetector(
              onTap: () => state.setLanguage(l['code']!),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: isActive ? const Color(0xFF5B4FE9) : const Color(0xFF1A1A2E),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isActive ? const Color(0xFF5B4FE9) : const Color(0xFF2A2A3E),
                  ),
                ),
                child: Text(l['label']!,
                  style: GoogleFonts.inter(
                    color: isActive ? Colors.white : const Color(0xFF8888AA),
                    fontSize: 13, fontWeight: FontWeight.w600)),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildMicHero(String lang) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      height: 180,
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A3E),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        // Mic button
        GestureDetector(
          onTap: _onMicTap,
          child: AnimatedBuilder(
            animation: _micScale,
            builder: (context, child) {
              return Transform.scale(
                scale: _isRecording ? _micScale.value : 1.0,
                child: Container(
                  width: 72, height: 72,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    boxShadow: _isRecording ? [
                      BoxShadow(
                        color: const Color(0xFF5B4FE9).withOpacity(0.6),
                        blurRadius: 24, spreadRadius: 8,
                      ),
                    ] : [],
                  ),
                  child: Icon(
                    _isRecording ? Icons.stop : Icons.mic,
                    color: const Color(0xFF3B3BCC),
                    size: 32,
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 14),
        Text(
          _isRecording
            ? I18n.t('listening', lang: lang)
            : I18n.t('speak_issue', lang: lang),
          style: GoogleFonts.inter(
            color: Colors.white, fontSize: 15, fontWeight: FontWeight.w600)),
        if (_isRecording) ...[
          const SizedBox(height: 8),
          _buildWaveformBars(),
        ],
      ]),
    );
  }

  Widget _buildWaveformBars() {
    return AnimatedBuilder(
      animation: _wave,
      builder: (context, _) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(7, (i) {
            final heights = [0.4, 0.7, 1.0, 0.6, 0.9, 0.5, 0.8];
            final h = heights[i] * _wave.value * 20 + 4;
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 2),
              width: 4, height: h,
              decoration: BoxDecoration(
                color: const Color(0xFF5B4FE9).withOpacity(0.8),
                borderRadius: BorderRadius.circular(2),
              ),
            );
          }),
        );
      },
    );
  }

  Widget _buildCategoryList(String lang) {
    final categories = [
      ('Water', '💧', 'cat_water'),
      ('Roads', '🛣️', 'cat_roads'),
      ('Education', '📚', 'cat_education'),
      ('Health', '🏥', 'cat_health'),
      ('Electricity', '⚡', 'cat_electricity'),
      ('Drainage', '🌊', 'cat_drainage'),
      ('Agriculture', '🌾', 'cat_agriculture'),
      ('Other', '🏛️', 'cat_other'),
    ];

    return Column(
      children: categories.map((cat) {
        final isSelected = _selectedCategory == cat.$1;
        return GestureDetector(
          onTap: () => setState(() => _selectedCategory = cat.$1),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            margin: const EdgeInsets.fromLTRB(16, 6, 16, 0),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
            decoration: BoxDecoration(
              color: isSelected
                  ? categoryColor(cat.$1).withOpacity(0.15)
                  : const Color(0xFF111120),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected
                    ? categoryColor(cat.$1).withOpacity(0.6)
                    : const Color(0xFF1E1E30),
                width: isSelected ? 1.5 : 1,
              ),
            ),
            child: Row(children: [
              Text(cat.$2, style: const TextStyle(fontSize: 26)),
              const SizedBox(width: 16),
              Text(I18n.t(cat.$3, lang: lang),
                style: GoogleFonts.inter(
                  color: isSelected ? Colors.white : const Color(0xFFCCCCDD),
                  fontSize: 16, fontWeight: FontWeight.w600)),
              const Spacer(),
              if (isSelected)
                const Icon(Icons.check_circle, color: Color(0xFF5B4FE9), size: 20)
              else
                const Icon(Icons.chevron_right, color: Color(0xFF4444AA), size: 20),
            ]),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildVoiceCard(String lang) {
    String nativeText = _recordedText.isNotEmpty
        ? _recordedText
        : (lang == 'hi' ? 'नमस्ते, हमारे इलाके में पानी की समस्या है।' : 'Hello, there is a problem in our area.');
    String translationText = _recordedText.isNotEmpty
        ? '"Live translation will process on submit..."'
        : '"Hello, there is a water problem in our area."';

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF111120),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF2A2A4A)),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        // Waveform + duration row
        Row(children: [
          // Static waveform bars
          Row(children: [3, 8, 14, 10, 7, 12, 6, 9, 4, 11].map((h) =>
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 1.5),
              width: 3, height: h.toDouble(),
              decoration: BoxDecoration(
                color: const Color(0xFF5B4FE9).withOpacity(0.8),
                borderRadius: BorderRadius.circular(2),
              ),
            )
          ).toList()),
          const Spacer(),
          Text('0:12',
            style: GoogleFonts.inter(color: const Color(0xFF8888AA), fontSize: 12)),
        ]),
        const SizedBox(height: 10),
        // Hindi text
        Text(
          nativeText,
          style: GoogleFonts.inter(
            color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600)),
        const SizedBox(height: 6),
        // English translation
        Text(translationText,
          style: GoogleFonts.inter(
            color: const Color(0xFF8888AA),
            fontSize: 13, fontStyle: FontStyle.italic)),
      ]),
    );
  }

  Widget _buildSubmitButton(String lang) {
    final bool isInvalid = _recordedText.isEmpty && _selectedCategory.isEmpty;

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 20, 16, 0),
      width: double.infinity,
      child: ElevatedButton(
        onPressed: isInvalid ? () {} : _onSubmit,
        style: ElevatedButton.styleFrom(
          backgroundColor: isInvalid ? const Color(0xFF1E1420) : const Color(0xFF5B4FE9),
          padding: const EdgeInsets.symmetric(vertical: 18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: isInvalid ? const BorderSide(color: Colors.red, width: 1.5) : BorderSide.none,
          ),
          elevation: 0,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              isInvalid
                  ? 'please select any issue on the above'
                  : I18n.t('submit', lang: lang) + ' Grievance',
              style: GoogleFonts.inter(
                color: isInvalid ? Colors.red : Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w700,
              ),
            ),
            if (!isInvalid) ...[
              const SizedBox(width: 8),
              const Icon(Icons.arrow_forward, color: Colors.white, size: 18),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNav(AppState state) {
    final tabs = [
      (Icons.home, 'Home', 0),
      (Icons.notifications_outlined, 'Alerts', -1),
      (Icons.person_outline, 'Profile', -1),
    ];
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF0D0D18),
        border: Border(top: BorderSide(color: Color(0xFF1E1E30))),
      ),
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: tabs.map((tab) {
          final isActive = tab.$3 == 0;
          return GestureDetector(
            onTap: () { if (tab.$3 >= 0) state.setPortal(tab.$3); },
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                decoration: BoxDecoration(
                  color: isActive ? const Color(0xFF5B4FE9).withOpacity(0.15) : Colors.transparent,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Icon(tab.$1,
                  color: isActive ? const Color(0xFF5B4FE9) : const Color(0xFF666688),
                  size: 22),
              ),
              const SizedBox(height: 2),
              Text(tab.$2,
                style: GoogleFonts.inter(
                  color: isActive ? const Color(0xFF5B4FE9) : const Color(0xFF666688),
                  fontSize: 10, fontWeight: FontWeight.w500)),
            ]),
          );
        }).toList(),
      ),
    );
  }
}
