import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../core/providers/app_state.dart';
import '../../core/theme/app_theme.dart';

class AuthPanel extends StatefulWidget {
  const AuthPanel({super.key});

  @override
  State<AuthPanel> createState() => _AuthPanelState();
}

class _AuthPanelState extends State<AuthPanel> {
  bool _isPublic = true;
  bool _isSignUp = false;

  final _contactController = TextEditingController();
  final _passwordController = TextEditingController();
  
  final _adminIdController = TextEditingController();
  final _adminPasswordController = TextEditingController();

  final _nameController = TextEditingController();

  String? _errorMessage;

  @override
  void dispose() {
    _contactController.dispose();
    _passwordController.dispose();
    _adminIdController.dispose();
    _adminPasswordController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  void _clearError() {
    if (_errorMessage != null) {
      setState(() {
        _errorMessage = null;
      });
    }
  }

  void _handleLogin() {
    _clearError();
    final state = context.read<AppState>();

    if (_isPublic) {
      if (_isSignUp) {
        if (_nameController.text.trim().isEmpty ||
            _contactController.text.trim().isEmpty ||
            _passwordController.text.trim().isEmpty) {
          setState(() {
            _errorMessage = 'Please fill in all fields';
          });
          return;
        }
      } else {
        if (_contactController.text.trim().isEmpty ||
            _passwordController.text.trim().isEmpty) {
          setState(() {
            _errorMessage = 'Please fill in all fields';
          });
          return;
        }
      }
      
      // Perform public login/signup
      state.loginPublic(_contactController.text.trim(), _passwordController.text.trim());
    } else {
      final id = _adminIdController.text.trim();
      final password = _adminPasswordController.text.trim();
      if (id.isEmpty || password.isEmpty) {
        setState(() {
          _errorMessage = 'Please fill in all fields';
        });
        return;
      }

      final success = state.loginAdmin(id, password);
      if (!success) {
        setState(() {
          _errorMessage = 'Invalid Official ID or Password';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();

    return Scaffold(
      backgroundColor: const Color(0xFF0F131F),
      body: Stack(
        children: [
          // Background atmospheric glows
          Positioned(
            top: -100,
            right: -100,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF8083FF).withOpacity(0.08),
              ),
            ),
          ),
          Positioned(
            bottom: -100,
            left: -100,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF4EDEA3).withOpacity(0.05),
              ),
            ),
          ),

          // Main contents
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Title Header
                  Text(
                    _isSignUp ? 'Create Account' : 'Welcome Back',
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _isSignUp ? 'Join the People\'s Priorities portal' : 'Access your portal',
                    style: GoogleFonts.inter(
                      color: const Color(0xFFC7C4D7),
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Role Toggle Pill (Only visible when signing in, not signing up)
                  if (!_isSignUp) ...[
                    Container(
                      width: 340,
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: const Color(0xFF171B28),
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(color: const Color(0xFF262A37)),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  _isPublic = true;
                                  _clearError();
                                });
                              },
                              child: Container(
                                alignment: Alignment.center,
                                padding: const EdgeInsets.symmetric(vertical: 10),
                                decoration: BoxDecoration(
                                  color: _isPublic ? const Color(0xFF8083FF).withOpacity(0.15) : Colors.transparent,
                                  borderRadius: BorderRadius.circular(25),
                                  border: Border.all(
                                    color: _isPublic ? const Color(0xFF8083FF).withOpacity(0.3) : Colors.transparent,
                                  ),
                                ),
                                child: Text(
                                  'Public',
                                  style: GoogleFonts.inter(
                                    color: _isPublic ? const Color(0xFFC0C1FF) : const Color(0xFFC7C4D7),
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  _isPublic = false;
                                  _clearError();
                                });
                              },
                              child: Container(
                                alignment: Alignment.center,
                                padding: const EdgeInsets.symmetric(vertical: 10),
                                decoration: BoxDecoration(
                                  color: !_isPublic ? const Color(0xFF8083FF).withOpacity(0.15) : Colors.transparent,
                                  borderRadius: BorderRadius.circular(25),
                                  border: Border.all(
                                    color: !_isPublic ? const Color(0xFF8083FF).withOpacity(0.3) : Colors.transparent,
                                  ),
                                ),
                                child: Text(
                                  'Admin',
                                  style: GoogleFonts.inter(
                                    color: !_isPublic ? const Color(0xFFC0C1FF) : const Color(0xFFC7C4D7),
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],

                  // Glassmorphic Input Card
                  Container(
                    width: 400,
                    padding: const EdgeInsets.all(28),
                    decoration: BoxDecoration(
                      color: const Color(0xFF171B28).withOpacity(0.7),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: const Color(0xFF262A37)),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.3),
                          blurRadius: 30,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (_errorMessage != null) ...[
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                            decoration: BoxDecoration(
                              color: Colors.red.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: Colors.red.withOpacity(0.3)),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.error_outline, color: Colors.redAccent, size: 16),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    _errorMessage!,
                                    style: GoogleFonts.inter(color: Colors.redAccent, fontSize: 12),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),
                        ],

                        if (_isPublic) ...[
                          // Public/Citizen Login/Signup Form
                          if (_isSignUp) ...[
                            _buildLabel('Full Name'),
                            _buildTextField(
                              controller: _nameController,
                              hint: 'Enter your name',
                              icon: Icons.person_outline,
                            ),
                            const SizedBox(height: 16),
                          ],
                          _buildLabel('Phone or Email'),
                          _buildTextField(
                            controller: _contactController,
                            hint: 'Enter contact info',
                            icon: Icons.alternate_email,
                          ),
                          const SizedBox(height: 16),
                          _buildLabel('Password'),
                          _buildTextField(
                            controller: _passwordController,
                            hint: '••••••••',
                            icon: Icons.lock_outline,
                            obscure: true,
                          ),
                        ] else ...[
                          // Admin Login Form
                          _buildLabel('Official ID'),
                          _buildTextField(
                            controller: _adminIdController,
                            hint: 'GOV-XXXX-XXXX',
                            icon: Icons.badge_outlined,
                          ),
                          const SizedBox(height: 16),
                          _buildLabel('Department Password'),
                          _buildTextField(
                            controller: _adminPasswordController,
                            hint: '••••••••',
                            icon: Icons.security_outlined,
                            obscure: true,
                          ),
                          const SizedBox(height: 20),
                          // Info Notice Banner
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: const Color(0xFF00A572).withOpacity(0.08),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: const Color(0xFF00A572).withOpacity(0.2)),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Icon(Icons.info_outline, color: Color(0xFF4EDEA3), size: 18),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    'Admin access requires verified department credentials and biometric authorization.',
                                    style: GoogleFonts.inter(
                                      color: const Color(0xFF4EDEA3),
                                      fontSize: 11,
                                      height: 1.3,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                        const SizedBox(height: 24),

                        // Action Button
                        SizedBox(
                          width: double.infinity,
                          height: 48,
                          child: ElevatedButton(
                            onPressed: _handleLogin,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _isPublic ? const Color(0xFF8083FF) : const Color(0xFF00A572),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              elevation: 4,
                            ),
                            child: Text(
                              _isPublic
                                  ? (_isSignUp ? 'Create Account' : 'Sign In')
                                  : 'Verify Admin',
                              style: GoogleFonts.inter(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),

                        if (_isPublic && !_isSignUp) ...[
                          const SizedBox(height: 20),
                          Row(
                            children: [
                              const Expanded(child: Divider(color: Color(0xFF262A37))),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 8),
                                child: Text(
                                  'Or continue with',
                                  style: GoogleFonts.inter(
                                    color: const Color(0xFFC7C4D7).withOpacity(0.6),
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                              const Expanded(child: Divider(color: Color(0xFF262A37))),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              Expanded(
                                child: OutlinedButton(
                                  onPressed: () {
                                    _contactController.text = 'demouser@gmail.com';
                                    _passwordController.text = 'password';
                                    _handleLogin();
                                  },
                                  style: OutlinedButton.styleFrom(
                                    side: const BorderSide(color: Color(0xFF262A37)),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    padding: const EdgeInsets.symmetric(vertical: 12),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      const Icon(Icons.g_mobiledata, color: Colors.white, size: 20),
                                      const SizedBox(width: 4),
                                      Text(
                                        'Google',
                                        style: GoogleFonts.inter(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: OutlinedButton(
                                  onPressed: () {
                                    _contactController.text = '+919999999999';
                                    _passwordController.text = 'password';
                                    _handleLogin();
                                  },
                                  style: OutlinedButton.styleFrom(
                                    side: const BorderSide(color: Color(0xFF262A37)),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    padding: const EdgeInsets.symmetric(vertical: 12),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      const Icon(Icons.chat_bubble_outline, color: Color(0xFF4EDEA3), size: 16),
                                      const SizedBox(width: 6),
                                      Text(
                                        'WhatsApp',
                                        style: GoogleFonts.inter(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),

                  // Footer Mode Toggle Link (Only for Public Mode)
                  if (_isPublic) ...[
                    const SizedBox(height: 24),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _isSignUp = !_isSignUp;
                          _clearError();
                        });
                      },
                      child: Text.rich(
                        TextSpan(
                          text: _isSignUp ? 'Already have an account? ' : 'New here? ',
                          style: GoogleFonts.inter(
                            color: const Color(0xFFC7C4D7).withOpacity(0.8),
                            fontSize: 14,
                          ),
                          children: [
                            TextSpan(
                              text: _isSignUp ? 'Sign In' : 'Create Account',
                              style: GoogleFonts.inter(
                                color: const Color(0xFF8083FF),
                                fontWeight: FontWeight.bold,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6, left: 4),
      child: Text(
        text,
        style: GoogleFonts.inter(
          color: const Color(0xFFC7C4D7),
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    bool obscure = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF0A0E1A),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFF262A37)),
      ),
      child: TextField(
        controller: controller,
        obscureText: obscure,
        style: GoogleFonts.inter(color: Colors.white, fontSize: 14),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: GoogleFonts.inter(color: const Color(0xFF908FA0).withOpacity(0.6), fontSize: 14),
          prefixIcon: Icon(icon, color: const Color(0xFF908FA0), size: 18),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
      ),
    );
  }
}
