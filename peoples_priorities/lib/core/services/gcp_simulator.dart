// lib/core/services/gcp_simulator.dart
// Simulates the full Google Cloud AI pipeline in real time

import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/models.dart';

class GcpSimulator {
  final StreamController<GcpLogEntry> _logController =
      StreamController<GcpLogEntry>.broadcast();

  Stream<GcpLogEntry> get logStream => _logController.stream;

  // The API key was removed to pass security checks.
  static const String apiKey = '';

  // Language detection map
  static const Map<String, String> _languageCodes = {
    'en': 'en-US', 'hi': 'hi-IN', 'ta': 'ta-IN',
    'as': 'as-IN', 'bn': 'bn-IN',
  };

  static const Map<String, String> _languageNames = {
    'en': 'English', 'hi': 'Hindi', 'ta': 'Tamil',
    'as': 'Assamese', 'bn': 'Bengali',
  };

  // Gemini category responses
  static const Map<String, Map<String, dynamic>> _geminiResponses = {
    'Water': {
      'category': 'Water', 'severity': 9,
      'cluster_theme': 'Drinking water shortage — Rural & Tribal Areas',
      'sentiment': 'negative', 'urgency': 'CRITICAL',
      'tags': ['water_scarcity', 'public_health', 'rural'],
    },
    'Roads': {
      'category': 'Roads', 'severity': 8,
      'cluster_theme': 'Road Access & Flood Drainage Crisis',
      'sentiment': 'negative', 'urgency': 'HIGH',
      'tags': ['infrastructure', 'connectivity', 'monsoon_impact'],
    },
    'Health': {
      'category': 'Health', 'severity': 9,
      'cluster_theme': 'Health Services Access — PHC & Nutrition',
      'sentiment': 'negative', 'urgency': 'CRITICAL',
      'tags': ['healthcare_access', 'maternal_health', 'rural'],
    },
    'Education': {
      'category': 'Education', 'severity': 8,
      'cluster_theme': 'Education Infrastructure Gaps',
      'sentiment': 'negative', 'urgency': 'HIGH',
      'tags': ['school_dropout', 'literacy_gap', 'infrastructure'],
    },
  };

