import 'package:flutter/material.dart';
import 'package:voice_vision/main-widgets/localized_text.dart';
import 'package:go_router/go_router.dart';
import 'package:voice_vision/l10n/generated/app_localizations.dart';
import 'package:voice_vision/main-widgets/language_switcher.dart';
import '../../../core/constants/app_colors.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  String _selectedRole = 'user';
  bool isPasswordVisible = false;

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    // Temporary role-based navigation for testing. This intentionally does not
    // call the old backend login URL while the replacement URL is pending.
    switch (_selectedRole) {
      case 'user':
        context.go('/user/home');
        break;
      case 'caregiver':
        context.go('/caregiver/home');
        break;
      case 'admin':
        context.go('/admin/admin-dashboard');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    const SizedBox(height: 18);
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
                    Expanded(flex: 6, child: _buildLoginForm(context)),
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
                      child: _buildLoginContent(context),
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

  Widget _buildLoginForm(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(30),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: _buildLoginContent(context),
        ),
      ),
    );
  }

  Widget _buildLoginContent(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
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

        _buildRoleSelector(),

        const SizedBox(height: 24),

        LocalizedText(
          l10n.authEmailAddress,
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
        ),

        const SizedBox(height: 8),

        TextField(
          controller: emailController,
          keyboardType: TextInputType.emailAddress,
          decoration: InputDecoration(
            hintText: l10n.authEmailHint,
            prefixIcon: const Icon(Icons.email_outlined),
          ),
        ),

        const SizedBox(height: 18),

        LocalizedText(
          l10n.authPassword,
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
        ),

        const SizedBox(height: 8),

        TextField(
          controller: passwordController,
          obscureText: !isPasswordVisible,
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
        ),

        const SizedBox(height: 12),

        Align(
          alignment: AlignmentDirectional.centerEnd,
          child: GestureDetector(
            onTap: () {
              context.push('/forgot-password');
            },
            child: LocalizedText(
              l10n.authForgotPassword,
              style: TextStyle(
                color: AppColors.primary,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),

        const SizedBox(height: 25),

        SizedBox(
          height: 48,
          child: ElevatedButton(
            onPressed: _login,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(7),
              ),
            ),
            child: LocalizedText(
              l10n.authContinueRoleTest,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ),

        const SizedBox(height: 18),

        const SizedBox(height: 15),

        Center(
          child: Wrap(
            children: [
              LocalizedText(
                '${l10n.authNoAccount} ',
                style: TextStyle(fontSize: 13, color: AppColors.textGray),
              ),
              GestureDetector(
                onTap: () {
                  context.push('/register');
                },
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
    );
  }

  Widget _buildRoleSelector() {
    final l10n = AppLocalizations.of(context)!;
    return DropdownButtonFormField<String>(
      initialValue: _selectedRole,
      decoration: InputDecoration(
        labelText: l10n.authChooseTestRole,
        prefixIcon: Icon(Icons.badge_outlined),
      ),
      items: [
        DropdownMenuItem(
          value: 'user',
          child: LocalizedText(l10n.authUserRole),
        ),
        DropdownMenuItem(
          value: 'caregiver',
          child: LocalizedText(l10n.authCaregiverRole),
        ),
        DropdownMenuItem(
          value: 'admin',
          child: LocalizedText(l10n.authAdminRole),
        ),
      ],
      onChanged: (role) {
        if (role != null) setState(() => _selectedRole = role);
      },
    );
  }
}
