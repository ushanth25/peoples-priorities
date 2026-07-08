// lib/features/projects/projects_panel.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_theme.dart';
import '../../core/data/mock_repository.dart';

class ProjectsPanel extends StatefulWidget {
  const ProjectsPanel({super.key});
  @override
  State<ProjectsPanel> createState() => _ProjectsPanelState();
}

class _ProjectsPanelState extends State<ProjectsPanel> {
  String? _selectedProposalId = 'PROP-A';

  @override
  Widget build(BuildContext context) {
    final proposals = MockRepository.proposals;
    final selected = proposals.firstWhere((p) => p.id == _selectedProposalId, orElse: () => proposals.first);

    return Scaffold(
      backgroundColor: const Color(0xFF0D0D18),
      body: Row(children: [
        // Left side: list of proposals
        Expanded(
          flex: 2,
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                border: Border(bottom: BorderSide(color: Color(0xFF1E1E30))),
              ),
              child: Text(
                'Competing Development Projects',
                style: GoogleFonts.inter(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w800),
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: proposals.length,
                itemBuilder: (context, i) {
                  final p = proposals[i];
                  final isSelected = p.id == _selectedProposalId;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedProposalId = p.id),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: isSelected ? const Color(0xFF1A1A3E) : const Color(0xFF0F0F1E),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isSelected ? const Color(0xFF5B4FE9) : const Color(0xFF1E1E30),
                        ),
                      ),
                      child: Row(children: [
                        Text(p.icon, style: const TextStyle(fontSize: 28)),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Text(p.title,
                                style: GoogleFonts.inter(
                                    color: Colors.white, fontSize: 14, fontWeight: FontWeight.w700)),
                            const SizedBox(height: 4),
                            Text(p.subtitle,
                                style: GoogleFonts.inter(color: const Color(0xFF8888AA), fontSize: 11)),
                          ]),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: const Color(0xFF10B981).withOpacity(0.15),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            'Score: ${p.aiScore}',
                            style: GoogleFonts.inter(
                                color: const Color(0xFF10B981), fontSize: 12, fontWeight: FontWeight.w700),
                          ),
                        ),
                      ]),
                    ),
                  );
                },
              ),
            ),
          ]),
        ),
        // Right side: AI Decision details
        Expanded(
          flex: 3,
          child: Container(
            decoration: const BoxDecoration(
              color: Color(0xFF0A0A14),
              border: Border(left: BorderSide(color: Color(0xFF1E1E30))),
            ),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  const Icon(Icons.auto_awesome, color: Color(0xFF818CF8), size: 18),
                  const SizedBox(width: 8),
                  Text('GEMINI DECISION RECOMMENDATION',
                      style: GoogleFonts.inter(
                          color: const Color(0xFF818CF8), fontSize: 11, fontWeight: FontWeight.w700)),
                ]),
                const SizedBox(height: 16),
                Text(selected.title,
                    style: GoogleFonts.inter(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800)),
                Text(selected.subtitle,
                    style: GoogleFonts.inter(color: const Color(0xFF8888AA), fontSize: 13)),
                const SizedBox(height: 20),
                _buildMetricsGrid(selected),
                const SizedBox(height: 24),
                _buildGeminiVerdictBox(selected),
                const SizedBox(height: 24),
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.check_circle_outline, size: 16),
                  label: const Text('Approve for FY Allocation'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF5B4FE9),
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                ),
              ]),
            ),
          ),
        ),
      ]),
    );
  }

  Widget _buildMetricsGrid(dynamic p) {
    final metrics = [
      ('Est. Cost', '${p.estCostLakhs} Lakhs', Icons.currency_rupee, const Color(0xFFEF4444)),
      ('Beneficiaries', '${p.beneficiaries}', Icons.people_outline, const Color(0xFF3B82F6)),
      ('Citizen Demand', '${p.citizenDemand} reports', Icons.comment_outlined, const Color(0xFFF59E0B)),
      ('Infra Gap Index', '${(p.infrastructureGapScore * 10).toStringAsFixed(1)}/10', Icons.home_work_outlined, const Color(0xFF10B981)),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 2.2,
      ),
      itemCount: metrics.length,
      itemBuilder: (context, i) {
        final m = metrics[i];
        return Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFF111120),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: const Color(0xFF1E1E30)),
          ),
          child: Row(children: [
            Icon(m.$3, color: m.$4, size: 24),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(m.$1, style: GoogleFonts.inter(color: const Color(0xFF8888AA), fontSize: 11)),
                Text(m.$2, style: GoogleFonts.inter(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w700)),
              ],
            ),
          ]),
        );
      },
    );
  }

  Widget _buildGeminiVerdictBox(dynamic p) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF111120),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF2A2A4A)),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          const Icon(Icons.psychology, color: Color(0xFF818CF8), size: 20),
          const SizedBox(width: 8),
          Text('AI Assessment Analysis',
              style: GoogleFonts.inter(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w700)),
        ]),
        const SizedBox(height: 12),
        Text(
          'Impact Summary: ${p.annualImpact}\n\n'
          'Recommendation: ${p.fyRecommendation}. Analysis shows that this investment yields the highest utility gain for priority population demographics.',
          style: GoogleFonts.inter(color: const Color(0xFFBBBBDD), fontSize: 12, height: 1.5),
        ),
      ]),
    );
  }
}
