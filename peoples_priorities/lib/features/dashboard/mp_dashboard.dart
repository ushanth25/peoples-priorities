// lib/features/dashboard/mp_dashboard.dart
// Pixel-matched to Stitch design: MP Command Centre with Google Maps + Priority List

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../core/theme/app_theme.dart';
import '../../core/providers/app_state.dart';
import '../../core/data/mock_repository.dart';
import '../../core/models/models.dart';
import '../../core/services/report_service.dart';
import '../clusters/clusters_panel.dart';
import '../priority/priority_panel.dart';
import '../projects/projects_panel.dart';

class MpDashboard extends StatefulWidget {
  const MpDashboard({super.key});
  @override
  State<MpDashboard> createState() => _MpDashboardState();
}

class _MpDashboardState extends State<MpDashboard> {
  GoogleMapController? _mapController;
  Set<Marker> _markers = {};
  String? _selectedClusterPopup;

  // Priya Nagar center (MP region)
  static const LatLng _center = LatLng(23.265, 77.395);

  @override
  void initState() {
    super.initState();
    _buildMarkers();
  }

  void _buildMarkers() {
    final markers = <Marker>{};
    for (final ward in MockRepository.wards) {
      // Calculate priority color
      final infraGap = ward.infraGapScore;
      final color = infraGap > 0.6
          ? BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed)
          : infraGap > 0.35
              ? BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueOrange)
              : BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen);

      markers.add(Marker(
        markerId: MarkerId(ward.id),
        position: LatLng(ward.lat, ward.lng),
        icon: color,
        infoWindow: InfoWindow(
          title: ward.name,
          snippet: 'BPL: ${(ward.bplPct * 100).toStringAsFixed(0)}% | Issues: ${ward.keyIssues.first}',
        ),
        onTap: () => setState(() => _selectedClusterPopup = ward.id),
      ));
    }
    // Add tribal zone hotspot marker
    markers.add(Marker(
      markerId: const MarkerId('hotspot'),
      position: const LatLng(23.252, 77.381),
      icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
      infoWindow: const InfoWindow(title: '🔴 HOTSPOT: TRIBAL ZONE'),
      onTap: () => setState(() => _selectedClusterPopup = 'W06'),
    ));
    setState(() => _markers = markers);
  }

  void _checkAndPanToSelectedWard(AppState state) {
    if (state.selectedWardId != null && _mapController != null) {
      final wardId = state.selectedWardId;
      final ward = MockRepository.wards.firstWhere(
        (w) => w.id == wardId,
        orElse: () => MockRepository.wards.first,
      );
      _mapController!.animateCamera(
        CameraUpdate.newLatLngZoom(LatLng(ward.lat, ward.lng), 12.5),
      );
      setState(() {
        _selectedClusterPopup = ward.id;
      });
      state.clearSelectedWard();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();

    return Scaffold(
      backgroundColor: const Color(0xFF0F1117),
      body: Row(children: [
        // ── LEFT SIDEBAR ──
        _buildSidebar(context),
        // ── MAIN CONTENT ──
        Expanded(
          child: Column(children: [
            _buildTopBar(state),
            _buildStatsStrip(state),
            Expanded(child: _buildMainContent(state)),
          ]),
        ),
      ]),
    );
  }

  Widget _buildSidebar(BuildContext context) {
    final state = context.watch<AppState>();
    final activeSection = state.activeDashboardSection;
    final navItems = [
      ('map', Icons.map_outlined, 'Map'),
      ('clusters', Icons.hub_outlined, 'Clusters'),
      ('priority', Icons.leaderboard_outlined, 'Priority'),
      ('projects', Icons.compare_arrows, 'Projects'),
    ];

    return Container(
      width: 200,
      decoration: const BoxDecoration(
        color: Color(0xFF0A0A14),
        border: Border(right: BorderSide(color: Color(0xFF1E1E30))),
      ),
      child: Column(children: [
        // Brand
        Container(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Command Centre',
              style: GoogleFonts.inter(
                color: Colors.white, fontSize: 15, fontWeight: FontWeight.w800)),
            const SizedBox(height: 4),
            Text('Madhya Pradesh',
              style: GoogleFonts.inter(
                color: const Color(0xFF8888AA), fontSize: 12)),
          ]),
        ),
        const Divider(color: Color(0xFF1E1E30), height: 1),
        const SizedBox(height: 12),
        // Nav items
        ...navItems.map((item) {
          final isActive = activeSection == item.$1;
          return GestureDetector(
            onTap: () => state.setActiveDashboardSection(item.$1),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: isActive ? const Color(0xFF1A1A3E) : Colors.transparent,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: isActive ? const Color(0xFF5B4FE9).withOpacity(0.4) : Colors.transparent,
                ),
              ),
              child: Row(children: [
                Icon(item.$2, size: 18,
                  color: isActive ? const Color(0xFF818CF8) : const Color(0xFF555577)),
                const SizedBox(width: 10),
                Text(item.$3,
                  style: GoogleFonts.inter(
                    color: isActive ? Colors.white : const Color(0xFF666688),
                    fontSize: 13, fontWeight: isActive ? FontWeight.w600 : FontWeight.w400)),
              ]),
            ),
          );
        }),
        const Spacer(),
        const Divider(color: Color(0xFF1E1E30), height: 1),
        // Admin panel
        GestureDetector(
          onTap: () => state.setPortal(5),
          child: Container(
            padding: const EdgeInsets.all(16),
            child: Row(children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: const Color(0xFF1E1E3E),
                child: ClipOval(child: Image.network(
                  'https://api.dicebear.com/8.x/avataaars/png?seed=mp',
                  errorBuilder: (_, __, ___) =>
                    const Icon(Icons.person, color: Colors.white, size: 16),
                )),
              ),
              const SizedBox(width: 10),
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Admin Panel',
                  style: GoogleFonts.inter(
                    color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
                Text('Systems Head',
                  style: GoogleFonts.inter(
                    color: const Color(0xFF8888AA), fontSize: 11)),
              ]),
            ]),
          ),
        ),
      ]),
    );
  }

  Widget _buildTopBar(AppState state) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: const BoxDecoration(
        color: Color(0xFF0F1117),
        border: Border(bottom: BorderSide(color: Color(0xFF1E1E30))),
      ),
      child: Row(children: [
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('MP Command Centre',
            style: GoogleFonts.inter(
              color: Colors.white, fontSize: 18, fontWeight: FontWeight.w800)),
          Row(children: [
            Text('Analytics', style: GoogleFonts.inter(color: const Color(0xFF8888AA), fontSize: 12)),
            const Icon(Icons.chevron_right, size: 14, color: Color(0xFF555577)),
            Text('Real-time Geographic Overview',
              style: GoogleFonts.inter(color: const Color(0xFF8888AA), fontSize: 12)),
          ]),
        ]),
        const Spacer(),
        IconButton(
          onPressed: () => state.setPortal(3),
          icon: const Icon(Icons.notifications_outlined, color: Color(0xFF888899), size: 22),
        ),
        IconButton(
          onPressed: () => state.setPortal(4),
          icon: const Icon(Icons.settings_outlined, color: Color(0xFF888899), size: 22),
        ),
      ]),
    );
  }

  Widget _buildStatsStrip(AppState state) {
    final stats = [
      ('Submissions', '35', '+12.4%', true, const Color(0xFF3B82F6)),
      ('AI Clusters', '5', 'Active', false, const Color(0xFF8B5CF6)),
      ('Actions', '8', 'Pending', false, const Color(0xFFF59E0B)),
      ('Top Score', '91.4', '↗', false, const Color(0xFF10B981)),
    ];
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      color: const Color(0xFF0F1117),
      child: Row(children: stats.map((s) {
        return Expanded(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 4),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: const Color(0xFF0A0A14),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFF1E1E30)),
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(s.$1, style: GoogleFonts.inter(
                color: const Color(0xFF8888AA), fontSize: 11, fontWeight: FontWeight.w500)),
              const SizedBox(height: 6),
              Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
                Text(s.$2, style: GoogleFonts.inter(
                  color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800)),
                const SizedBox(width: 6),
                Padding(
                  padding: const EdgeInsets.only(bottom: 3),
                  child: Text(s.$3, style: GoogleFonts.inter(
                    color: s.$5, fontSize: 11, fontWeight: FontWeight.w600)),
                ),
              ]),
            ]),
          ),
        );
      }).toList()),
    );
  }

  Widget _buildMainContent(AppState state) {
    switch (state.activeDashboardSection) {
      case 'clusters': return const ClustersPanel();
      case 'priority': return const PriorityPanel();
      case 'projects': return const ProjectsPanel();
      default: return _buildMapView(state);
    }
  }

  Widget _buildMapView(AppState state) {
    if (state.selectedWardId != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _checkAndPanToSelectedWard(state);
      });
    }
    return Row(children: [
      // Map
      Expanded(
        child: Stack(children: [
          GoogleMap(
            initialCameraPosition: const CameraPosition(target: _center, zoom: 10.5),
            onMapCreated: (c) => _mapController = c,
            markers: _markers,
            mapType: MapType.normal,
            myLocationButtonEnabled: false,
            zoomControlsEnabled: true,
            style: _mapStyle,
          ),
          // Cluster popup (when marker tapped)
          if (_selectedClusterPopup != null)
            _buildClusterPopup(_selectedClusterPopup!),
          // Hotspot label
          Positioned(
            bottom: 100, left: 120,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFFEF4444),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text('HOTSPOT: TRIBAL ZONE',
                style: GoogleFonts.inter(
                  color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700)),
            ),
          ),
          // Bottom bar
          Positioned(
            bottom: 0, left: 0, right: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              color: const Color(0xFF0A0A14).withOpacity(0.95),
              child: Row(children: [
                Row(children: [
                  PulsingDot(color: const Color(0xFF10B981), size: 8),
                  const SizedBox(width: 8),
                  Text('Live Demo Mode',
                    style: GoogleFonts.inter(color: const Color(0xFF10B981), fontSize: 12)),
                ]),
                const Spacer(),
                Text('© 2024 Madhya Pradesh Governance',
                  style: GoogleFonts.inter(color: const Color(0xFF555577), fontSize: 11)),
                const Spacer(),
                ElevatedButton.icon(
                  onPressed: () {
                    ReportService.generateAndPrintReport(
                      constituency: 'Priya Nagar Constituency',
                      submissions: state.submissions,
                      clusters: state.clusters,
                    );
                  },
                  icon: const Icon(Icons.description_outlined, size: 14),
                  label: const Text('Generate Report', style: TextStyle(fontSize: 12)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF5B4FE9),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    minimumSize: Size.zero,
                  ),
                ),
              ]),
            ),
          ),
        ]),
      ),
      // Right: Priority List
      _buildPriorityList(state),
    ]);
  }

  Widget _buildClusterPopup(String wardId) {
    final ward = MockRepository.wardById(wardId);
    final topCluster = MockRepository.clusters.isNotEmpty ? MockRepository.clusters.first : null;

    return Positioned(
      top: 60, left: 80,
      child: Material(
        color: Colors.transparent,
        child: Container(
          width: 260,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF0F1117),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFF2A2A4E)),
            boxShadow: [BoxShadow(
              color: Colors.black.withOpacity(0.5), blurRadius: 20,
            )],
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Text('Cluster 04: Central Hub',
                style: GoogleFonts.inter(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w700)),
              const Spacer(),
              GestureDetector(
                onTap: () => setState(() => _selectedClusterPopup = null),
                child: const Icon(Icons.close, size: 16, color: Color(0xFF888899)),
              ),
            ]),
            Text('Sector 12, Ward 09',
              style: GoogleFonts.inter(color: const Color(0xFF8888AA), fontSize: 11)),
            const SizedBox(height: 12),
            _clusterMetricRow('Health Outreach', 0.88, const Color(0xFF3B82F6)),
            const SizedBox(height: 8),
            Row(children: [
              Text('Infra Requests', style: GoogleFonts.inter(color: const Color(0xFF8888AA), fontSize: 12)),
              const Spacer(),
              Text('12 active', style: GoogleFonts.inter(color: const Color(0xFFF59E0B), fontSize: 12, fontWeight: FontWeight.w600)),
            ]),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF5B4FE9),
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: Text('View Full Analysis',
                  style: GoogleFonts.inter(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
              ),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _clusterMetricRow(String label, double value, Color color) {
    return Column(children: [
      Row(children: [
        Text(label, style: GoogleFonts.inter(color: const Color(0xFF8888AA), fontSize: 12)),
        const Spacer(),
        Text('${(value * 100).toInt()}%',
          style: GoogleFonts.inter(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
      ]),
      const SizedBox(height: 4),
      LinearProgressIndicator(
        value: value, color: color,
        backgroundColor: color.withOpacity(0.2),
        minHeight: 6,
        borderRadius: BorderRadius.circular(3),
      ),
    ]);
  }

  Widget _buildPriorityList(AppState state) {
    final items = [
      ('Jhabua District\nInfrastructure', 'Urgent', 94.2, const Color(0xFFEF4444), const Color(0xFF3B82F6), ['Details', 'Action']),
      ('Health Outreach\nCamps', 'Ongoing', 78.5, const Color(0xFF10B981), const Color(0xFF3B82F6), ['Details', 'Report']),
      ('Road Connectivity\nProject', 'Scheduled', 62.1, const Color(0xFFF59E0B), const Color(0xFFF59E0B), ['Details', 'Defer']),
      ('Rural\nElectrification', 'Verified', 88.9, const Color(0xFF10B981), const Color(0xFF10B981), ['Details', 'Action']),
    ];

    final badgeColors = {
      'Urgent': const Color(0xFFEF4444),
      'Ongoing': const Color(0xFF10B981),
      'Scheduled': const Color(0xFFF59E0B),
      'Verified': const Color(0xFF3B82F6),
    };

    return Container(
      width: 260,
      decoration: const BoxDecoration(
        color: Color(0xFF0A0A14),
        border: Border(left: BorderSide(color: Color(0xFF1E1E30))),
      ),
      child: Column(children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Row(children: [
            Text('Priority List',
              style: GoogleFonts.inter(
                color: Colors.white, fontSize: 15, fontWeight: FontWeight.w700)),
            const Spacer(),
            const Icon(Icons.filter_list, color: Color(0xFF8888AA), size: 18),
          ]),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            itemCount: items.length,
            itemBuilder: (context, i) {
              final item = items[i];
              final badgeColor = badgeColors[item.$2] ?? const Color(0xFF3B82F6);
              return Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFF0F1117),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFF1E1E30)),
                ),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    Expanded(
                      child: Text(item.$1,
                        style: GoogleFonts.inter(
                          color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600,
                          height: 1.3)),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: badgeColor.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: badgeColor.withOpacity(0.4)),
                      ),
                      child: Text(item.$2,
                        style: GoogleFonts.inter(
                          color: badgeColor, fontSize: 10, fontWeight: FontWeight.w600)),
                    ),
                  ]),
                  const SizedBox(height: 10),
                  LinearProgressIndicator(
                    value: item.$3 / 100, color: item.$5,
                    backgroundColor: item.$5.withOpacity(0.15),
                    minHeight: 6, borderRadius: BorderRadius.circular(3),
                  ),
                  const SizedBox(height: 6),
                  Row(children: [
                    Text(item.$3.toStringAsFixed(1),
                      style: GoogleFonts.inter(
                        color: item.$4, fontSize: 13, fontWeight: FontWeight.w700)),
                  ]),
                ]),
              );
            },
          ),
        ),
      ]),
    );
  }
}

// Dark Google Maps style JSON
const String _mapStyle = '''
[
  {"elementType": "geometry", "stylers": [{"color": "#1a1a2e"}]},
  {"elementType": "labels.text.fill", "stylers": [{"color": "#a0a0c0"}]},
  {"elementType": "labels.text.stroke", "stylers": [{"color": "#0a0a18"}]},
  {"featureType": "road", "elementType": "geometry", "stylers": [{"color": "#2a2a4a"}]},
  {"featureType": "water", "elementType": "geometry", "stylers": [{"color": "#0d1528"}]},
  {"featureType": "poi", "elementType": "geometry", "stylers": [{"color": "#1a1a2e"}]},
  {"featureType": "administrative", "elementType": "geometry.stroke", "stylers": [{"color": "#4040a0"}]},
  {"featureType": "landscape", "elementType": "geometry", "stylers": [{"color": "#111128"}]}
]
''';
