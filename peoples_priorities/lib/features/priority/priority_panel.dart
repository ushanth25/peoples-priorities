import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../core/providers/app_state.dart';
import '../../core/models/models.dart';
import '../../core/data/mock_repository.dart';
import '../../core/services/report_service.dart';

class PriorityPanel extends StatefulWidget {
  const PriorityPanel({super.key});
  @override
  State<PriorityPanel> createState() => _PriorityPanelState();
}

class _PriorityPanelState extends State<PriorityPanel> {
  // Priority weights (adjustable sliders)
  double _demandWeight = 0.35;
  double _demoGapWeight = 0.30;
  double _infraGapWeight = 0.25;
  double _recurrenceWeight = 0.10;

  double _recalcScore(Submission s) {
    final ward = MockRepository.wardById(s.wardId);
    final demandScore = s.severity.toDouble();
    final demoGap = ward.bplPct * 10;
    final infraGap = ward.infraGapScore * 10;
    final recurrence = 0.8;
    return (demandScore * _demandWeight +
            demoGap * _demoGapWeight +
            infraGap * _infraGapWeight +
            recurrence * _recurrenceWeight) * 10;
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final submissions = state.submissions;
    final sorted = submissions.map((s) {
      final newScore = _recalcScore(s);
      return Submission(
        id: s.id, wardId: s.wardId, lat: s.lat, lng: s.lng,
        language: s.language, originalText: s.originalText, englishText: s.englishText,
        category: s.category, subcategory: s.subcategory, severity: s.severity,
        sentiment: s.sentiment, urgency: s.urgency, status: s.status,
        citizen: s.citizen, date: s.date, hasPhoto: s.hasPhoto,
        hasVoice: s.hasVoice, clusterId: s.clusterId, priorityScore: newScore,
        mpAction: s.mpAction, mpActionDate: s.mpActionDate,
      );
    }).toList()
      ..sort((a, b) => b.priorityScore.compareTo(a.priorityScore));

    return Scaffold(
      backgroundColor: const Color(0xFF0D0D18),
      body: Row(children: [
        // Left: Ranked list
        Expanded(
          child: Column(children: [
            _buildHeader(),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: sorted.length,
                itemBuilder: (context, i) => _buildRankedCard(sorted[i] as dynamic, i + 1),
              ),
            ),
          ]),
        ),
        // Right: Weight sliders
        Container(
          width: 280,
          decoration: const BoxDecoration(
            color: Color(0xFF0A0A14),
            border: Border(left: BorderSide(color: Color(0xFF1E1E30))),
          ),
          child: _buildWeightsPanel(sorted, state),
        ),
      ]),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
      decoration: const BoxDecoration(
        color: Color(0xFF0D0D18),
        border: Border(bottom: BorderSide(color: Color(0xFF1E1E30))),
      ),
      child: Row(children: [
        const Text('🏆', style: TextStyle(fontSize: 20)),
        const SizedBox(width: 10),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Priority Ranker',
            style: GoogleFonts.inter(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w800)),
          Text('AI-ranked by demand × demographic gap × infra gap',
            style: GoogleFonts.inter(color: const Color(0xFF8888AA), fontSize: 11)),
        ]),
        const Spacer(),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: const Color(0xFF5B4FE9).withOpacity(0.15),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: const Color(0xFF5B4FE9).withOpacity(0.4)),
          ),
          child: Text('${MockRepository.totalSubmissions} submissions',
            style: GoogleFonts.inter(color: const Color(0xFF818CF8), fontSize: 12, fontWeight: FontWeight.w600)),
        ),
      ]),
    );
  }

  Widget _buildRankedCard(dynamic sub, int rank) {
    final scoreColor = sub.priorityScore >= 90
        ? const Color(0xFFEF4444)
        : sub.priorityScore >= 80
            ? const Color(0xFFF59E0B)
            : const Color(0xFF10B981);

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF0F0F1E),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF1E1E3A)),
      ),
      child: Row(children: [
        // Rank number
        Container(
          width: 32, height: 32,
          decoration: BoxDecoration(
            color: rank <= 3
                ? scoreColor.withOpacity(0.2)
                : const Color(0xFF1A1A2E),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(child: Text('#$rank',
            style: GoogleFonts.inter(
              color: rank <= 3 ? scoreColor : const Color(0xFF8888AA),
              fontSize: 12, fontWeight: FontWeight.w800))),
        ),
        const SizedBox(width: 12),
        Text(categoryEmoji(sub.category), style: const TextStyle(fontSize: 22)),
        const SizedBox(width: 10),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(sub.subcategory,
            style: GoogleFonts.inter(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w700)),
          Text('${sub.wardId} · ${sub.citizen}',
            style: GoogleFonts.inter(color: const Color(0xFF8888AA), fontSize: 11)),
          const SizedBox(height: 6),
          LinearProgressIndicator(
            value: sub.priorityScore / 100,
            color: scoreColor, backgroundColor: scoreColor.withOpacity(0.15),
            minHeight: 4, borderRadius: BorderRadius.circular(2),
          ),
        ])),
        const SizedBox(width: 12),
        Column(children: [
          Text(sub.priorityScore.toStringAsFixed(1),
            style: GoogleFonts.inter(color: scoreColor, fontSize: 18, fontWeight: FontWeight.w800)),
          Row(children: [
            _actionBtn(Icons.check_circle_outline, const Color(0xFF10B981)),
            const SizedBox(width: 4),
            _actionBtn(Icons.search, const Color(0xFF3B82F6)),
            const SizedBox(width: 4),
            _actionBtn(Icons.forward, const Color(0xFF8888AA)),
          ]),
        ]),
      ]),
    );
  }

  Widget _actionBtn(IconData icon, Color color) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Icon(icon, size: 14, color: color),
      ),
    );
  }

  Widget _buildWeightsPanel(List<Submission> sorted, AppState state) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Priority Weights',
          style: GoogleFonts.inter(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w700)),
        const SizedBox(height: 6),
        Text('Adjust to re-rank in real time',
          style: GoogleFonts.inter(color: const Color(0xFF8888AA), fontSize: 11)),
        const SizedBox(height: 20),
        _buildSlider('Citizen Demand', _demandWeight, const Color(0xFFEF4444),
          (v) => setState(() => _demandWeight = v)),
        _buildSlider('Demographic Gap', _demoGapWeight, const Color(0xFF8B5CF6),
          (v) => setState(() => _demoGapWeight = v)),
        _buildSlider('Infrastructure Gap', _infraGapWeight, const Color(0xFF3B82F6),
          (v) => setState(() => _infraGapWeight = v)),
        _buildSlider('Recurrence', _recurrenceWeight, const Color(0xFF10B981),
          (v) => setState(() => _recurrenceWeight = v)),
        const SizedBox(height: 16),
        // Formula box
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFF0A0A18),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: const Color(0xFF2A2A4A)),
          ),
          child: Column(children: [
            Text('Priority Formula',
              style: GoogleFonts.inter(color: const Color(0xFF8888AA), fontSize: 10, fontWeight: FontWeight.w700)),
            const SizedBox(height: 6),
            Text(
              'Score = (Demand × ${_demandWeight.toStringAsFixed(2)}) +\n'
              '(Demo × ${_demoGapWeight.toStringAsFixed(2)}) +\n'
              '(Infra × ${_infraGapWeight.toStringAsFixed(2)}) +\n'
              '(Recurrence × ${_recurrenceWeight.toStringAsFixed(2)})',
              style: GoogleFonts.sourceCodePro(color: const Color(0xFF818CF8), fontSize: 10, height: 1.5),
            ),
          ]),
        ),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () {
              ReportService.generateAndPrintReport(
                constituency: 'Priya Nagar Constituency',
                submissions: sorted,
                clusters: state.clusters,
              );
            },
            icon: const Icon(Icons.description_outlined, size: 14),
            label: const Text('Generate PDF Report', style: TextStyle(fontSize: 12)),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1E293B),
              padding: const EdgeInsets.symmetric(vertical: 12),
            ),
          ),
        ),
      ]),
    );
  }

  Widget _buildSlider(String label, double value, Color color, ValueChanged<double> onChanged) {
    return Column(children: [
      Row(children: [
        Text(label, style: GoogleFonts.inter(color: const Color(0xFFBBBBDD), fontSize: 12)),
        const Spacer(),
        Text('${(value * 100).toInt()}%',
          style: GoogleFonts.inter(color: color, fontSize: 12, fontWeight: FontWeight.w700)),
      ]),
      SliderTheme(
        data: SliderThemeData(
          activeTrackColor: color, inactiveTrackColor: color.withOpacity(0.2),
          thumbColor: color, overlayColor: color.withOpacity(0.15),
          trackHeight: 4,
        ),
        child: Slider(value: value, onChanged: onChanged, min: 0, max: 0.6),
      ),
      const SizedBox(height: 8),
    ]);
  }
}
