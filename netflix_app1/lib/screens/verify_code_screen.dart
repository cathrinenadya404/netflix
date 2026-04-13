import 'package:flutter/material.dart';
import '../utils/netflix_colors.dart';
import '../widgets/netflix_logo.dart';
import '../widgets/shared_widgets.dart';
import 'profile_screen.dart';

class VerifyCodeScreen extends StatefulWidget {
  final String email;
  const VerifyCodeScreen({super.key, required this.email});

  @override
  State<VerifyCodeScreen> createState() => _VerifyCodeScreenState();
}

class _VerifyCodeScreenState extends State<VerifyCodeScreen> {
  final List<String> _digits = ['', '', '', ''];
  bool _helpExpanded = false;

  void _onKeyTap(String digit) {
    for (int i = 0; i < 4; i++) {
      if (_digits[i].isEmpty) {
        setState(() => _digits[i] = digit);
        if (i == 3) {
          Future.delayed(const Duration(milliseconds: 300), () {
            if (mounted) {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const ProfileScreen()),
                (route) => false,
              );
            }
          });
        }
        break;
      }
    }
  }

  void _onDelete() {
    for (int i = 3; i >= 0; i--) {
      if (_digits[i].isNotEmpty) {
        setState(() => _digits[i] = '');
        break;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: NetflixColors.black,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios,
                        color: Colors.white, size: 20),
                    onPressed: () => Navigator.pop(context),
                    padding: EdgeInsets.zero,
                  ),
                  const SizedBox(width: 4),
                  const NetflixLogo(),
                ],
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 28),
                        const Text(
                          'Enter the code we sent to\nyour email',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 26,
                            fontWeight: FontWeight.w800,
                            height: 1.25,
                          ),
                        ),
                        const SizedBox(height: 28),
                        // Email row
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 14),
                          decoration: BoxDecoration(
                            color: NetflixColors.inputBg,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                widget.email,
                                style: const TextStyle(
                                    color: Colors.white, fontSize: 16),
                              ),
                              GestureDetector(
                                onTap: () => Navigator.pop(context),
                                child: const Text(
                                  'Change',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    decoration: TextDecoration.underline,
                                    decorationColor: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 28),
                        // Code boxes
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(4, (i) {
                            final filled = _digits[i].isNotEmpty;
                            return Container(
                              margin: const EdgeInsets.symmetric(horizontal: 8),
                              width: 62,
                              height: 72,
                              decoration: BoxDecoration(
                                color: NetflixColors.inputBg,
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(
                                  color: filled
                                      ? Colors.white.withOpacity(0.7)
                                      : Colors.white.withOpacity(0.3),
                                  width: filled ? 2 : 1,
                                ),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                _digits[i],
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 28,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            );
                          }),
                        ),
                        const SizedBox(height: 20),
                        const Text(
                          'This code will expire in 15 minutes.',
                          style: TextStyle(
                              color: NetflixColors.lightGrey, fontSize: 14),
                        ),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            const Text(
                              "Didn't get a code? ",
                              style: TextStyle(
                                  color: NetflixColors.lightGrey, fontSize: 14),
                            ),
                            GestureDetector(
                              onTap: () {},
                              child: const Text(
                                'Resend code.',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  decoration: TextDecoration.underline,
                                  decorationColor: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 28),
                        NetflixHelpSection(
                          expanded: _helpExpanded,
                          onToggle: () =>
                              setState(() => _helpExpanded = !_helpExpanded),
                          links: const [
                            "I can't access this email at the moment",
                            'Use password instead',
                            'Learn more about sign-in',
                          ],
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  // Custom numpad
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                    child: _NumPad(onDigit: _onKeyTap, onDelete: _onDelete),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NumPad extends StatelessWidget {
  final void Function(String) onDigit;
  final VoidCallback onDelete;

  const _NumPad({required this.onDigit, required this.onDelete});

  static const _letters = {
    '2': 'ABC',
    '3': 'DEF',
    '4': 'GHI',
    '5': 'JKL',
    '6': 'MNO',
    '7': 'PQRS',
    '8': 'TUV',
    '9': 'WXYZ',
  };

  @override
  Widget build(BuildContext context) {
    final rows = [
      ['1', '2', '3'],
      ['4', '5', '6'],
      ['7', '8', '9'],
      ['', '0', 'del'],
    ];

    return Column(
      children: rows.map((row) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            children: row.map((key) {
              if (key.isEmpty) return const Expanded(child: SizedBox());
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: GestureDetector(
                    onTap: () => key == 'del' ? onDelete() : onDigit(key),
                    child: Container(
                      height: 56,
                      decoration: BoxDecoration(
                        color: const Color(0xFF2A2A2A),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      alignment: Alignment.center,
                      child: key == 'del'
                          ? const Icon(Icons.backspace_outlined,
                              color: Colors.white, size: 22)
                          : Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  key,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 24,
                                    fontWeight: FontWeight.w300,
                                  ),
                                ),
                                if (_letters[key] != null)
                                  Text(
                                    _letters[key]!,
                                    style: const TextStyle(
                                      color: NetflixColors.lightGrey,
                                      fontSize: 9,
                                      letterSpacing: 1.5,
                                    ),
                                  ),
                              ],
                            ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        );
      }).toList(),
    );
  }
}
