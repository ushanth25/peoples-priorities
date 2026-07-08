// lib/features/shell/app_shell.dart
// The main shell: sidebar nav + portal switcher + GCP console panel

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_theme.dart';
import '../../core/providers/app_state.dart';
import '../../core/services/i18n_service.dart';
import '../citizen/citizen_portal.dart';
import '../dashboard/mp_dashboard.dart';
import '../gcp/gcp_console.dart';
import '../dashboard/notifications_panel.dart';
import '../dashboard/settings_panel.dart';
import '../dashboard/profile_panel.dart';
import '../auth/auth_panel.dart';

class AppShell extends StatelessWidget {
  const AppShell({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final lang = state.language;
    final isCitizenPortal = !state.isAdmin && (state.currentPortal == 0 || state.currentPortal == 3 || state.currentPortal == 5);
    final showTopNav = state.currentPortal != 6;

    return Scaffold(
      backgroundColor: AppTheme.surface,
      body: Column(children: [
        // ── TOP NAV BAR ──
        if (showTopNav) _TopNavBar(),
        Expanded(
          child: Row(children: [
            // ── MAIN CONTENT ──
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                transitionBuilder: (child, anim) =>
                    FadeTransition(opacity: anim, child: child),
                child: switch (state.currentPortal) {
                  0 => const CitizenPortal(key: ValueKey('citizen')),
                  1 => const MpDashboard(key: ValueKey('dashboard')),
                  2 => const GcpConsole(key: ValueKey('gcp')),
                  3 => const NotificationsPanel(key: ValueKey('notifications')),
                  4 => const SettingsPanel(key: ValueKey('settings')),
                  5 => const ProfilePanel(key: ValueKey('profile')),
                  6 => const AuthPanel(key: ValueKey('auth')),
                  _ => const MpDashboard(key: ValueKey('dashboard')),
                },
              ),
            ),
            // ── GCP MINI CONSOLE (always visible on right when not on GCP tab) ──
            if (state.isAdmin && state.currentPortal != 2 && state.currentPortal != 6 && state.logs.isNotEmpty)
              _GcpMiniPanel(),
          ]),
        ),
        // ── BOTTOM NAVIGATION (for citizen portal pages: Home, Alerts, Profile) ──
        if (isCitizenPortal)
          _buildBottomNav(context, state),
        // ── DEMO MODE BANNER ──
        if (state.demoMode) _DemoBanner(),
      ]),
    );
  }

  Widget _buildBottomNav(BuildContext context, AppState state) {
    final tabs = [
      (Icons.home, 'Home', 0),
      (Icons.notifications_outlined, 'Alerts', 3),
      (Icons.person_outline, 'Profile', 5),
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
          final isActive = state.currentPortal == tab.$3;
          return GestureDetector(
            onTap: () {
              state.setPortal(tab.$3);
            },
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  decoration: BoxDecoration(
                    color: isActive ? const Color(0xFF5B4FE9).withOpacity(0.15) : Colors.transparent,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Icon(
                    tab.$1,
                    color: isActive ? const Color(0xFF5B4FE9) : const Color(0xFF666688),
                    size: 22,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  tab.$2,
                  style: GoogleFonts.inter(
                    color: isActive ? const Color(0xFF5B4FE9) : const Color(0xFF666688),
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _TopNavBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final lang = state.language;

    return Container(
      height: 56,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: AppTheme.surfaceCard,
        border: Border(bottom: BorderSide(color: AppTheme.glassBorder)),
      ),
      child: Row(children: [
        // Logo
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF1E40AF), Color(0xFF4F46E5)],
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(Icons.how_to_vote, color: Colors.white, size: 18),
        ),
        const SizedBox(width: 10),
        Column(mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start, children: [
          GradientText(
            I18n.t('app_name', lang: lang),
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
          ),
          Text(I18n.t('constituency', lang: lang),
            style: const TextStyle(fontSize: 10, color: AppTheme.textMuted)),
        ]),
        const Spacer(),
        // Portal tabs
        Row(children: [
          _NavTab(icon: Icons.smartphone, label: I18n.t('nav_citizen', lang: lang), idx: 0),
          if (state.isAdmin) ...[
            const SizedBox(width: 4),
            _NavTab(icon: Icons.dashboard, label: I18n.t('nav_dashboard', lang: lang), idx: 1),
            const SizedBox(width: 4),
            _NavTab(icon: Icons.terminal, label: 'GCP Console', idx: 2,
              badge: state.logs.length.toString()),
          ],
        ]),
        // If logged in as admin, show logout option + sub-panels
        if (state.isAdmin) ...[
          const SizedBox(width: 24),
          IconButton(
            onPressed: () => state.setPortal(3),
            icon: Icon(Icons.notifications_outlined, size: 18, color: state.currentPortal == 3 ? AppTheme.accentLight : AppTheme.textMuted),
          ),
          IconButton(
            onPressed: () => state.setPortal(4),
            icon: Icon(Icons.settings_outlined, size: 18, color: state.currentPortal == 4 ? AppTheme.accentLight : AppTheme.textMuted),
          ),
          const SizedBox(width: 6),
          InkWell(
            onTap: () => state.setPortal(5),
            child: CircleAvatar(
              radius: 12,
              backgroundColor: const Color(0xFF1E1E3F),
              child: ClipOval(child: Image.network(
                'https://api.dicebear.com/8.x/avataaars/png?seed=mp',
                errorBuilder: (_, __, ___) =>
                  const Icon(Icons.person, color: Colors.white, size: 10),
              )),
            ),
          ),
          const SizedBox(width: 24),
          TextButton.icon(
            onPressed: state.logoutAdmin,
            icon: const Icon(Icons.logout, size: 14, color: Colors.redAccent),
            label: const Text('Admin (Logout)', style: TextStyle(color: Colors.redAccent, fontSize: 12)),
          ),
        ],
        // If logged in as citizen, show citizen logout button
        if (state.isLoggedIn && !state.isAdmin) ...[
          const SizedBox(width: 24),
          TextButton.icon(
            onPressed: state.logout,
            icon: const Icon(Icons.logout, size: 14, color: Colors.redAccent),
            label: const Text('Logout', style: TextStyle(color: Colors.redAccent, fontSize: 12)),
          ),
        ],
        const Spacer(),
      ]),
    );
  }
}

