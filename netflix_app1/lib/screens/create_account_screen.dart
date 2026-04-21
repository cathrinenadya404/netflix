import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';

class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key});

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  // ── Controllers ──────────────────────────────────────────────────────────
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  // ── State ─────────────────────────────────────────────────────────────────
  bool _obscurePassword = true;
  bool _obscureConfirm = true;
  bool _agreeToTerms = false;
  bool _receiveEmails = false;
  bool _isLoading = false;
  int _passwordStrength = 0; // 0=empty,1=weak,2=medium,3=strong

  // ── Step state (3-step form) ───────────────────────────────────────────
  int _currentStep = 0; // 0=name+email, 1=password, 2=plan select

  // ── Plan selection ────────────────────────────────────────────────────
  int _selectedPlan = 1; // 0=Standard ads, 1=Standard, 2=Premium

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  // ── Password strength checker ─────────────────────────────────────────
  void _checkPasswordStrength(String value) {
    int strength = 0;
    if (value.isEmpty) {
      setState(() => _passwordStrength = 0);
      return;
    }
    if (value.length >= 8) strength++;
    if (RegExp(r'[A-Z]').hasMatch(value)) strength++;
    if (RegExp(r'[0-9]').hasMatch(value)) strength++;
    if (RegExp(r'[!@#\$%^&*(),.?":{}|<>]').hasMatch(value)) strength++;
    setState(() => _passwordStrength = strength > 3 ? 3 : strength);
  }

  Color get _strengthColor {
    switch (_passwordStrength) {
      case 1:
        return const Color(0xFFE50914);
      case 2:
        return const Color(0xFFFFB800);
      case 3:
        return const Color(0xFF46D369);
      default:
        return Colors.white12;
    }
  }

  String get _strengthLabel {
    switch (_passwordStrength) {
      case 1:
        return 'Weak';
      case 2:
        return 'Medium';
      case 3:
        return 'Strong';
      default:
        return '';
    }
  }

  // ── Step validation ───────────────────────────────────────────────────
  bool _validateStep0() {
    if (_nameController.text.trim().isEmpty) return false;
    if (_emailController.text.trim().isEmpty) return false;
    if (!_emailController.text.contains('@')) return false;
    return true;
  }

  bool _validateStep1() {
    if (_passwordController.text.length < 6) return false;
    if (_passwordController.text != _confirmPasswordController.text)
      return false;
    if (!_agreeToTerms) return false;
    return true;
  }

  void _nextStep() {
    if (_currentStep == 0) {
      if (!_validateStep0()) {
        _formKey.currentState!.validate();
        return;
      }
      setState(() => _currentStep = 1);
    } else if (_currentStep == 1) {
      if (!_validateStep1()) {
        _formKey.currentState!.validate();
        if (!_agreeToTerms) {
          _showTermsSnackbar();
        }
        return;
      }
      setState(() => _currentStep = 2);
    }
  }

  void _showTermsSnackbar() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Please agree to the Terms of Use to continue.'),
        backgroundColor: Colors.grey[900],
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Future<void> _submit() async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(milliseconds: 1200));
    if (!mounted) return;
    setState(() => _isLoading = false);
    _showSuccessDialog();
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A1A),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: const BoxDecoration(
                color: Color(0xFF46D369),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.check, color: Colors.white, size: 36),
            ),
            const SizedBox(height: 20),
            const Text(
              'Account Created!',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Welcome to Netflix, ${_nameController.text.trim().split(' ').first}!\nYou\'re all set to start watching.',
              textAlign: TextAlign.center,
              style: const TextStyle(
                  color: Colors.white60, fontSize: 14, height: 1.5),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 46,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.pushReplacementNamed(context, '/home');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE50914),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                child: const Text(
                  'Start Watching',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Dimmed background image
          Opacity(
            opacity: 0.15,
            child: Image.network(
              'https://image.tmdb.org/t/p/w1280/qw3J9cNeLioOLoR68WX7z79aCdK.jpg',
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => const SizedBox.shrink(),
            ),
          ),
          Container(color: Colors.black.withValues(alpha: 0.6)),

          SafeArea(
            child: Column(
              children: [
                // ── Top bar ──────────────────────────────────────────
                _TopBar(
                  onBack: _currentStep > 0
                      ? () => setState(() => _currentStep--)
                      : () => Navigator.pop(context),
                ),

                // ── Progress steps ───────────────────────────────────
                _StepIndicator(currentStep: _currentStep),

                // ── Scrollable content ───────────────────────────────
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          const SizedBox(height: 8),

                          // Step content
                          if (_currentStep == 0)
                            _Step0(
                              nameController: _nameController,
                              emailController: _emailController,
                            ),
                          if (_currentStep == 1)
                            _Step1(
                              passwordController: _passwordController,
                              confirmPasswordController:
                                  _confirmPasswordController,
                              obscurePassword: _obscurePassword,
                              obscureConfirm: _obscureConfirm,
                              agreeToTerms: _agreeToTerms,
                              receiveEmails: _receiveEmails,
                              passwordStrength: _passwordStrength,
                              strengthColor: _strengthColor,
                              strengthLabel: _strengthLabel,
                              onPasswordChanged: _checkPasswordStrength,
                              onObscurePasswordToggle: () => setState(
                                  () => _obscurePassword = !_obscurePassword),
                              onObscureConfirmToggle: () => setState(
                                  () => _obscureConfirm = !_obscureConfirm),
                              onAgreeChanged: (v) =>
                                  setState(() => _agreeToTerms = v ?? false),
                              onReceiveEmailsChanged: (v) =>
                                  setState(() => _receiveEmails = v ?? false),
                            ),
                          if (_currentStep == 2)
                            _Step2(
                              selectedPlan: _selectedPlan,
                              onPlanChanged: (i) =>
                                  setState(() => _selectedPlan = i),
                            ),

                          const SizedBox(height: 28),

                          // ── CTA Button ───────────────────────────────
                          SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: ElevatedButton(
                              onPressed: _isLoading
                                  ? null
                                  : (_currentStep < 2 ? _nextStep : _submit),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFFE50914),
                                disabledBackgroundColor: const Color(0xFFE50914)
                                    .withValues(alpha: 0.4),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(4),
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
                                  : Text(
                                      _currentStep < 2
                                          ? 'Continue'
                                          : 'Start Membership',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                            ),
                          ),

                          const SizedBox(height: 20),

                          // Sign in link
                          RichText(
                            text: TextSpan(
                              style: const TextStyle(
                                  color: Colors.white54, fontSize: 13),
                              children: [
                                const TextSpan(
                                    text: 'Already have an account? '),
                                TextSpan(
                                  text: 'Sign in',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    decoration: TextDecoration.underline,
                                    decorationColor: Colors.white,
                                  ),
                                  recognizer: TapGestureRecognizer()
                                    ..onTap = () =>
                                        Navigator.pushReplacementNamed(
                                            context, '/login'),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 32),
                        ],
                      ),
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

// ═════════════════════════════════════════════════════════════════════════════
// TOP BAR
// ═════════════════════════════════════════════════════════════════════════════

class _TopBar extends StatelessWidget {
  final VoidCallback onBack;
  const _TopBar({required this.onBack});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios_new,
                color: Colors.white, size: 20),
            onPressed: onBack,
          ),
          const Expanded(
            child: Center(
              child: Text(
                'NETFLIX',
                style: TextStyle(
                  color: Color(0xFFE50914),
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 2,
                ),
              ),
            ),
          ),
          const SizedBox(width: 44), // balance the back button
        ],
      ),
    );
  }
}

