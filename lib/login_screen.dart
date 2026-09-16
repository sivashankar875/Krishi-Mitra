import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'otp_screen.dart';

import '../widgets/auth_background.dart';
import '../widgets/auth_card.dart';
import '../widgets/responsive_layout.dart';

// Shared color palette
const kWheat = Color(0xFFFBF6EC);
const kLeaf = Color(0xFF3F7D3A);
const kLeafDark = Color(0xFF2A5A26);
const kSage = Color(0xFF8FAE7B);
const kTerracotta = Color(0xFFC1662F);
const kTerracottaDark = Color(0xFFA1531F);
const kLine = Color(0xFFE0DACD);
const kSubtleText = Color(0xFF6B6458);

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _phoneController =
      TextEditingController();

  bool _sending = false;

  bool get _isValidPhone =>
      _phoneController.text.trim().length == 10;

  Future<void> _sendOtp() async {
    setState(() {
      _sending = true;
    });

    // Temporary OTP simulation.
    // Replace this with your real API/Firebase OTP later.
    await Future.delayed(
      const Duration(milliseconds: 600),
    );

    if (!mounted) return;

    setState(() {
      _sending = false;
    });

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => OtpScreen(
          phoneNumber:
              '+91 ${_phoneController.text.trim()}',
        ),
      ),
    );
  }

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kWheat,
      body: AuthBackground(
        imagePath: 'assets/images/login_bg.png',
        child: ResponsiveLayout(
          mobile: _buildResponsiveContent(context, false),
          tablet: _buildResponsiveContent(context, false),
          desktop: _buildResponsiveContent(context, true),
        ),
      ),
    );
  }

  Widget _buildResponsiveContent(
    BuildContext context,
    bool isDesktop,
  ) {
    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: isDesktop ? 40 : 16,
          vertical: 24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildLogo(isDesktop),

            SizedBox(
              height: isDesktop ? 28 : 18,
            ),

            AuthCard(
              child: _buildLoginForm(isDesktop),
            ),

            const SizedBox(height: 16),

            _buildSecurityText(isDesktop),
          ],
        ),
      ),
    );
  }

  Widget _buildLogo(bool isDesktop) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          'assets/icon/app_icon.png',
          height: isDesktop ? 100 : 70,
          width: isDesktop ? 100 : 70,
          fit: BoxFit.contain,
          filterQuality: FilterQuality.high,
          errorBuilder: (context, error, stackTrace) {
            return Icon(
              Icons.eco,
              size: isDesktop ? 100 : 70,
              color: kLeafDark,
            );
          },
        ),

        const SizedBox(height: 8),

        Text(
          'BhoomiQ',
          style: TextStyle(
            fontSize: isDesktop ? 38 : 28,
            fontWeight: FontWeight.bold,
            color: kLeafDark,
          ),
        ),

        const SizedBox(height: 3),

        Text(
          'Your Field. Your Friend.',
          style: TextStyle(
            fontSize: isDesktop ? 16 : 12.5,
            color: kLeafDark,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildLoginForm(bool isDesktop) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              '🌱',
              style: TextStyle(
                fontSize: isDesktop ? 22 : 18,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              'Welcome back!',
              style: TextStyle(
                fontSize: isDesktop ? 20 : 17,
                fontWeight: FontWeight.w700,
                color: Colors.black87,
              ),
            ),
          ],
        ),

        const SizedBox(height: 6),

        Text(
          'Enter your phone number to get a one-time code.',
          style: TextStyle(
            fontSize: isDesktop ? 14 : 12,
            color: kSubtleText,
          ),
        ),

        SizedBox(
          height: isDesktop ? 20 : 16,
        ),

        _buildPhoneField(isDesktop),

        SizedBox(
          height: isDesktop ? 18 : 14,
        ),

        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed:
                _isValidPhone && !_sending
                    ? _sendOtp
                    : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: kLeafDark,
              disabledBackgroundColor:
                  kLeafDark.withValues(alpha: 0.40),
              foregroundColor: Colors.white,
              elevation: 0,
              padding: EdgeInsets.symmetric(
                vertical: isDesktop ? 15 : 13,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: _sending
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2.5,
                    ),
                  )
                : Row(
                    mainAxisAlignment:
                        MainAxisAlignment.center,
                    children: [
                      Text(
                        'Send OTP',
                        style: TextStyle(
                          fontSize:
                              isDesktop ? 16 : 14.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(
                        Icons.arrow_forward,
                        size: isDesktop ? 18 : 16,
                      ),
                    ],
                  ),
          ),
        ),
      ],
    );
  }

  Widget _buildPhoneField(bool isDesktop) {
    return Container(
      height: isDesktop ? 52 : 48,
      decoration: BoxDecoration(
        border: Border.all(
          color: kLine,
          width: 1.2,
        ),
        borderRadius: BorderRadius.circular(14),
        color: Colors.white,
      ),
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
            ),
            child: Text(
              '🇮🇳 +91',
              style: TextStyle(
                fontSize: isDesktop ? 15 : 13.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          Container(
            width: 1,
            height: 26,
            color: kLine,
          ),

          Expanded(
            child: TextField(
              controller: _phoneController,
              keyboardType: TextInputType.number,
              maxLength: 10,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
              ],
              onChanged: (_) {
                setState(() {});
              },
              decoration: const InputDecoration(
                counterText: '',
                border: InputBorder.none,
                hintText: '98765 43210',
                contentPadding:
                    EdgeInsets.symmetric(
                  horizontal: 12,
                ),
              ),
              style: TextStyle(
                fontSize: isDesktop ? 16 : 14.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSecurityText(bool isDesktop) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment:
              MainAxisAlignment.center,
          children: [
            Icon(
              Icons.shield_outlined,
              size: isDesktop ? 16 : 13,
              color: kLeaf,
            ),
            const SizedBox(width: 6),
            Text(
              'Your number is safe with us.',
              style: TextStyle(
                fontSize:
                    isDesktop ? 12.5 : 10.5,
                color: kLeaf,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),

        const SizedBox(height: 5),

        Text(
          'By continuing, you agree to receive an SMS code.',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: isDesktop ? 11.5 : 9.5,
            color: kSubtleText,
          ),
        ),
      ],
    );
  }
}