class _NavTab extends StatelessWidget {
  final IconData icon;
  final String label;
  final int idx;
  final String? badge;
  const _NavTab({required this.icon, required this.label, required this.idx, this.badge});

  void _showAdminLoginDialog(BuildContext context, AppState state) {
    final textController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF111122),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: Color(0xFF2A2A4A)),
          ),
          title: Row(children: [
            const Icon(Icons.lock_outline, color: Color(0xFF818CF8)),
            const SizedBox(width: 10),
            Text('Admin Authentication',
              style: GoogleFonts.inter(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700)),
          ]),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Enter password to unlock MP Command Centre:',
                style: GoogleFonts.inter(color: const Color(0xFF8888AA), fontSize: 13)),
              const SizedBox(height: 12),
              TextField(
                controller: textController,
                obscureText: true,
                style: const TextStyle(color: Colors.white, fontSize: 14),
                decoration: InputDecoration(
                  hintText: 'Enter Password',
                  hintStyle: const TextStyle(color: Color(0xFF555577), fontSize: 13),
                  filled: true,
                  fillColor: const Color(0xFF0A0A18),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: Color(0xFF2A2A3E)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: Color(0xFF5B4FE9)),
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
                backgroundColor: const Color(0xFF5B4FE9),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              onPressed: () {
                final password = textController.text;
                if (state.loginAdmin('admin', password)) {
                  state.setPortal(1);
                  Navigator.pop(context);
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Invalid password! Access denied.'),
                      backgroundColor: Colors.redAccent,
                    ),
                  );
                }
              },
              child: Text('Unlock', style: GoogleFonts.inter(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final isActive = state.currentPortal == idx;
    return GestureDetector(
      onTap: () {
        if (idx == 1 && !state.isAdmin) {
          _showAdminLoginDialog(context, state);
        } else {
          state.setPortal(idx);
        }
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: isActive ? AppTheme.accent.withOpacity(0.2) : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isActive ? AppTheme.accent : Colors.transparent,
          ),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(icon, size: 14,
            color: isActive ? AppTheme.accentLight : AppTheme.textMuted),
          const SizedBox(width: 6),
          Text(label, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600,
            color: isActive ? AppTheme.accentLight : AppTheme.textMuted)),
          if (badge != null && badge != '0') ...[
            const SizedBox(width: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
              decoration: BoxDecoration(
                color: AppTheme.dangerLight, borderRadius: BorderRadius.circular(10)),
              child: Text(badge!, style: const TextStyle(fontSize: 9, color: Colors.white,
                fontWeight: FontWeight.w700)),
            ),
          ],
        ]),
      ),
    );
  }
}


