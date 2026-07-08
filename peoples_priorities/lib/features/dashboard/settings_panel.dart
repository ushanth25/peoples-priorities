import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_theme.dart';

class SettingsPanel extends StatefulWidget {
  const SettingsPanel({super.key});

  @override
  State<SettingsPanel> createState() => _SettingsPanelState();
}

class _SettingsPanelState extends State<SettingsPanel> {
  String _activeTab = 'profile'; // profile, system, regional, security
  String _selectedModel = 'Gemini 1.5 Pro (Analytical)';
  String _selectedSync = 'Real-time';

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF0F131F),
      child: Row(children: [
        // Sidebar Navigation
        _buildSidebar(context),
        // Main Content
        Expanded(
          child: Column(children: [
            _buildTopBar(context),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(40),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeader(),
                    const SizedBox(height: 32),
                    Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      // Left Tabs Column
                      _buildLeftTabs(),
                      const SizedBox(width: 32),
                      // Right Content Panels
                      Expanded(
                        child: Column(children: [
                          if (_activeTab == 'profile') _buildProfileSection(),
                          if (_activeTab == 'system') _buildSystemSection(),
                          if (_activeTab == 'regional') _buildRegionalSection(),
                          if (_activeTab == 'security') _buildSecuritySection(),
                        ]),
                      ),
                    ]),
                  ],
                ),
              ),
            ),
          ]),
        ),
      ]),
    );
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
      Text('Admin Settings',
        style: GoogleFonts.inter(
          color: Colors.white, fontSize: 32, fontWeight: FontWeight.w700)),
      const SizedBox(height: 8),
      Text('Configure system parameters, regional governance filters, and account security.',
        style: GoogleFonts.inter(color: const Color(0xFF908FA0), fontSize: 14)),
    ]);
  }

  Widget _buildLeftTabs() {
    final tabs = [
      ('profile', Icons.person, 'Profile & Account'),
      ('system', Icons.settings_input_component, 'System Configuration'),
      ('regional', Icons.filter_alt, 'Regional Filters'),
      ('security', Icons.security, 'Security'),
    ];

    return SizedBox(
      width: 220,
      child: Column(children: tabs.map((t) {
        final isActive = _activeTab == t.$1;
        return Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: InkWell(
            onTap: () => setState(() => _activeTab = t.$1),
            borderRadius: BorderRadius.circular(8),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: isActive ? const Color(0xFF8083FF).withOpacity(0.1) : Colors.transparent,
                borderRadius: BorderRadius.circular(8),
                border: Border(
                  right: BorderSide(color: isActive ? const Color(0xFF8083FF) : Colors.transparent, width: 4),
                ),
              ),
              child: Row(children: [
                Icon(t.$2, size: 18, color: isActive ? const Color(0xFF8083FF) : const Color(0xFF908FA0)),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(t.$3,
                    style: GoogleFonts.inter(
                      color: isActive ? Colors.white : const Color(0xFF908FA0),
                      fontSize: 13, fontWeight: isActive ? FontWeight.w600 : FontWeight.w500)),
                ),
              ]),
            ),
          ),
        );
      }).toList()),
    );
  }

  Widget _buildProfileSection() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF171B28),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF262A37)),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          const Icon(Icons.account_circle, color: Color(0xFF8083FF), size: 22),
          const SizedBox(width: 8),
          Text('Profile & Account', style: GoogleFonts.inter(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700)),
        ]),
        const SizedBox(height: 24),
        Row(children: [
          Stack(children: [
            Container(
              width: 80, height: 80,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFF8083FF).withOpacity(0.3), width: 2),
                image: const DecorationImage(
                  image: NetworkImage('https://api.dicebear.com/8.x/avataaars/png?seed=mp'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Positioned(
              bottom: -4, right: -4,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(color: Color(0xFF8083FF), shape: BoxShape.circle),
                child: const Icon(Icons.edit, color: Colors.white, size: 12),
              ),
            ),
          ]),
          const SizedBox(width: 24),
          Expanded(
            child: Column(children: [
              _inputField(label: 'Full Name', initialVal: 'Vikram Sethi'),
              const SizedBox(height: 16),
              _inputField(label: 'Role', initialVal: 'District Administrator', readOnly: true),
            ]),
          ),
        ]),
      ]),
    );
  }

  Widget _buildSystemSection() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF171B28),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF262A37)),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          const Icon(Icons.memory, color: Color(0xFF8083FF), size: 22),
          const SizedBox(width: 8),
          Text('System Configuration', style: GoogleFonts.inter(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700)),
        ]),
        const SizedBox(height: 24),
        Text('AI MODEL SELECTION (GEMINI)', style: GoogleFonts.inter(color: const Color(0xFF908FA0), fontSize: 10, fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: const Color(0xFF0F131F),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: const Color(0xFF262A37)),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: _selectedModel,
              dropdownColor: const Color(0xFF171B28),
              style: const TextStyle(color: Colors.white, fontSize: 14),
              icon: const Icon(Icons.expand_more, color: Colors.white),
              isExpanded: true,
              onChanged: (val) => setState(() => _selectedModel = val!),
              items: [
                'Gemini 1.5 Pro (Analytical)',
                'Gemini 1.5 Flash (Performance)',
                'Gemini Ultra (High-Depth)',
              ].map((m) => DropdownMenuItem(value: m, child: Text(m))).toList(),
            ),
          ),
        ),
        const SizedBox(height: 24),
        Text('DATA SYNC FREQUENCY', style: GoogleFonts.inter(color: const Color(0xFF908FA0), fontSize: 10, fontWeight: FontWeight.w700)),
        const SizedBox(height: 12),
        Row(children: ['Real-time', '15m', '1h', 'Daily'].map((s) {
          final isAct = _selectedSync == s;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: InkWell(
              onTap: () => setState(() => _selectedSync = s),
              borderRadius: BorderRadius.circular(20),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: isAct ? const Color(0xFF8083FF) : Colors.transparent,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: isAct ? const Color(0xFF8083FF) : const Color(0xFF262A37)),
                ),
                child: Text(s, style: GoogleFonts.inter(color: isAct ? Colors.white : const Color(0xFF908FA0), fontSize: 11, fontWeight: FontWeight.w600)),
              ),
            ),
          );
        }).toList()),
      ]),
    );
  }

  Widget _buildRegionalSection() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF171B28),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF262A37)),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          const Icon(Icons.location_on, color: Color(0xFF8083FF), size: 22),
          const SizedBox(width: 8),
          Text('Regional Filters', style: GoogleFonts.inter(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700)),
        ]),
        const SizedBox(height: 16),
        Text('Configure which electoral wards are active in real-time calculations. Region scope: Bhopal North.',
          style: GoogleFonts.inter(color: const Color(0xFF908FA0), fontSize: 13, height: 1.5)),
      ]),
    );
  }

  Widget _buildSecuritySection() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF171B28),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF262A37)),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          const Icon(Icons.security, color: Color(0xFF8083FF), size: 22),
          const SizedBox(width: 8),
          Text('Security Parameters', style: GoogleFonts.inter(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700)),
        ]),
        const SizedBox(height: 16),
        Text('Authentication Level: 4. Encrypted session keys expire every 24 hours.',
          style: GoogleFonts.inter(color: const Color(0xFF908FA0), fontSize: 13, height: 1.5)),
      ]),
    );
  }

  Widget _inputField({required String label, required String initialVal, bool readOnly = false}) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label.toUpperCase(), style: GoogleFonts.inter(color: const Color(0xFF908FA0), fontSize: 10, fontWeight: FontWeight.w700)),
      const SizedBox(height: 6),
      TextFormField(
        initialValue: initialVal,
        readOnly: readOnly,
        style: const TextStyle(color: Colors.white, fontSize: 14),
        decoration: InputDecoration(
          filled: true,
          fillColor: readOnly ? const Color(0xFF0F131F).withOpacity(0.5) : const Color(0xFF0F131F),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Color(0xFF262A37)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Color(0xFF8083FF)),
          ),
        ),
      ),
    ]);
  }
}
