import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../core/providers/app_state.dart';

class NotificationsPanel extends StatelessWidget {
  const NotificationsPanel({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final showAdminShell = state.isAdmin;

    Widget mainContent = Column(children: [
      if (showAdminShell) _buildTopBar(context),
      Expanded(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              const SizedBox(height: 32),
              _buildCriticalAlerts(context),
              const SizedBox(height: 32),
              _buildSystemUpdates(context),
              const SizedBox(height: 32),
              _buildActionRequired(context),
            ],
          ),
        ),
      ),
    ]);

    if (showAdminShell) {
      return Container(
        color: const Color(0xFF0F131F),
        child: Row(children: [
          _buildSidebar(context),
          Expanded(child: mainContent),
        ]),
      );
    } else {
      return Container(
        color: const Color(0xFF0F131F),
        child: mainContent,
      );
    }
  }

  Widget _buildSidebar(BuildContext context) {
    return Container(
      width: 240,
      decoration: const BoxDecoration(
        color: Color(0xFF0A0E1A),
        border: Border(right: BorderSide(color: Color(0xFF1E1E30))),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Padding(
          padding: const EdgeInsets.all(24),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Command Centre',
              style: GoogleFonts.inter(
                color: Colors.white, fontSize: 16, fontWeight: FontWeight.w800)),
            Text('Admin Terminal',
              style: GoogleFonts.inter(
                color: const Color(0xFF8888AA), fontSize: 12)),
          ]),
        ),
        const Spacer(),
        Padding(
          padding: const EdgeInsets.all(24),
          child: Row(children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: const Color(0xFF1E1E3F),
              child: ClipOval(child: Image.network(
                'https://api.dicebear.com/8.x/avataaars/png?seed=mp',
                errorBuilder: (_, __, ___) =>
                  const Icon(Icons.person, color: Colors.white, size: 16),
              )),
            ),
            const SizedBox(width: 10),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Admin-01',
                style: GoogleFonts.inter(
                  color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
              Text('SECURE SESSION',
                style: GoogleFonts.inter(
                  color: const Color(0xFF818CF8), fontSize: 10, fontWeight: FontWeight.w700)),
            ]),
          ]),
        ),
      ]),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 40),
      decoration: const BoxDecoration(
        color: Color(0xFF0F131F),
        border: Border(bottom: BorderSide(color: Color(0xFF1E1E30))),
      ),
      child: Row(children: [
        Text("People's Priorities",
          style: GoogleFonts.inter(
            color: const Color(0xFFC0C1FF), fontSize: 16, fontWeight: FontWeight.w800)),
        const Spacer(),
      ]),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Notification Centre',
            style: GoogleFonts.inter(
              color: Colors.white, fontSize: 32, fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          Row(children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFF8083FF).withOpacity(0.15),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFF8083FF).withOpacity(0.3)),
              ),
              child: Text('12 New Alerts',
                style: GoogleFonts.inter(color: const Color(0xFFC0C1FF), fontSize: 11, fontWeight: FontWeight.w600)),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFF262A37),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text('4 System Updates',
                style: GoogleFonts.inter(color: const Color(0xFFC7C4D7), fontSize: 11)),
            ),
          ]),
        ]),
        ElevatedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.done_all, size: 16, color: Colors.white),
          label: Text('Mark all as read',
            style: GoogleFonts.inter(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF262A37),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
      ],
    );
  }

  Widget _buildCriticalAlerts(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(children: [
          Container(width: 8, height: 8, decoration: const BoxDecoration(color: Color(0xFFFFB4AB), shape: BoxShape.circle)),
          const SizedBox(width: 8),
          Text('CRITICAL ALERTS',
            style: GoogleFonts.inter(color: const Color(0xFFFFB4AB), fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1.5)),
        ]),
        const SizedBox(height: 16),
        _notificationItem(
          icon: Icons.water_drop,
          title: 'Major Water Disruption: Ward 12',
          desc: 'A main pipeline burst has been reported by 45+ citizens in the last 15 minutes. Emergency repair units require deployment authorization.',
          time: '2 mins ago',
          borderColor: const Color(0xFFFFB4AB),
          actions: [
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Emergency repair units deployed to Ward 12! Deployment ID: DEPLOY-W12-094.'),
                    backgroundColor: Color(0xFF00A572),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFFFB4AB), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
              child: Text('Deploy Units', style: GoogleFonts.inter(color: const Color(0xFF690005), fontSize: 11, fontWeight: FontWeight.w700)),
            ),
            const SizedBox(width: 8),
            OutlinedButton(
              onPressed: () {
                context.read<AppState>().setPortal(1);
              },
              style: OutlinedButton.styleFrom(side: const BorderSide(color: Color(0xFF262A37)), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
              child: Text('View Map', style: GoogleFonts.inter(color: Colors.white, fontSize: 11)),
            ),
          ],
        ),
        const SizedBox(height: 12),
        _notificationItem(
          icon: Icons.bolt,
          title: 'Grid Overload Warning: North District',
          desc: 'Real-time telemetry indicates power consumption exceeded safety threshold by 18%. Immediate load shedding protocols suggested.',
          time: '14 mins ago',
          borderColor: const Color(0xFFFFB4AB),
        ),
      ],
    );
  }

  Widget _buildSystemUpdates(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(children: [
          Container(width: 8, height: 8, decoration: const BoxDecoration(color: Color(0xFF4EDEA3), shape: BoxShape.circle)),
          const SizedBox(width: 8),
          Text('SYSTEM UPDATES',
            style: GoogleFonts.inter(color: const Color(0xFF4EDEA3), fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1.5)),
        ]),
        const SizedBox(height: 16),
        _notificationItem(
          icon: Icons.auto_awesome,
          title: 'Gemini Re-clustering Complete',
          desc: '4,200 new grievance reports have been processed. 12 new high-impact clusters identified in "Public Sanitation".',
          time: '1 hour ago',
          borderColor: const Color(0xFF4EDEA3),
          progress: 1.0,
        ),
      ],
    );
  }

  Widget _buildActionRequired(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(children: [
          Container(width: 8, height: 8, decoration: const BoxDecoration(color: Color(0xFFFFB783), shape: BoxShape.circle)),
          const SizedBox(width: 8),
          Text('ACTION REQUIRED',
            style: GoogleFonts.inter(color: const Color(0xFFFFB783), fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1.5)),
        ]),
        const SizedBox(height: 16),
        _notificationItem(
          icon: Icons.assignment_turned_in,
          title: 'Budget Approval: Road Reconstruction',
          desc: 'Project ID #GR-449 (South Bypass) is awaiting final sign-off to release initial funding phase. Local contractor verified.',
          time: '3 hours ago',
          borderColor: const Color(0xFFFFB783),
          actions: [
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Project #GR-449 (South Bypass) has been approved! Funding Phase 1 released.'),
                    backgroundColor: Color(0xFF00A572),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF8083FF), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
              child: Text('Approve Project', style: GoogleFonts.inter(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700)),
            ),
            const SizedBox(width: 8),
            OutlinedButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    backgroundColor: const Color(0xFF131324),
                    title: Text('Project Details: #GR-449', style: GoogleFonts.inter(color: Colors.white)),
                    content: Text(
                      'Road Reconstruction (South Bypass)\n\n'
                      '• Total Budget: ₹4,50,00,000\n'
                      '• Phase 1 Allocation: ₹1,50,00,000\n'
                      '• Scope: Relaying 4.2km road, installing drains.\n'
                      '• Status: Awaiting release of Phase 1.',
                      style: GoogleFonts.inter(color: const Color(0xFFBBBBDD), height: 1.5),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text('Close', style: GoogleFonts.inter(color: const Color(0xFF8888AA))),
                      ),
                    ],
                  ),
                );
              },
              style: OutlinedButton.styleFrom(side: const BorderSide(color: Color(0xFF262A37)), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
              child: Text('Details', style: GoogleFonts.inter(color: Colors.white, fontSize: 11)),
            ),
          ],
        ),
      ],
    );
  }

  Widget _notificationItem({
    required IconData icon,
    required String title,
    required String desc,
    required String time,
    required Color borderColor,
    List<Widget>? actions,
    double? progress,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF171B28),
        borderRadius: BorderRadius.circular(16),
        border: Border(
          left: BorderSide(color: borderColor, width: 4),
          top: const BorderSide(color: Color(0xFF262A37)),
          right: const BorderSide(color: Color(0xFF262A37)),
          bottom: const BorderSide(color: Color(0xFF262A37)),
        ),
      ),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(
          width: 48, height: 48,
          decoration: BoxDecoration(
            color: borderColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: borderColor, size: 24),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Text(title, style: GoogleFonts.inter(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w700)),
              Text(time, style: GoogleFonts.inter(color: const Color(0xFF908FA0), fontSize: 11)),
            ]),
            const SizedBox(height: 6),
            Text(desc, style: GoogleFonts.inter(color: const Color(0xFFC7C4D7), fontSize: 13, height: 1.5)),
            if (progress != null) ...[
              const SizedBox(height: 12),
              LinearProgressIndicator(
                value: progress,
                backgroundColor: const Color(0xFF262A37),
                color: borderColor,
                minHeight: 4,
                borderRadius: BorderRadius.circular(2),
              ),
            ],
            if (actions != null) ...[
              const SizedBox(height: 16),
              Row(children: actions),
            ],
          ]),
        ),
      ]),
    );
  }
}