// ═════════════════════════════════════════════════════════════════════════════
// STEP INDICATOR
// ═════════════════════════════════════════════════════════════════════════════

class _StepIndicator extends StatelessWidget {
  final int currentStep;
  const _StepIndicator({required this.currentStep});

  @override
  Widget build(BuildContext context) {
    final steps = ['Account', 'Security', 'Plan'];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      child: Row(
        children: List.generate(steps.length * 2 - 1, (i) {
          if (i.isOdd) {
            // Connector line
            final stepIndex = i ~/ 2;
            return Expanded(
              child: Container(
                height: 2,
                color: stepIndex < currentStep
                    ? const Color(0xFFE50914)
                    : Colors.white12,
              ),
            );
          }
          final stepIndex = i ~/ 2;
          final isDone = stepIndex < currentStep;
          final isActive = stepIndex == currentStep;
          return Column(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isDone
                      ? const Color(0xFFE50914)
                      : isActive
                          ? Colors.white
                          : Colors.white12,
                ),
                child: Center(
                  child: isDone
                      ? const Icon(Icons.check, color: Colors.white, size: 16)
                      : Text(
                          '${stepIndex + 1}',
                          style: TextStyle(
                            color: isActive ? Colors.black : Colors.white38,
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                steps[stepIndex],
                style: TextStyle(
                  color: isActive || isDone ? Colors.white : Colors.white30,
                  fontSize: 10,
                  fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}

// ═════════════════════════════════════════════════════════════════════════════
// STEP 0 — Name & Email
// ═════════════════════════════════════════════════════════════════════════════

class _Step0 extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController emailController;

  const _Step0({
    required this.nameController,
    required this.emailController,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Create your account',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'Just a few steps to start watching.',
          style: TextStyle(color: Colors.white54, fontSize: 14),
        ),
        const SizedBox(height: 28),

        // Full name
        _AuthInputField(
          controller: nameController,
          label: 'Full name',
          prefixIcon: Icons.person_outline,
          keyboardType: TextInputType.name,
          textCapitalization: TextCapitalization.words,
          validator: (v) {
            if (v == null || v.trim().isEmpty) {
              return 'Please enter your full name';
            }
            if (v.trim().length < 2) {
              return 'Name must be at least 2 characters';
            }
            return null;
          },
        ),
        const SizedBox(height: 16),

        // Email
        _AuthInputField(
          controller: emailController,
          label: 'Email address',
          prefixIcon: Icons.email_outlined,
          keyboardType: TextInputType.emailAddress,
          validator: (v) {
            if (v == null || v.trim().isEmpty) {
              return 'Please enter your email address';
            }
            if (!RegExp(r'^[\w\-.]+@([\w\-]+\.)+[\w\-]{2,4}$')
                .hasMatch(v.trim())) {
              return 'Enter a valid email address';
            }
            return null;
          },
        ),
        const SizedBox(height: 16),

        // Info card
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
          ),
          child: const Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.lock_outline, color: Colors.white38, size: 18),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Your info is safe with us. We use it only to manage your account.',
                  style: TextStyle(
                      color: Colors.white38, fontSize: 12, height: 1.4),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ═════════════════════════════════════════════════════════════════════════════
// STEP 1 — Password & Terms
// ═════════════════════════════════════════════════════════════════════════════

class _Step1 extends StatelessWidget {
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;
  final bool obscurePassword;
  final bool obscureConfirm;
  final bool agreeToTerms;
  final bool receiveEmails;
  final int passwordStrength;
  final Color strengthColor;
  final String strengthLabel;
  final ValueChanged<String> onPasswordChanged;
  final VoidCallback onObscurePasswordToggle;
  final VoidCallback onObscureConfirmToggle;
  final ValueChanged<bool?> onAgreeChanged;
  final ValueChanged<bool?> onReceiveEmailsChanged;

  const _Step1({
    required this.passwordController,
    required this.confirmPasswordController,
    required this.obscurePassword,
    required this.obscureConfirm,
    required this.agreeToTerms,
    required this.receiveEmails,
    required this.passwordStrength,
    required this.strengthColor,
    required this.strengthLabel,
    required this.onPasswordChanged,
    required this.onObscurePasswordToggle,
    required this.onObscureConfirmToggle,
    required this.onAgreeChanged,
    required this.onReceiveEmailsChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Create a password',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'Make it strong — at least 6 characters.',
          style: TextStyle(color: Colors.white54, fontSize: 14),
        ),
        const SizedBox(height: 28),

        // Password field
        _AuthInputField(
          controller: passwordController,
          label: 'Password',
          prefixIcon: Icons.lock_outline,
          obscureText: obscurePassword,
          onChanged: onPasswordChanged,
          suffixIcon: IconButton(
            icon: Icon(
              obscurePassword
                  ? Icons.visibility_off_outlined
                  : Icons.visibility_outlined,
              color: Colors.white54,
              size: 20,
            ),
            onPressed: onObscurePasswordToggle,
          ),
          validator: (v) {
            if (v == null || v.isEmpty) return 'Please enter a password';
            if (v.length < 6) return 'Password must be at least 6 characters';
            return null;
          },
        ),

        // Password strength bar
        if (passwordStrength > 0) ...[
          const SizedBox(height: 10),
          Row(
            children: [
              ...List.generate(3, (i) {
                return Expanded(
                  child: Container(
                    margin: EdgeInsets.only(right: i < 2 ? 4 : 0),
                    height: 4,
                    decoration: BoxDecoration(
                      color:
                          i < passwordStrength ? strengthColor : Colors.white12,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                );
              }),
              const SizedBox(width: 10),
              Text(
                strengthLabel,
                style: TextStyle(
                  color: strengthColor,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),

          // Password tips
          const SizedBox(height: 8),
          const Text(
            'Use 8+ chars, uppercase, numbers & symbols for a strong password.',
            style: TextStyle(color: Colors.white30, fontSize: 11, height: 1.4),
          ),
        ],

        const SizedBox(height: 16),

        // Confirm password
        _AuthInputField(
          controller: confirmPasswordController,
          label: 'Confirm password',
          prefixIcon: Icons.lock_outline,
          obscureText: obscureConfirm,
          suffixIcon: IconButton(
            icon: Icon(
              obscureConfirm
                  ? Icons.visibility_off_outlined
                  : Icons.visibility_outlined,
              color: Colors.white54,
              size: 20,
            ),
            onPressed: onObscureConfirmToggle,
          ),
          validator: (v) {
            if (v == null || v.isEmpty) return 'Please confirm your password';
            if (v != passwordController.text) return 'Passwords do not match';
            return null;
          },
        ),

        const SizedBox(height: 24),

        // Terms checkbox
        _CheckboxTile(
          value: agreeToTerms,
          onChanged: onAgreeChanged,
          label: 'I agree to the ',
          linkLabel: 'Terms of Use and Privacy Policy',
          isRequired: true,
        ),
        const SizedBox(height: 12),

        // Email checkbox
        _CheckboxTile(
          value: receiveEmails,
          onChanged: onReceiveEmailsChanged,
          label: 'Send me Netflix updates, recommendations and promotions.',
          isRequired: false,
        ),
      ],
    );
  }
}

// ═════════════════════════════════════════════════════════════════════════════
// STEP 2 — Plan Selection
// ═════════════════════════════════════════════════════════════════════════════

class _Step2 extends StatelessWidget {
  final int selectedPlan;
  final ValueChanged<int> onPlanChanged;

  const _Step2({
    required this.selectedPlan,
    required this.onPlanChanged,
  });

  static const List<_PlanData> plans = [
    _PlanData(
      name: 'Standard\nwith ads',
      price: 'Rp65.000/mo',
      quality: '1080p Full HD',
      devices: '2 devices',
      downloads: false,
      color: Color(0xFF1A3A5C),
    ),
    _PlanData(
      name: 'Standard',
      price: 'Rp120.000/mo',
      quality: '1080p Full HD',
      devices: '2 devices',
      downloads: true,
      color: Color(0xFF1A1A4A),
    ),
    _PlanData(
      name: 'Premium',
      price: 'Rp186.000/mo',
      quality: '4K Ultra HD',
      devices: '4 devices',
      downloads: true,
      color: Color(0xFF3A1A1A),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Choose your plan',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'Flexible. Cancel anytime.',
          style: TextStyle(color: Colors.white54, fontSize: 14),
        ),
        const SizedBox(height: 24),

        // Plan cards
        ...List.generate(plans.length, (i) {
          final plan = plans[i];
          final isSelected = selectedPlan == i;
          return GestureDetector(
            onTap: () => onPlanChanged(i),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isSelected
                    ? plan.color.withValues(alpha: 0.9)
                    : Colors.white.withValues(alpha: 0.04),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: isSelected
                      ? const Color(0xFFE50914)
                      : Colors.white.withValues(alpha: 0.1),
                  width: isSelected ? 1.5 : 0.8,
                ),
              ),
              child: Row(
                children: [
                  // Radio indicator
                  Container(
                    width: 22,
                    height: 22,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isSelected
                            ? const Color(0xFFE50914)
                            : Colors.white38,
                        width: 1.5,
                      ),
                    ),
                    child: isSelected
                        ? Center(
                            child: Container(
                              width: 12,
                              height: 12,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: Color(0xFFE50914),
                              ),
                            ),
                          )
                        : null,
                  ),
                  const SizedBox(width: 14),

                  // Plan details
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              plan.name,
                              style: TextStyle(
                                color:
                                    isSelected ? Colors.white : Colors.white70,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                height: 1.2,
                              ),
                            ),
                            Text(
                              plan.price,
                              style: TextStyle(
                                color:
                                    isSelected ? Colors.white : Colors.white54,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 4,
                          children: [
                            _PlanBadge(label: plan.quality, active: isSelected),
                            _PlanBadge(label: plan.devices, active: isSelected),
                            if (plan.downloads)
                              _PlanBadge(
                                  label: 'Downloads', active: isSelected),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        }),

        const SizedBox(height: 8),

        // Cancel note
        const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.info_outline, color: Colors.white30, size: 14),
            SizedBox(width: 6),
            Text(
              'Cancel or switch plans anytime.',
              style: TextStyle(color: Colors.white30, fontSize: 12),
            ),
          ],
        ),
      ],
    );
  }
}

// ═════════════════════════════════════════════════════════════════════════════
// REUSABLE WIDGETS
// ═════════════════════════════════════════════════════════════════════════════

class _AuthInputField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final IconData prefixIcon;
  final TextInputType keyboardType;
  final TextCapitalization textCapitalization;
  final bool obscureText;
  final Widget? suffixIcon;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onChanged;

  const _AuthInputField({
    required this.controller,
    required this.label,
    required this.prefixIcon,
    this.keyboardType = TextInputType.text,
    this.textCapitalization = TextCapitalization.none,
    this.obscureText = false,
    this.suffixIcon,
    this.validator,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      textCapitalization: textCapitalization,
      obscureText: obscureText,
      validator: validator,
      onChanged: onChanged,
      style: const TextStyle(color: Colors.white, fontSize: 14),
      cursorColor: Colors.white,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white54, fontSize: 14),
        floatingLabelStyle:
            const TextStyle(color: Colors.white70, fontSize: 12),
        prefixIcon: Icon(prefixIcon, color: Colors.white38, size: 20),
        suffixIcon: suffixIcon,
        filled: true,
        fillColor: Colors.white.withValues(alpha: 0.07),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.15)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.15)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: const BorderSide(color: Colors.white54),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: const BorderSide(color: Color(0xFFE50914)),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: const BorderSide(color: Color(0xFFE50914)),
        ),
        errorStyle: const TextStyle(color: Color(0xFFFF6B6B), fontSize: 11),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
    );
  }
}