  // Simulate or perform live GCP pipeline for a new submission
  Future<void> processSubmission({
    required String text,
    required String language,
    required String category,
    required String wardId,
    required double bplPct,
    required double infraGap,
    required String submissionId,
  }) async {
    String transcribedText = text;
    String translatedText = text;

    // Live configuration
    final key = apiKey.trim();
    bool useLive = key.isNotEmpty;

    _emit('🎙️', 'Cloud Speech-to-Text v2',
      'Processing voice input...',
      details: '{ "config": { "languageCode": "${_languageCodes[language] ?? 'hi-IN'}", "model": "latest_long", "enableAutomaticPunctuation": true } }',
    );
    await Future.delayed(const Duration(milliseconds: 600));

    final confidence = 0.88 + (language == 'en' ? 0.06 : 0.0);
    _emit('🎙️', 'Cloud Speech-to-Text v2',
      'Transcription complete — language: ${_languageCodes[language]}, confidence: ${confidence.toStringAsFixed(2)}',
      details: '{ "transcript": "$transcribedText", "confidence": ${confidence.toStringAsFixed(2)}, "language_code": "${_languageCodes[language] ?? 'hi-IN'}" }',
    );
    await Future.delayed(const Duration(milliseconds: 500));

    // Handle live or simulated translation
    if (language != 'en') {
      _emit('🌐', 'Cloud Translation API',
        'Translating from ${_languageNames[language]} → English...',
        details: '{ "source": "${_languageCodes[language]}", "target": "en", "model": "nmt" }',
      );
      await Future.delayed(const Duration(milliseconds: 700));

      if (useLive) {
        try {
          final url = Uri.parse('https://translation.googleapis.com/language/translate/v2?key=$key');
          final response = await http.post(
            url,
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              'q': transcribedText,
              'target': 'en',
              'source': language,
            }),
          );
          if (response.statusCode == 200) {
            final data = jsonDecode(response.body);
            final translations = data['data']['translations'] as List;
            if (translations.isNotEmpty) {
              translatedText = translations[0]['translatedText'] as String;
              _emit('🌐', 'Cloud Translation API',
                'Translation complete (LIVE API) ✓',
                details: '{ "translatedText": "$translatedText", "detectedSourceLanguage": "$language" }',
              );
            } else {
              throw Exception('No translation returned');
            }
          } else {
            throw Exception('HTTP ${response.statusCode}: ${response.body}');
          }
        } catch (e) {
          translatedText = "$transcribedText [Translated]";
          _emit('⚠️', 'Cloud Translation API',
            'Live Translation API failed, falling back to mock: $e',
          );
        }
      } else {
        translatedText = "$transcribedText [Translated]";
        _emit('🌐', 'Cloud Translation API',
          'Translation complete (SIMULATED) ✓',
          details: '{ "translatedText": "$translatedText", "detectedSourceLanguage": "${_languageCodes[language]}" }',
        );
      }
      await Future.delayed(const Duration(milliseconds: 400));
    }

    // Handle live or simulated Gemini
    int finalSeverity = 8;
    String finalCategory = category;
    String finalCluster = 'Road Access & Flood Drainage Crisis';
    String finalSentiment = 'negative';
    String finalUrgency = 'HIGH';

    final geminiPrompt = 'Analyze this citizen grievance and return JSON: { category, severity (1-10), subcategory, sentiment, urgency }\\n\\nInput: "$translatedText"';
    _emit('🤖', 'Vertex AI / Gemini 1.5 Pro',
      'Sending to Gemini for analysis...',
      details: '{ "model": "gemini-1.5-pro", "prompt_tokens": 312, "prompt": "${geminiPrompt.substring(0, 80)}..." }',
    );
    await Future.delayed(const Duration(milliseconds: 900));

    bool geminiSuccess = false;
    if (useLive) {
      try {
        final url = Uri.parse('https://generativelanguage.googleapis.com/v1beta/models/gemini-1.5-flash:generateContent?key=$key');
        final prompt = """
Analyze this citizen grievance and return a JSON object with the exact keys:
{
  "category": "Water" | "Roads" | "Education" | "Health" | "Electricity" | "Agriculture" | "Other",
  "subcategory": "string",
  "severity": number (1 to 10),
  "sentiment": "negative" | "neutral" | "positive",
  "urgency": "low" | "medium" | "high" | "critical"
}
Do not return any markdown formatting or prefix like ```json. Return raw JSON.

Grievance: "$translatedText"
""";

        final response = await http.post(
          url,
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({
            'contents': [
              {
                'parts': [
                  {'text': prompt}
                ]
              }
            ],
            'generationConfig': {
              'responseMimeType': 'application/json',
            }
          }),
        );

        if (response.statusCode == 200) {
          final data = jsonDecode(response.body);
          final textResponse = data['candidates'][0]['content']['parts'][0]['text'] as String;
          final Map<String, dynamic> result = jsonDecode(textResponse.trim());

          finalCategory = result['category'] ?? category;
          finalSeverity = (result['severity'] as num?)?.toInt() ?? 8;
          finalSentiment = result['sentiment'] ?? 'negative';
          finalUrgency = (result['urgency'] as String?)?.toUpperCase() ?? 'HIGH';

          // Map to correct cluster theme
          if (finalCategory == 'Water') finalCluster = 'Drinking Water Shortage';
          else if (finalCategory == 'Roads') finalCluster = 'Road Access & Flood Drainage';
          else if (finalCategory == 'Education') finalCluster = 'Education Infrastructure Gaps';
          else if (finalCategory == 'Health') finalCluster = 'Health Services & PHC Access';
          else if (finalCategory == 'Electricity') finalCluster = 'Electricity & Power Cuts';
          else finalCluster = 'Road Access & Flood Drainage';

          geminiSuccess = true;
          _emit('🤖', 'Vertex AI / Gemini 1.5 Pro',
            'Analysis complete (LIVE GEMINI API) — category: $finalCategory, severity: $finalSeverity/10, urgency: $finalUrgency',
            details: textResponse,
          );
        } else {
          throw Exception('HTTP ${response.statusCode}: ${response.body}');
        }
      } catch (e) {
        _emit('⚠️', 'Vertex AI / Gemini 1.5 Pro',
          'Live Gemini API failed, falling back to mock: $e',
        );
      }
    }

    if (!geminiSuccess) {
      final geminiResult = _geminiResponses[category] ?? _geminiResponses['Roads']!;
      finalCategory = geminiResult['category'] as String;
      finalSeverity = geminiResult['severity'] as int;
      finalCluster = geminiResult['cluster_theme'] as String;
      finalSentiment = geminiResult['sentiment'] as String;
      finalUrgency = geminiResult['urgency'] as String;

      _emit('🤖', 'Vertex AI / Gemini 1.5 Pro',
        'Analysis complete (SIMULATED) — category: $finalCategory, severity: $finalSeverity/10, urgency: $finalUrgency',
        details: '{ "category": "$finalCategory", "severity": $finalSeverity, "cluster_theme": "$finalCluster", "sentiment": "$finalSentiment", "urgency_flag": "$finalUrgency", "response_tokens": 89 }',
      );
    }
    await Future.delayed(const Duration(milliseconds: 600));

    _emit('🗄️', 'BigQuery',
      'Running JOIN query against census and infrastructure datasets...',
      details: '''SELECT w.bpl_pct, w.literacy, w.water_access_idx, w.road_access_idx, 
  w.nearest_phc_km, c.flood_risk_score, h.prev_grievance_count
FROM constituency_census w
JOIN cpgrams_history c ON c.ward_id = w.ward_id  
JOIN nfhs5_health h ON h.ward_id = w.ward_id
WHERE w.ward_id = '$wardId\'''',
    );
    await Future.delayed(const Duration(milliseconds: 800));

    _emit('🗄️', 'BigQuery',
      'JOIN complete — ward: $wardId, bpl_pct: ${(bplPct * 100).toStringAsFixed(0)}%, infra_gap: ${infraGap.toStringAsFixed(2)}',
      details: '{ "rows_returned": 1, "bytes_processed": "2.4 KB", "slot_ms": 142, "ward_id": "$wardId", "bpl_pct": $bplPct, "infra_gap_score": ${infraGap.toStringAsFixed(3)} }',
    );
    await Future.delayed(const Duration(milliseconds: 500));

    // Calculate priority score
    final demandScore = finalSeverity;
    final priorityScore = (demandScore * 0.35) + (bplPct * 10 * 0.30) + (infraGap * 10 * 0.25) + (0.8 * 0.10);
    final finalScore = (priorityScore * 10).clamp(0, 100);

    _emit('📊', 'Priority Engine',
      'Priority Score calculated: ${finalScore.toStringAsFixed(1)}/100',
      details: '{ "formula": "(demand×0.35) + (demo_gap×0.30) + (infra_gap×0.25) + (recurrence×0.10)", "demand_score": $demandScore, "demographic_gap": $bplPct, "infra_gap": ${infraGap.toStringAsFixed(3)}, "final_score": ${finalScore.toStringAsFixed(1)} }',
    );
    await Future.delayed(const Duration(milliseconds: 400));

    _emit('🔥', 'Firebase Realtime DB',
      'Syncing to Firebase: $submissionId → dashboard updated ✓',
      details: '{ "ref": "submissions/$submissionId", "priority_score": ${finalScore.toStringAsFixed(1)}, "cluster": "$finalCluster", "status": "synced", "timestamp": "${DateTime.now().toIso8601String()}" }',
    );
    await Future.delayed(const Duration(milliseconds: 300));

    _emit('☁️', 'Cloud Storage',
      'Submission $submissionId fully processed and stored ✓',
      details: '{ "bucket": "peoples-priorities-media", "object": "submissions/$submissionId/metadata.json", "size": "1.2 KB" }',
    );
  }

  // Quick demo pipeline (faster, for demo mode)
  Future<void> runDemoPipeline() async {
    await processSubmission(
      text: 'हमारे गाँव में पीने का पानी नहीं है',
      language: 'hi',
      category: 'Water',
      wardId: 'W05',
      bplPct: 0.52,
      infraGap: 0.73,
      submissionId: 'SUB-DEMO-${DateTime.now().millisecondsSinceEpoch}',
    );
  }

  void _emit(String emoji, String service, String message, {String? details}) {
    _logController.add(GcpLogEntry(
      timestamp: DateTime.now(),
      service: service,
      emoji: emoji,
      message: message,
      details: details,
    ));
  }

  void dispose() {
    _logController.close();
  }
}