class _GcpMiniPanel extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final lastLogs = state.logs.reversed.take(4).toList();
    
    return Container(
      width: 280,
      decoration: BoxDecoration(
        color: const Color(0xFF0D1117),
        border: Border(left: BorderSide(color: AppTheme.glassBorder)),
      ),
      child: Column(children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: AppTheme.glassBorder))),
          child: Row(children: [
            PulsingDot(color: AppTheme.successLight, size: 8),
            const SizedBox(width: 8),
            const Text('GCP Pipeline', style: TextStyle(
              fontSize: 12, fontWeight: FontWeight.w600, color: AppTheme.textSecondary,
              fontFamily: 'monospace')),
            const Spacer(),
            GestureDetector(
              onTap: () => state.setPortal(2),
              child: const Text('Expand →', style: TextStyle(
                fontSize: 10, color: AppTheme.accentLight))),
          ]),
        ),
        Expanded(
          child: ListView.builder(
            reverse: true,
            padding: const EdgeInsets.all(8),
            itemCount: lastLogs.length,
            itemBuilder: (context, i) {
              final log = lastLogs[i];
              return Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: RichText(text: TextSpan(children: [
                  TextSpan(text: '${log.emoji} ', style: const TextStyle(fontSize: 11)),
                  TextSpan(text: log.message,
                    style: const TextStyle(fontSize: 11, color: Color(0xFF7EE787),
                      fontFamily: 'monospace')),
                ])),
              );
            },
          ),
        ),
      ]),
    );
  }
}

class _DemoBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final steps = [
      '1/6  MP Dashboard → Priya Nagar map loaded with 35 submissions',
      '2/6  Citizen Portal → Select Hindi → Voice Recorder',
      '3/6  GCP Console → STT → Translation → Gemini → BigQuery → Firebase',
      '4/6  Dashboard → New submission appears, Priority Score: 89/100',
      '5/6  AI Theme Clusters → Water shortage cluster → Gemini summary',
      '6/6  Competing Projects → School vs Vocational Centre → Gemini verdict',
    ];
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      color: AppTheme.accent.withOpacity(0.15),
      child: Row(children: [
        const Icon(Icons.play_circle_outline, size: 16, color: AppTheme.accentLight),
        const SizedBox(width: 10),
        Text('DEMO MODE  ', style: const TextStyle(
          fontSize: 12, fontWeight: FontWeight.w700, color: AppTheme.accentLight)),
        Text(state.demoStep < steps.length ? steps[state.demoStep] : 'Demo complete ✓',
          style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
        const Spacer(),
        if (state.demoStep < steps.length - 1)
          TextButton(
            onPressed: state.nextDemoStep,
            child: const Text('Next →', style: TextStyle(color: AppTheme.accentLight, fontSize: 12)),
          ),
      ]),
    );
  }
}
