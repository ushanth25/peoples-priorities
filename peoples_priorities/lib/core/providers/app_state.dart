// lib/core/providers/app_state.dart
import 'package:flutter/foundation.dart';
import '../models/models.dart';
import '../data/mock_repository.dart';
import '../services/gcp_simulator.dart';

class AppState extends ChangeNotifier {
  // === CURRENT VIEW ===
  int _currentPortal = 6; // 0=Citizen, 1=Dashboard, 2=GCP, 3=Notifications, 4=Settings, 5=Profile, 6=Auth
  int get currentPortal => _currentPortal;
  void setPortal(int p) { _currentPortal = p; notifyListeners(); }

  // === AUTHENTICATION ===
  bool _isLoggedIn = false;
  bool get isLoggedIn => _isLoggedIn;

  bool _isAdmin = false;
  bool get isAdmin => _isAdmin;

  bool loginPublic(String contact, String password) {
    _isLoggedIn = true;
    _isAdmin = false;
    _currentPortal = 0; // Go to Citizen Portal
    notifyListeners();
    return true;
  }

  bool loginAdmin(String officialId, String password) {
    final id = officialId.trim();
    final pwd = password.trim();
    // Allow 'admin' / official ID prefix and password 'admin' / 'admin123' / 'mp2026'
    if ((id.toLowerCase() == 'admin' || id.startsWith('GOV-')) && (pwd == 'admin' || pwd == 'admin123' || pwd == 'mp2026')) {
      _isLoggedIn = true;
      _isAdmin = true;
      _currentPortal = 1; // Go to MP Dashboard
      notifyListeners();
      return true;
    }
    return false;
  }

  void logout() {
    _isLoggedIn = false;
    _isAdmin = false;
    _currentPortal = 6; // Redirect back to Auth Portal
    notifyListeners();
  }

  void logoutAdmin() {
    logout();
  }

  // === DASHBOARD SECTIONS ===
  String _activeDashboardSection = 'map';
  String get activeDashboardSection => _activeDashboardSection;
  void setActiveDashboardSection(String section) {
    _activeDashboardSection = section;
    _currentPortal = 1; // Switch portal to MP Dashboard
    notifyListeners();
  }

  // === LANGUAGE ===
  String _language = 'en';
  String get language => _language;
  void setLanguage(String lang) { _language = lang; notifyListeners(); }

  // === SUBMISSIONS ===
  List<Submission> _submissions = List.from(MockRepository.submissions);
  List<Submission> get submissions => _submissions;
  List<Submission> get sortedByPriority {
    final sorted = List<Submission>.from(_submissions);
    sorted.sort((a, b) => b.priorityScore.compareTo(a.priorityScore));
    return sorted;
  }

  // === CLUSTERS ===
  List<Cluster> get clusters => MockRepository.clusters;
  String? _activeClusterId;
  String? get activeClusterId => _activeClusterId;
  void setActiveCluster(String? id) { _activeClusterId = id; notifyListeners(); }

  // === PRIORITY WEIGHTS (adjustable sliders) ===
  PriorityWeights _weights = const PriorityWeights();
  PriorityWeights get weights => _weights;
  void updateWeights(PriorityWeights w) { _weights = w; notifyListeners(); }

  double recalcScore(Submission s) {
    final ward = MockRepository.wardById(s.wardId);
    final demandScore = s.severity.toDouble();
    final demoGap = ward.bplPct * 10;
    final infraGap = ward.infraGapScore * 10;
    final recurrence = 0.8;
    return (demandScore * _weights.demand +
            demoGap * _weights.demographicGap +
            infraGap * _weights.infrastructureGap +
            recurrence * _weights.recurrence) * 10;
  }

  // === MAP OVERLAYS ===
  String _activeOverlay = 'none';
  String get activeOverlay => _activeOverlay;
  void setOverlay(String o) { _activeOverlay = o; notifyListeners(); }

