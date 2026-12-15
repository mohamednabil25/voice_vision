import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:voice_vision/main-widgets/localized_text.dart';
import 'package:voice_vision/l10n/generated/app_localizations.dart';
import 'package:voice_vision/main-widgets/language_switcher.dart';

import '../../../core/constants/app_colors.dart';
import '../services/auth_service.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  final AuthService _authService = AuthService();

  bool _showPassword = false;
  bool _showConfirmPassword = false;
  bool _isLoading = false;

  String? _selectedRole;
  String _selectedLanguage = 'en';

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      body: Stack(
        children: [
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Container(
                width: double.infinity,
                constraints: const BoxConstraints(maxWidth: 430),
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.06),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildLogo(),
                      const SizedBox(height: 18),

                      LocalizedText(
                        l10n.authCreateAccount,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColors.primary,
                          fontSize: 23,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 6),

                      LocalizedText(
                        l10n.authCreateAccountDescription,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColors.textGray,
                          fontSize: 13,
                        ),
                      ),

                      const SizedBox(height: 25),

                      // ACCOUNT ROLE - SELECT FIRST
                      _buildLabel(l10n.authAccountRole),
                      const SizedBox(height: 15),

                      Wrap(
                        alignment: WrapAlignment.spaceEvenly,
                        spacing: 18,
                        runSpacing: 8,
                        children: [
                          _buildRadioOption(
                            value: 'User',
                            label: l10n.authUserRole,
                            groupValue: _selectedRole,
                            onChanged: (role) {
                              setState(() {
                                _selectedRole = role;
                                _phoneController.clear();
                                _selectedLanguage = 'en';
                              });
                            },
                          ),
                          _buildRadioOption(
                            value: 'Caregiver',
                            label: l10n.authCaregiverRole,
                            groupValue: _selectedRole,
                            onChanged: (role) {
                              setState(() {
                                _selectedRole = role;
                                _phoneController.clear();
                                _selectedLanguage = 'en';
                              });
                            },
                          ),
                        ],
                      ),

                      const SizedBox(height: 15),

                      // SHOW THE REST OF THE FORM AFTER ROLE SELECTION
                      if (_selectedRole == null)
                        Text(
                          isArabic
                              ? 'يرجى اختيار نوع الحساب للمتابعة'
                              : 'Please choose an account type to continue.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: AppColors.textGray,
                            fontSize: 13,
                          ),
                        ),

                      if (_selectedRole != null) ...[
                        // NAME
                        _buildLabel(l10n.authFullName),
                        const SizedBox(height: 7),

                        TextFormField(
                          controller: _nameController,
                          decoration: _inputDecoration(
                            l10n.authFullName,
                            Icons.person_outline,
                          ),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return l10n.authEnterName;
                            }
                            return null;
                          },
                        ),

                        const SizedBox(height: 17),

                        // EMAIL
                        _buildLabel(l10n.authEmailAddress),
                        const SizedBox(height: 7),

                        TextFormField(
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          decoration: _inputDecoration(
                            l10n.authEmailHint,
                            Icons.email_outlined,
                          ),
                          validator: (value) {
                            if (value == null ||
                                !RegExp(
                                  r'^[^@]+@[^@]+\.[^@]+$',
                                ).hasMatch(value.trim())) {
                              return l10n.authInvalidEmail;
                            }
                            return null;
                          },
                        ),

                        const SizedBox(height: 17),

                        // CAREGIVER PHONE NUMBER ONLY
                        if (_selectedRole == 'Caregiver') ...[
                          _buildLabel(isArabic ? 'رقم الهاتف' : 'Phone Number'),
                          const SizedBox(height: 7),

                          TextFormField(
                            controller: _phoneController,
                            keyboardType: TextInputType.phone,
                            decoration: _inputDecoration(
                              isArabic
                                  ? 'أدخل رقم الهاتف'
                                  : 'Enter your phone number',
                              Icons.phone_outlined,
                            ),
                            validator: (value) {
                              final phone = value?.trim() ?? '';

                              if (phone.isEmpty) {
                                return isArabic
                                    ? 'يرجى إدخال رقم الهاتف'
                                    : 'Please enter your phone number';
                              }

                              final digits = phone.replaceAll(
                                RegExp(r'[^0-9]'),
                                '',
                              );

                              if (digits.length < 7 || digits.length > 15) {
                                return isArabic
                                    ? 'رقم الهاتف غير صحيح'
                                    : 'Please enter a valid phone number';
                              }

                              return null;
                            },
                          ),

                          const SizedBox(height: 17),
                        ],

                        // PASSWORD
                        _buildLabel(l10n.authPassword),
                        const SizedBox(height: 7),

                        TextFormField(
                          controller: _passwordController,
                          obscureText: !_showPassword,
                          decoration:
                              _inputDecoration(
                                l10n.authCreatePasswordHint,
                                Icons.lock_outline,
                              ).copyWith(
                                suffixIcon: IconButton(
                                  onPressed: () {
                                    setState(() {
                                      _showPassword = !_showPassword;
                                    });
                                  },
                                  icon: Icon(
                                    _showPassword
                                        ? Icons.visibility_outlined
                                        : Icons.visibility_off_outlined,
                                  ),
                                ),
                              ),
                          validator: (value) {
                            if (value == null || value.length < 8) {
                              return l10n.authPasswordMinLength;
                            }
                            return null;
                          },
                        ),

                        const SizedBox(height: 17),

                        // CONFIRM PASSWORD
                        _buildLabel(l10n.authConfirmPassword),
                        const SizedBox(height: 7),

                        TextFormField(
                          controller: _confirmPasswordController,
                          obscureText: !_showConfirmPassword,
                          decoration:
                              _inputDecoration(
                                l10n.authReenterPasswordHint,
                                Icons.lock_outline,
                              ).copyWith(
                                suffixIcon: IconButton(
                                  onPressed: () {
                                    setState(() {
                                      _showConfirmPassword =
                                          !_showConfirmPassword;
                                    });
                                  },
                                  icon: Icon(
                                    _showConfirmPassword
                                        ? Icons.visibility_outlined
                                        : Icons.visibility_off_outlined,
                                  ),
                                ),
                              ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return isArabic
                                  ? 'يرجى تأكيد كلمة المرور'
                                  : 'Please confirm your password';
                            }

                            if (value != _passwordController.text) {
                              return l10n.authPasswordMismatch;
                            }

                            return null;
                          },
                        ),

                        const SizedBox(height: 17),

                        // USER LANGUAGE ONLY
                        if (_selectedRole == 'User') ...[
                          _buildLabel(l10n.authPreferredLanguage),
                          const SizedBox(height: 15),

                          Wrap(
                            alignment: WrapAlignment.spaceEvenly,
                            spacing: 18,
                            runSpacing: 8,
                            children: [
                              _buildRadioOption(
                                value: 'en',
                                label: 'English',
                                groupValue: _selectedLanguage,
                                onChanged: (value) {
                                  setState(() {
                                    _selectedLanguage = value!;
                                  });
                                },
                              ),
                              _buildRadioOption(
                                value: 'ar',
                                label: 'العربية',
                                groupValue: _selectedLanguage,
                                onChanged: (value) {
                                  setState(() {
                                    _selectedLanguage = value!;
                                  });
                                },
                              ),
                            ],
                          ),

                          const SizedBox(height: 17),
                        ],

                        // REGISTER BUTTON
                        SizedBox(
                          height: 48,
                          child: ElevatedButton(
                            onPressed: _isLoading ? null : _register,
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
                                : LocalizedText(
                                    l10n.authRegistrationPendingButton,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                          ),
                        ),
                      ],

                      const SizedBox(height: 20),

                      Center(
                        child: Wrap(
                          children: [
                            LocalizedText(
                              '${l10n.authAlreadyHaveAccount} ',
                              style: TextStyle(
                                color: AppColors.textGray,
                                fontSize: 13,
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                context.go('/login');
                              },
                              child: LocalizedText(
                                l10n.authLogin,
                                style: TextStyle(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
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

  Widget _buildRadioOption({
    required String value,
    required String label,
    required String? groupValue,
    required ValueChanged<String?> onChanged,
  }) {
    return InkWell(
      onTap: () => onChanged(value),
      borderRadius: BorderRadius.circular(8),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Radio<String>(
            value: value,
            groupValue: groupValue,
            onChanged: onChanged,
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            visualDensity: const VisualDensity(horizontal: -3, vertical: -3),
          ),
          const SizedBox(width: 2),
          Text(
            label,
            style: const TextStyle(fontSize: 14, color: AppColors.textDark),
          ),
        ],
      ),
    );
  }

  Widget _buildLogo() {
    return Center(
      child: Container(
        width: 75,
        height: 75,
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

  Widget _buildLabel(String title) {
    return LocalizedText(
      title,
      style: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: AppColors.textDark,
      ),
    );
  }

  InputDecoration _inputDecoration(String hint, IconData icon) {
    return InputDecoration(
      hintText: hint,
      prefixIcon: Icon(icon, size: 19),
      filled: true,
      fillColor: const Color(0xFFFAFBFC),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(7),
        borderSide: const BorderSide(color: Color(0xFFE1E6EC)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(7),
        borderSide: const BorderSide(color: Color(0xFFE1E6EC)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(7),
        borderSide: const BorderSide(color: AppColors.primary),
      ),
    );
  }

  Future<void> _register() async {
    final l10n = AppLocalizations.of(context)!;
    final password = _passwordController.text;

    final passwordRegex = RegExp(
      r'^(?=.*[A-Z])(?=.*[a-z])(?=.*[0-9])(?=.*[^A-Za-z0-9]).{8,}$',
    );

    if (_selectedRole == null) return;

    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (!passwordRegex.hasMatch(password)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: LocalizedText(l10n.authPasswordRequirements)),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      await _authService.register(
        role: _selectedRole!,
        name: _nameController.text.trim(),
        email: _emailController.text.trim(),
        password: password,
        language: _selectedRole == 'User' ? _selectedLanguage : null,
        phoneNumber: _selectedRole == 'Caregiver'
            ? _phoneController.text.trim()
            : null,
      );

      if (!mounted) return;

      await showDialog<void>(
        context: context,
        builder: (dialogContext) {
          return AlertDialog(
            title: Text(
              Localizations.localeOf(context).languageCode == 'ar'
                  ? 'تم إنشاء الحساب'
                  : 'Registration successful',
            ),
            content: Text(
              Localizations.localeOf(context).languageCode == 'ar'
                  ? 'يمكنك الآن تسجيل الدخول باستخدام حسابك.'
                  : 'Your account has been created. You can now log in.',
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(dialogContext);
                },
                child: Text(
                  Localizations.localeOf(context).languageCode == 'ar'
                      ? 'حسناً'
                      : 'OK',
                ),
              ),
            ],
          );
        },
      );

      if (!mounted) return;
      context.go('/login');
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(error.toString().replaceFirst('Exception: ', '')),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }
}
