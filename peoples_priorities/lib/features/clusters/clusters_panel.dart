// lib/features/clusters/clusters_panel.dart
// Pixel-matched to Stitch design: AI Theme Clusters with Gemini summary

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_theme.dart';
import '../../core/providers/app_state.dart';
import '../../core/data/mock_repository.dart';
import '../../core/models/models.dart';

class ClustersPanel extends StatefulWidget {
  const ClustersPanel({super.key});
  @override
  State<ClustersPanel> createState() => _ClustersPanelState();
}

class _ClustersPanelState extends State<ClustersPanel>
    with SingleTickerProviderStateMixin {
  String _activeClusterId = 'C02'; // Water is expanded by default
  bool _reClusterLoading = false;
  late AnimationController _shimmerCtrl;

  @override
  void initState() {
    super.initState();
    _shimmerCtrl = AnimationController(
      duration: const Duration(seconds: 2), vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _shimmerCtrl.dispose();
    super.dispose();
  }

  // Design data matching Stitch exactly
  static const _clusterData = [
    (
      id: 'C02',
      name: 'Water &\nInfrastructure',
      icon: '💧',
      badge: 'CRITICAL PRIORITY',
      badgeColor: Color(0xFFEF4444),
      severity: 0.92,
      severityColor: Color(0xFFEF4444),
      keywords: ['water', 'pipeline', 'contamination', 'children'],
      summary: '"These indicate a high concentration of concerns regarding pipeline leakage and contamination in the northern ward, impacting schools and residences."',
      score: 89.6,
      scoreColor: Color(0xFFF59E0B),
      topConcern: 'Raised by 131+ parts',
    ),
    (
      id: 'C01',
      name: 'Roads',
      icon: '🛣️',
      badge: 'SCORE: 84',
      badgeColor: Color(0xFF3B82F6),
      severity: 0.84,
      severityColor: Color(0xFF3B82F6),
      keywords: ['road', 'bridge', 'flood', 'potholes'],
      summary: 'Potholes and drainage issues reported across central artery roads.',
      score: 84.0,
      scoreColor: Color(0xFF3B82F6),
      topConcern: '204 Reports',
    ),
    (
      id: 'C03',
      name: 'Education',
      icon: '📚',
      badge: 'SCORE: 82',
      badgeColor: Color(0xFF8B5CF6),
      severity: 0.82,
      severityColor: Color(0xFF8B5CF6),
      keywords: ['school', 'teacher', 'dropout', 'girls'],
      summary: 'School infrastructure upgrades requested for eastern district primary schools.',
      score: 82.0,
      scoreColor: Color(0xFF8B5CF6),
      topConcern: '106 Reports',
    ),
    (
      id: 'C04',
      name: 'Health',
      icon: '🏥',
      badge: 'SCORE: 88',
      badgeColor: Color(0xFF10B981),
      severity: 0.88,
      severityColor: Color(0xFF10B981),
      keywords: ['PHC', 'doctor', 'medicine', 'pregnant'],
      summary: 'Clinic wait times and medical supply shortages in rural zones.',
      score: 88.0,
      scoreColor: Color(0xFF10B981),
      topConcern: '239 Reports',
    ),
    (
      id: 'C05',
      name: 'Electricity',
      icon: '⚡',
      badge: 'SCORE: 71',
      badgeColor: Color(0xFFEAB308),
      severity: 0.71,
      severityColor: Color(0xFFEAB308),
      keywords: ['power cut', 'solar', 'grid', 'irrigation'],
      summary: 'Unscheduled power cuts and grid stability concerns in high-density areas.',
      score: 71.0,
      scoreColor: Color(0xFFEAB308),
      topConcern: '512 Reports',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D18),
      body: Column(children: [
        // ── SCROLLABLE CONTENT ──
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(children: [
              // Expanded cluster (Water)
              _buildExpandedCluster(),
              const SizedBox(height: 24),
              // Other clusters section
              _buildOtherClusters(),
              const SizedBox(height: 20),
              // Re-cluster button
              _buildReClusterButton(),
              const SizedBox(height: 80),
            ]),
          ),
        ),
      ]),
    );
  }

  Widget _buildExpandedCluster() {
    final cluster = _clusterData.firstWhere(
      (c) => c.id == _activeClusterId,
      orElse: () => _clusterData.first,
    );

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF0F0F1E),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF1E1E3A)),
      ),
      child: Column(children: [
        // Top: icon + name + badge
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(cluster.icon, style: const TextStyle(fontSize: 32)),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(cluster.name,
                  style: GoogleFonts.inter(
                    color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800, height: 1.15)),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: cluster.badgeColor.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(color: cluster.badgeColor.withOpacity(0.5)),
                  ),
                  child: Text(cluster.badge,
                    style: GoogleFonts.inter(
                      color: cluster.badgeColor, fontSize: 10, fontWeight: FontWeight.w700,
                      letterSpacing: 0.5)),
                ),
              ])),
            ]),
            const SizedBox(height: 16),
            // Severity bar
            Row(children: [
              Text('Cluster Severity',
                style: GoogleFonts.inter(color: const Color(0xFF8888AA), fontSize: 12)),
              const Spacer(),
              Text('${(cluster.severity * 100).toInt()}%',
                style: GoogleFonts.inter(
                  color: cluster.severityColor, fontSize: 13, fontWeight: FontWeight.w700)),
            ]),
            const SizedBox(height: 6),
            LinearProgressIndicator(
              value: cluster.severity, color: cluster.severityColor,
              backgroundColor: cluster.severityColor.withOpacity(0.15),
              minHeight: 8, borderRadius: BorderRadius.circular(4),
            ),
            const SizedBox(height: 14),
            // Keywords
            Wrap(spacing: 6, runSpacing: 6, children: cluster.keywords.map((kw) =>
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: const Color(0xFF1A1A2E),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFF2A2A4A)),
                ),
                child: Text(kw,
                  style: GoogleFonts.inter(color: const Color(0xFF9999BB), fontSize: 11)),
              )
            ).toList()),
          ]),
        ),
        // Gemini summary box
        Container(
          margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: const Color(0xFF0A0A18),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: const Color(0xFF2A2A4A)),
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              const Icon(Icons.auto_awesome, size: 12, color: Color(0xFF818CF8)),
              const SizedBox(width: 6),
              Text('GEMINI SUMMARY',
                style: GoogleFonts.inter(
                  color: const Color(0xFF818CF8), fontSize: 9,
                  fontWeight: FontWeight.w700, letterSpacing: 1)),
            ]),
            const SizedBox(height: 8),
            Text(cluster.summary,
              style: GoogleFonts.inter(
                color: const Color(0xFFBBBBDD), fontSize: 12,
                fontStyle: FontStyle.italic, height: 1.5)),
          ]),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: Row(children: [
            Expanded(
              child: ElevatedButton(
                onPressed: () => _showDraftResponseDialog(context, cluster),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF5B4FE9),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  elevation: 0,
                ),
                child: Text('Draft\nResponse',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    color: Colors.white, fontSize: 13, fontWeight: FontWeight.w700, height: 1.2)),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: OutlinedButton(
                onPressed: () {
                  String wardId = 'W01';
                  if (cluster.id == 'C02') {
                    wardId = 'W06'; // Water -> Tribal Zone
                  } else if (cluster.id == 'C01') {
                    wardId = 'W07'; // Roads -> Flood Plains
                  } else if (cluster.id == 'C03') {
                    wardId = 'W08'; // Education -> Town Fringe
                  } else if (cluster.id == 'C04') {
                    wardId = 'W02'; // Health -> Peri-Urban North
                  } else if (cluster.id == 'C05') {
                    wardId = 'W04'; // Electricity -> Rural North
                  }
                  context.read<AppState>().selectWardOnMap(wardId);
                },
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  side: const BorderSide(color: Color(0xFF2A2A4A)),
                ),
                child: Text('View Map',
                  style: GoogleFonts.inter(
                    color: const Color(0xFFBBBBDD), fontSize: 13, fontWeight: FontWeight.w600)),
              ),
            ),
          ]),
        ),
        // Priority score
        Container(
          margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: const Color(0xFF0A0A18),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: const Color(0xFF2A2A4A)),
          ),
          child: Column(children: [
            Text('PRIORITY SCORE',
              style: GoogleFonts.inter(
                color: const Color(0xFF8888AA), fontSize: 10,
                fontWeight: FontWeight.w700, letterSpacing: 1)),
            const SizedBox(height: 8),
            RichText(text: TextSpan(children: [
              TextSpan(text: '89.6',
                style: GoogleFonts.inter(
                  color: cluster.scoreColor, fontSize: 42, fontWeight: FontWeight.w800)),
              TextSpan(text: '/100',
                style: GoogleFonts.inter(
                  color: const Color(0xFF8888AA), fontSize: 16)),
            ])),
            const SizedBox(height: 4),
            Text('Top Concern',
              style: GoogleFonts.inter(
                color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600)),
            Text(cluster.topConcern,
              style: GoogleFonts.inter(color: const Color(0xFF8888AA), fontSize: 10)),
          ]),
        ),
      ]),
    );
  }

  Widget _buildOtherClusters() {
    final others = _clusterData.where((c) => c.id != _activeClusterId).toList();
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        const Text('🔎', style: TextStyle(fontSize: 14)),
        const SizedBox(width: 8),
        Text('Other Active Clusters',
          style: GoogleFonts.inter(
            color: Colors.white, fontSize: 15, fontWeight: FontWeight.w700)),
      ]),
      const SizedBox(height: 14),
      ...others.map((cluster) => GestureDetector(
        onTap: () => setState(() => _activeClusterId = cluster.id),
        child: Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: const Color(0xFF0F0F1E),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: _activeClusterId == cluster.id
                  ? cluster.severityColor.withOpacity(0.4)
                  : const Color(0xFF1E1E3A),
            ),
          ),
          child: Row(children: [
            Text(cluster.icon, style: const TextStyle(fontSize: 28)),
            const SizedBox(width: 12),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Text(cluster.name.replaceAll('\n', ''),
                  style: GoogleFonts.inter(
                    color: Colors.white, fontSize: 15, fontWeight: FontWeight.w700)),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: cluster.badgeColor.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(cluster.badge,
                    style: GoogleFonts.inter(
                      color: cluster.badgeColor, fontSize: 9, fontWeight: FontWeight.w700)),
                ),
              ]),
              const SizedBox(height: 4),
              Text(cluster.summary,
                style: GoogleFonts.inter(
                  color: const Color(0xFF8888AA), fontSize: 12, height: 1.4),
                maxLines: 2, overflow: TextOverflow.ellipsis),
              const SizedBox(height: 8),
              Row(children: [
                Text(cluster.topConcern,
                  style: GoogleFonts.inter(
                    color: const Color(0xFF666688), fontSize: 11)),
                const Spacer(),
                const Icon(Icons.chevron_right, color: Color(0xFF444466), size: 18),
              ]),
            ])),
          ]),
        ),
      )),
    ]);
  }

  Widget _buildReClusterButton() {
    return GestureDetector(
      onTap: () async {
        setState(() => _reClusterLoading = true);
        await Future.delayed(const Duration(seconds: 2));
        if (mounted) setState(() => _reClusterLoading = false);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(
          color: const Color(0xFF0F0F1E),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFF1E1E3A)),
        ),
        child: Center(
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            _reClusterLoading
              ? const SizedBox(width: 18, height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2, color: Color(0xFF5B4FE9)))
              : const Icon(Icons.refresh, color: Color(0xFF5B4FE9), size: 20),
            const SizedBox(width: 10),
            Text('Re-cluster with Gemini',
              style: GoogleFonts.inter(
                color: Colors.white, fontSize: 15, fontWeight: FontWeight.w700)),
          ]),
        ),
      ),
    );
  }

  void _showDraftResponseDialog(BuildContext context, dynamic cluster) {
    final cleanName = cluster.name.toString().replaceAll('\n', ' ');
    final responseController = TextEditingController(
      text: "Dear Residents of Bhopal North,\n\n"
            "We have analyzed your reports regarding the $cleanName issues in your area. "
            "Our municipal service team is scheduled to deploy response units to resolve this issue. "
            "We expect improvements within the next 48 hours.\n\n"
            "Sincerely,\n"
            "Office of the MP"
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF131324),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            const Icon(Icons.auto_awesome, color: Color(0xFF818CF8), size: 20),
            const SizedBox(width: 8),
            Text('Gemini Draft Response', style: GoogleFonts.inter(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Drafted response for $cleanName:',
              style: GoogleFonts.inter(color: const Color(0xFF8888AA), fontSize: 12)),
            const SizedBox(height: 12),
            TextField(
              controller: responseController,
              maxLines: 6,
              style: GoogleFonts.inter(color: Colors.white, fontSize: 13),
              decoration: InputDecoration(
                filled: true,
                fillColor: const Color(0xFF0A0E1A),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: Color(0xFF262A37)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: Color(0xFF8083FF)),
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel', style: GoogleFonts.inter(color: const Color(0xFF8888AA))),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF8083FF),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Official alert sent to 1,250 residents in the area!'),
                  backgroundColor: Color(0xFF00A572),
                ),
              );
            },
            child: Text('Send Official Alert', style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

}
