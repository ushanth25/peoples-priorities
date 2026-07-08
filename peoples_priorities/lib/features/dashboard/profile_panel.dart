import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../core/providers/app_state.dart';

class ProfilePanel extends StatelessWidget {
  const ProfilePanel({super.key});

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
              _buildHeroSection(),
              const SizedBox(height: 24),
              _buildStatsGrid(),
              const SizedBox(height: 24),
              _buildResolutionEfficiency(),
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
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('Administrator Profile',
        style: GoogleFonts.inter(
          color: Colors.white, fontSize: 32, fontWeight: FontWeight.w700)),
    ]);
  }

  Widget _buildHeroSection() {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: const Color(0xFF171B28),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFF262A37)),
      ),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Stack(children: [
          Container(
            width: 120, height: 120,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: const Color(0xFF8083FF).withOpacity(0.3), width: 2),
              image: const DecorationImage(
                image: NetworkImage('https://api.dicebear.com/8.x/avataaars/png?seed=mp'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Positioned(
            bottom: -2, right: -2,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: const BoxDecoration(color: Color(0xFF00A572), shape: BoxShape.circle),
              child: const Icon(Icons.verified, color: Colors.white, size: 14),
            ),
          ),
        ]),
        const SizedBox(width: 32),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Text('Vikram Sethi',
                style: GoogleFonts.inter(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w800)),
              const SizedBox(width: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                decoration: BoxDecoration(
                  color: const Color(0xFF8083FF).withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFF8083FF).withOpacity(0.3)),
                ),
                child: Row(children: [
                  const Icon(Icons.shield, size: 12, color: Color(0xFFC0C1FF)),
                  const SizedBox(width: 4),
                  Text('Verified Official',
                    style: GoogleFonts.inter(color: const Color(0xFFC0C1FF), fontSize: 10, fontWeight: FontWeight.w600)),
                ]),
              ),
            ]),
            const SizedBox(height: 6),
            Text('District Administrator',
              style: GoogleFonts.inter(color: const Color(0xFF8083FF), fontSize: 16, fontWeight: FontWeight.w600)),
            const SizedBox(height: 12),
            Text(
              'Responsible for strategic governance, cluster management, and priority grievance resolution across the Central District. Overseeing 42 active clusters with a focus on infrastructure and public welfare.',
              style: GoogleFonts.inter(color: const Color(0xFFC7C4D7), fontSize: 14, height: 1.5),
            ),
            const SizedBox(height: 20),
            Row(children: [
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.edit, size: 14, color: Colors.white),
                label: Text('Edit Profile', style: GoogleFonts.inter(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF8083FF),
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
              ),
              const SizedBox(width: 12),
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.share, size: 14, color: Colors.white),
                label: Text('Export Credentials', style: GoogleFonts.inter(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700)),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0xFF262A37)),
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
              ),
            ]),
          ]),
        ),
      ]),
    );
  }

  Widget _buildStatsGrid() {
    final stats = [
      ('Duty Status', 'Active', Icons.radio_button_checked, const Color(0xFF10B981)),
      ('Last Login', '14 mins ago', Icons.history, const Color(0xFF8083FF)),
      ('Security Level', 'Level 4', Icons.lock, const Color(0xFFFFB783)),
    ];

    return Row(children: stats.map((s) {
      return Expanded(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xFF171B28),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFF262A37)),
          ),
          child: Row(children: [
            Container(
              width: 40, height: 40,
              decoration: BoxDecoration(
                color: s.$4.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(s.$3, color: s.$4, size: 20),
            ),
            const SizedBox(width: 16),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(s.$1, style: GoogleFonts.inter(color: const Color(0xFF908FA0), fontSize: 11)),
              const SizedBox(height: 4),
              Text(s.$2, style: GoogleFonts.inter(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w700)),
            ]),
          ]),
        ),
      );
    }).toList());
  }

  Widget _buildResolutionEfficiency() {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: const Color(0xFF171B28),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFF262A37)),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          const Icon(Icons.speed, color: Color(0xFF8083FF), size: 22),
          const SizedBox(width: 8),
          Text('Resolution Efficiency', style: GoogleFonts.inter(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700)),
        ]),
        const SizedBox(height: 24),
        Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
          _gaugeIndicator(title: 'Grievance Solve Rate', value: '94.2%', color: const Color(0xFF10B981)),
          _gaugeIndicator(title: 'Average Response Time', value: '2.4 hrs', color: const Color(0xFF8083FF)),
        ]),
      ]),
    );
  }

  Widget _gaugeIndicator({required String title, required String value, required Color color}) {
    return Column(children: [
      Text(title, style: GoogleFonts.inter(color: const Color(0xFF908FA0), fontSize: 12)),
      const SizedBox(height: 8),
      Text(value, style: GoogleFonts.inter(color: color, fontSize: 28, fontWeight: FontWeight.w800)),
    ]);
  }
}
