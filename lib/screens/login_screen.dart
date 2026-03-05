import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';
import '../models/user_profile.dart';
import '../theme/app_theme.dart';
import '../widgets/glass_card.dart';
import '../widgets/glowing_button.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _displayNameController = TextEditingController();
  bool _isSignUp = false;
  bool _isLoading = false;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _displayNameController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    final authService = Provider.of<AuthService>(context, listen: false);

    try {
      if (_isSignUp) {
        final email = _emailController.text.trim();
        final password = _passwordController.text;
        final confirmPassword = _confirmPasswordController.text;
        final displayName = _displayNameController.text.trim();
        
        print('DEBUG: [LoginScreen] Starting Sign Up for $email with display name: $displayName');
        
        // 1. Capture services BEFORE potential unmount
        final firestoreService = Provider.of<FirestoreService>(context, listen: false);
        
        final userCredential = await authService.signUpWithEmailAndPassword(
          email: email,
          password: password,
          confirmPassword: confirmPassword,
          displayName: displayName,
        );
        final uid = userCredential.user?.uid;
        print('DEBUG: [LoginScreen] Auth successful. UID: $uid');
        
        if (uid != null) {
          print('DEBUG: [LoginScreen] Initiating createUserProfile for $uid (screen may unmount now)');
          
          // 2. Perform Firestore write WITHOUT !mounted check
          // This ensures the profile is created even if AuthGate switches to Dashboard
          await firestoreService.createUserProfile(
            UserProfile(
              uid: uid,
              email: userCredential.user!.email ?? email,
              displayName: displayName,
              timezone: DateTime.now().timeZoneName,
              currentStreak: 0,
              lastActiveDate: DateTime.now(),
              personalityIndex: 0.0,
              intelligenceIndex: 0.0,
              concentrationIndex: 0.0,
              personalityWeights: const {},
              createdAt: DateTime.now(),
            ),
          );
          print('DEBUG: [LoginScreen] createUserProfile finished for $uid');
        }
      } else {
        await authService.signInWithEmailAndPassword(
          _emailController.text.trim(),
          _passwordController.text,
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(_isSignUp ? 'Sign up failed: ${e.toString()}' : 'Sign in failed: ${e.toString()}'),
            backgroundColor: Colors.redAccent,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _signInWithGoogle() async {
    setState(() => _isLoading = true);

    final authService = Provider.of<AuthService>(context, listen: false);
    final firestoreService = Provider.of<FirestoreService>(context, listen: false);

    try {
      final userCredential = await authService.signInWithGoogle();
      
      if (userCredential != null) {
        final uid = userCredential.user?.uid;
        final email = userCredential.user?.email ?? '';
        final displayName = userCredential.user?.displayName ?? 'User';
        
        print('DEBUG: [LoginScreen] Google Sign-In successful. UID: $uid');
        
        // Check if user profile exists
        final existingProfile = await firestoreService.getLatestSession(uid!, 'personality');
        
        if (existingProfile == null) {
          // Create new user profile for first-time Google Sign-In
          print('DEBUG: [LoginScreen] Creating new profile for Google Sign-In user');
          await firestoreService.createUserProfile(
            UserProfile(
              uid: uid,
              email: email,
              displayName: displayName,
              timezone: DateTime.now().timeZoneName,
              currentStreak: 0,
              lastActiveDate: DateTime.now(),
              personalityIndex: 0.0,
              intelligenceIndex: 0.0,
              concentrationIndex: 0.0,
              personalityWeights: const {},
              createdAt: DateTime.now(),
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Google Sign-In failed: ${e.toString()}'),
            backgroundColor: Colors.redAccent,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  void _toggleSignUpMode() {
    setState(() {
      _isSignUp = !_isSignUp;
      // Clear form fields when toggling
      _emailController.clear();
      _passwordController.clear();
      _confirmPasswordController.clear();
      _displayNameController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.darkBackground,
      body: Stack(
        children: [
          // Background Gradient
          Container(
            decoration: const BoxDecoration(
              gradient: AppTheme.cosmicGradient,
            ),
          ),
          
          // Nebula / Glow Effect
          Positioned(
            top: -100,
            right: -50,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppTheme.purpleLight.withOpacity(0.15),
              ),
            ),
          ),
          
          Positioned(
            bottom: -50,
            left: -50,
            child: Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppTheme.violetDeep.withOpacity(0.3),
              ),
            ),
          ),

          // Scrollable Content
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Logo and Title
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: AppTheme.mauveBright.withOpacity(0.3),
                            blurRadius: 30,
                            spreadRadius: 5,
                          ),
                        ],
                      ),
                      child: ClipOval(
                        child: Image.asset(
                          'assets/app_icon.png',
                          height: 100,
                          width: 100,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'InnerLight',
                      style: Theme.of(context).textTheme.displayLarge?.copyWith(
                        letterSpacing: 2,
                        color: AppTheme.textMain,
                        shadows: [
                          Shadow(
                            color: AppTheme.mauveBright.withOpacity(0.6),
                            offset: const Offset(0, 4),
                            blurRadius: 10,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Explore your inner universe',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppTheme.accentCyan.withOpacity(0.8),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 48),
                    
                    // Auth Card
                    Form(
                      key: _formKey,
                      child: GlassCard(
                        opacity: 0.12,
                        child: Column(
                          children: [
                            Text(
                              _isSignUp ? 'Create Account' : 'Welcome Back',
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 24),
                            
                            // Display Name Field (Sign Up only)
                            if (_isSignUp)
                              Padding(
                                padding: const EdgeInsets.only(bottom: 16),
                                child: _buildTextField(
                                  controller: _displayNameController,
                                  label: 'Display Name',
                                  icon: Icons.person_outline_rounded,
                                  validator: (value) {
                                    if (value == null || value.isEmpty) return 'Enter your display name';
                                    if (value.trim().length < 2) return 'Name must be at least 2 characters';
                                    return null;
                                  },
                                ),
                              ),
                            
                            // Email Field
                            _buildTextField(
                              controller: _emailController,
                              label: 'Email',
                              icon: Icons.alternate_email_rounded,
                              validator: (value) {
                                if (value == null || value.isEmpty) return 'Enter your email';
                                if (!AuthService.isValidEmail(value)) return 'Invalid email format';
                                return null;
                              },
                            ),
                            const SizedBox(height: 16),
                            
                            // Password Field
                            _buildTextField(
                              controller: _passwordController,
                              label: 'Password',
                              icon: Icons.lock_outline_rounded,
                              obscureText: _obscurePassword,
                              suffixIcon: IconButton(
                                icon: Icon(
                                  _obscurePassword ? Icons.visibility_off : Icons.visibility,
                                  color: AppTheme.mauveBright,
                                ),
                                onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) return 'Enter your password';
                                if (!AuthService.isValidPassword(value)) return 'Min 6 characters';
                                return null;
                              },
                            ),
                            const SizedBox(height: 16),
                            
                            // Confirm Password Field (Sign Up only)
                            if (_isSignUp)
                              Padding(
                                padding: const EdgeInsets.only(bottom: 16),
                                child: _buildTextField(
                                  controller: _confirmPasswordController,
                                  label: 'Confirm Password',
                                  icon: Icons.lock_outline_rounded,
                                  obscureText: _obscureConfirmPassword,
                                  suffixIcon: IconButton(
                                    icon: Icon(
                                      _obscureConfirmPassword ? Icons.visibility_off : Icons.visibility,
                                      color: AppTheme.mauveBright,
                                    ),
                                    onPressed: () => setState(() => _obscureConfirmPassword = !_obscureConfirmPassword),
                                  ),
                                  validator: (value) {
                                    if (value == null || value.isEmpty) return 'Confirm your password';
                                    if (value != _passwordController.text) return 'Passwords do not match';
                                    return null;
                                  },
                                ),
                              ),
                            
                            const SizedBox(height: 32),
                            
                            // Submit Button
                            GlowingButton(
                              text: _isSignUp ? 'REGISTER' : 'SIGN IN',
                              isLoading: _isLoading,
                              onPressed: _submit,
                            ),
                            
                            const SizedBox(height: 20),
                            
                            // Google Sign-In Button (Sign In only)
                            if (!_isSignUp)
                              Padding(
                                padding: const EdgeInsets.only(bottom: 20),
                                child: GlowingButton(
                                  text: 'SIGN IN WITH GOOGLE',
                                  isLoading: _isLoading,
                                  onPressed: _signInWithGoogle,
                                ),
                              ),
                            
                            // Toggle Auth Mode
                            TextButton(
                              onPressed: _toggleSignUpMode,
                              child: Text(
                                _isSignUp ? 'Already joined? Sign In' : 'New here? Join us',
                                style: const TextStyle(
                                  color: AppTheme.accentCyan,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool obscureText = false,
    Widget? suffixIcon,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      style: const TextStyle(color: Colors.white, fontSize: 16),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: Colors.white.withOpacity(0.6)),
        prefixIcon: Icon(icon, color: AppTheme.mauveBright, size: 22),
        suffixIcon: suffixIcon,
        filled: true,
        fillColor: Colors.white.withOpacity(0.05),
        contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: Colors.white.withOpacity(0.1)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppTheme.mauveBright, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Colors.redAccent, width: 1.5),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Colors.redAccent, width: 2),
        ),
      ),
      validator: validator,
    );
  }
}