class _CheckboxTile extends StatelessWidget {
  final bool value;
  final ValueChanged<bool?> onChanged;
  final String label;
  final String? linkLabel;
  final bool isRequired;

  const _CheckboxTile({
    required this.value,
    required this.onChanged,
    required this.label,
    this.linkLabel,
    required this.isRequired,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 24,
            height: 24,
            child: Checkbox(
              value: value,
              onChanged: onChanged,
              activeColor: const Color(0xFFE50914),
              checkColor: Colors.white,
              side: BorderSide(
                color: Colors.white.withValues(alpha: 0.3),
                width: 1.2,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(3),
              ),
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 2),
              child: linkLabel != null
                  ? RichText(
                      text: TextSpan(
                        style: const TextStyle(
                            color: Colors.white60, fontSize: 13, height: 1.4),
                        children: [
                          TextSpan(text: label),
                          TextSpan(
                            text: linkLabel,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              decoration: TextDecoration.underline,
                              decorationColor: Colors.white,
                            ),
                          ),
                          if (isRequired)
                            const TextSpan(
                              text: ' *',
                              style: TextStyle(color: Color(0xFFE50914)),
                            ),
                        ],
                      ),
                    )
                  : Text(
                      label,
                      style: const TextStyle(
                          color: Colors.white60, fontSize: 13, height: 1.4),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PlanBadge extends StatelessWidget {
  final String label;
  final bool active;
  const _PlanBadge({required this.label, required this.active});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: active
            ? Colors.white.withValues(alpha: 0.12)
            : Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: active ? Colors.white70 : Colors.white30,
          fontSize: 11,
        ),
      ),
    );
  }
}

// Data class for plans
class _PlanData {
  final String name;
  final String price;
  final String quality;
  final String devices;
  final bool downloads;
  final Color color;

  const _PlanData({
    required this.name,
    required this.price,
    required this.quality,
    required this.devices,
    required this.downloads,
    required this.color,
  });
}