  // === GCP CONSOLE LOGS ===
  final List<GcpLogEntry> _logs = [];
  List<GcpLogEntry> get logs => _logs;
  late final GcpSimulator _gcpSim;
  bool _gcpRunning = false;
  bool get gcpRunning => _gcpRunning;

  AppState() {
    _gcpSim = GcpSimulator();
    _gcpSim.logStream.listen((entry) {
      _logs.add(entry);
      notifyListeners();
    });
  }

  void clearLogs() { _logs.clear(); notifyListeners(); }

  Future<void> runDemoPipeline() async {
    if (_gcpRunning) return;
    _gcpRunning = true;
    notifyListeners();
    await _gcpSim.runDemoPipeline();
    _gcpRunning = false;
    notifyListeners();
  }

  // === WARD SELECTION ON MAP ===
  String? _selectedWardId;
  String? get selectedWardId => _selectedWardId;
  void selectWardOnMap(String wardId) {
    _selectedWardId = wardId;
    setActiveDashboardSection('map'); // Switch section to Map
  }
  void clearSelectedWard() {
    _selectedWardId = null;
  }

  Future<void> submitCitizen({
    required String text,
    required String language,
    required String category,
    required String wardId,
    double? customLat,
    double? customLng,
  }) async {
    if (_gcpRunning) return;
    _gcpRunning = true;
    if (_isAdmin) {
      _currentPortal = 2; // switch to GCP console automatically only for admin
    }
    notifyListeners();

    // Map nearest ward if custom lat/lng are supplied
    String finalWardId = wardId;
    double finalLat = 23.2700; // default Town Centre
    double finalLng = 77.4050;

    if (customLat != null && customLng != null) {
      finalLat = customLat;
      finalLng = customLng;
      double minDistance = double.infinity;
      for (final w in MockRepository.wards) {
        final dist = (w.lat - customLat) * (w.lat - customLat) + (w.lng - customLng) * (w.lng - customLng);
        if (dist < minDistance) {
          minDistance = dist;
          finalWardId = w.id;
        }
      }
    } else {
      final ward = MockRepository.wardById(wardId);
      finalLat = ward.lat;
      finalLng = ward.lng;
    }

    final finalWard = MockRepository.wardById(finalWardId);
    final newId = 'SUB-LIVE-${_submissions.length + 1}';

    await _gcpSim.processSubmission(
      text: text, language: language, category: category,
      wardId: finalWardId, bplPct: finalWard.bplPct,
      infraGap: finalWard.infraGapScore, submissionId: newId,
    );

    // Add to submissions list
    final newSub = Submission(
      id: newId, wardId: finalWardId, lat: finalLat, lng: finalLng,
      language: language, originalText: text, englishText: text,
      category: category, subcategory: category, severity: 8,
      sentiment: 'negative', urgency: SubmissionUrgency.high,
      status: SubmissionStatus.aiProcessed, citizen: 'New Citizen',
      date: DateTime.now(), hasPhoto: false, hasVoice: true,
      clusterId: 'C01', priorityScore: 89.0,
    );
    _submissions = [newSub, ..._submissions];
    _gcpRunning = false;
    notifyListeners();
  }

  // === DEMO MODE ===
  bool _demoMode = false;
  bool get demoMode => _demoMode;
  int _demoStep = 0;
  int get demoStep => _demoStep;

  void startDemo() {
    _demoMode = true;
    _demoStep = 0;
    _currentPortal = 1;
    notifyListeners();
  }

  void nextDemoStep() {
    _demoStep++;
    notifyListeners();
  }

  void stopDemo() {
    _demoMode = false;
    _demoStep = 0;
    notifyListeners();
  }

  // === MP ACTIONS ===
  void approveSubmission(String id, String action) {
    final idx = _submissions.indexWhere((s) => s.id == id);
    if (idx == -1) return;
    // In real app: would call Firebase
    notifyListeners();
  }

  @override
  void dispose() {
    _gcpSim.dispose();
    super.dispose();
  }
}
