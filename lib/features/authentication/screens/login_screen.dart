import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:voice_vision/main-widgets/localized_text.dart';
import 'package:voice_vision/l10n/generated/app_localizations.dart';
import 'package:voice_vision/main-widgets/language_switcher.dart';
import '../../../core/constants/app_colors.dart';
import '../services/auth_service.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final AuthService _authService = AuthService();

  bool isPasswordVisible = false;
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    FocusScope.of(context).unfocus();

    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final result = await _authService.login(
        email: emailController.text.trim(),
        password: passwordController.text,
      );

      final data = result['data'] as Map<String, dynamic>;
      final role = (data['role'] as String?)?.trim().toLowerCase();

      if (!mounted) return;

      switch (role) {
        case 'user':
          context.go('/user/home');
          break;

        case 'caregiver':
          context.go('/caregiver/home');
          break;

        case 'admin':
          context.go('/admin/admin-dashboard');
          break;

        default:
          setState(() {
            _errorMessage =
                'Your account role is not recognized. Please contact support.';
          });
      }
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _errorMessage = e.toString().replaceFirst('Exception: ', '');
      });
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          LayoutBuilder(
            builder: (context, constraints) {
              final isDesktop = constraints.maxWidth >= 700;

              if (isDesktop) {
                return Row(
                  children: [
                    Expanded(flex: 4, child: _buildBranding()),
                    Expanded(flex: 6, child: _buildLoginForm()),
                  ],
                );
              }

              return SingleChildScrollView(
                child: Column(
                  children: [
                    _buildMobileBranding(),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 30,
                      ),
                      child: _buildLoginContent(),
                    ),
                  ],
                ),
              );
            },
          ),
          const PositionedDirectional(
            top: 4,
            end: 12,
            child: SafeArea(child: LanguageSwitcher()),
          ),
        ],
      ),
    );
  }

  Widget _buildBranding() {
    return Container(
      color: Theme.of(context).scaffoldBackgroundColor,
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildLogo(),
          const SizedBox(height: 20),
          LocalizedText(
            AppLocalizations.of(context)!.authAppName,
            style: TextStyle(
              color: AppColors.primary,
              fontSize: 25,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 8),
          LocalizedText(
            AppLocalizations.of(context)!.authTagline,
            style: TextStyle(color: AppColors.textGray, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileBranding() {
    final l10n = AppLocalizations.of(context)!;

    return Container(
      width: double.infinity,
      height: 190,
      color: Theme.of(context).scaffoldBackgroundColor,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildLogo(),
          const SizedBox(height: 10),
          LocalizedText(
            l10n.authAppName,
            style: TextStyle(
              color: AppColors.primary,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLogo() {
    return Center(
      child: Container(
        width: 100,
        height: 100,
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.lightBlue, width: 3),
        ),
        child: ClipOval(
          child: Image.asset(
            'assets/logos/userLogo.png',
            width: 63,
            height: 63,
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }

  Widget _buildLoginForm() {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(30),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: _buildLoginContent(),
        ),
      ),
    );
  }

  Widget _buildLoginContent() {
    final l10n = AppLocalizations.of(context)!;

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 18),

          LocalizedText(
            l10n.authWelcomeBack,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.primary,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          LocalizedText(
            l10n.authSignInDescription,
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.textGray, fontSize: 14),
          ),

          const SizedBox(height: 28),

          LocalizedText(
            l10n.authEmailAddress,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
          ),

          const SizedBox(height: 8),

          TextFormField(
            controller: emailController,
            keyboardType: TextInputType.emailAddress,
            autofillHints: const [AutofillHints.email],
            decoration: InputDecoration(
              hintText: l10n.authEmailHint,
              prefixIcon: const Icon(Icons.email_outlined),
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Please enter your email address.';
              }

              if (!RegExp(
                r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
              ).hasMatch(value.trim())) {
                return 'Please enter a valid email address.';
              }

              return null;
            },
          ),

          const SizedBox(height: 18),

          LocalizedText(
            l10n.authPassword,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
          ),

          const SizedBox(height: 8),

          TextFormField(
            controller: passwordController,
            obscureText: !isPasswordVisible,
            autofillHints: const [AutofillHints.password],
            decoration: InputDecoration(
              hintText: l10n.authPassword,
              prefixIcon: const Icon(Icons.lock_outline),
              suffixIcon: IconButton(
                onPressed: () {
                  setState(() {
                    isPasswordVisible = !isPasswordVisible;
                  });
                },
                icon: Icon(
                  isPasswordVisible
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                ),
              ),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter your password.';
              }

              return null;
            },
          ),

          const SizedBox(height: 20),

          if (_errorMessage != null) ...[
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.red.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(8),
              ),
              child: LocalizedText(
                _errorMessage!,
                style: const TextStyle(color: Colors.red, fontSize: 13),
              ),
            ),
            const SizedBox(height: 16),
          ],

          SizedBox(
            height: 48,
            child: ElevatedButton(
              onPressed: _isLoading ? null : _login,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(7),
                ),
              ),
              child: _isLoading
                  ? const SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    )
                  : const LocalizedText(
                      'Login',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
            ),
          ),

          const SizedBox(height: 25),

          Center(
            child: Wrap(
              alignment: WrapAlignment.center,
              children: [
                LocalizedText(
                  '${l10n.authNoAccount} ',
                  style: TextStyle(fontSize: 13, color: AppColors.textGray),
                ),
                GestureDetector(
                  onTap: () => context.push('/register'),
                  child: LocalizedText(
                    l10n.authRegister,
                    style: TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
