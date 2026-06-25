import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'otp_screen.dart';

// ── Shared design tokens (imported by otp_screen.dart) ────────────
const Color kWheat          = Color(0xFFFFF8ED);
const Color kLeaf           = Color(0xFF4A7C59);
const Color kLeafDark       = Color(0xFF2F5233);
const Color kSage           = Color(0xFF8AAF91);
const Color kTerracotta     = Color(0xFFBC5A2E);
const Color kTerracottaDark = Color(0xFF9B4E22);
const Color kLine           = Color(0xFFDDE3D5);
const Color kSubtleText     = Color(0xFF8A8F85);

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _phoneController = TextEditingController();
  bool _sending = false;

  bool get _isValidPhone => _phoneController.text.trim().length == 10;

  Future<void> _sendOtp() async {
    if (!_isValidPhone) return;
    setState(() => _sending = true);

    await Future.delayed(const Duration(milliseconds: 600));

    if (!mounted) return;
    setState(() => _sending = false);

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => OtpScreen(
          phoneNumber: '+91 ${_phoneController.text.trim()}',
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
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF15291F),
              Color(0xFF2F5233),
              Color(0xFFB87333),
            ],
            stops: [0.0, 0.55, 1.0],
          ),
        ),
        child: Stack(
          children: [
            Positioned.fill(
              child: CustomPaint(painter: _FieldBandsPainter()),
            ),
            Positioned.fill(
              child: IgnorePointer(
                child: Stack(
                  children: [
                    Center(
                      child: Transform.translate(
                        offset: const Offset(0, 60),
                        child: Transform.rotate(
                          angle: -0.21,
                          child: _GlowWord(opacity: 0.10, blur: 6),
                        ),
                      ),
                    ),
                    Center(
                      child: Transform.rotate(
                        angle: -0.21,
                        child: _GlowWord(opacity: 0.16, blur: 3),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                child: Column(
                  children: [
                    const SizedBox(height: 28),
                    const _Brand(),
                    const SizedBox(height: 36),
                    _GlassCard(
                      phoneController: _phoneController,
                      isValidPhone: _isValidPhone,
                      sending: _sending,
                      onSendOtp: _sendOtp,
                      onChanged: () => setState(() {}),
                    ),
                    const SizedBox(height: 20),
                    const _TrustNote(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GlowWord extends StatelessWidget {
  final double opacity;
  final double blur;
  const _GlowWord({required this.opacity, required this.blur});

  @override
  Widget build(BuildContext context) {
    return Text(
      "Krishi Mitra",
      style: GoogleFonts.baloo2(
        fontSize: 92,
        fontWeight: FontWeight.w800,
        letterSpacing: -2,
        color: const Color(0xFFFFEBB4).withValues(alpha: opacity),
        shadows: [
          Shadow(
            color: const Color(0xFFFFD27A).withValues(alpha: 0.35),
            blurRadius: 40,
          ),
          Shadow(
            color: const Color(0xFFFFC878).withValues(alpha: 0.25),
            blurRadius: 90,
          ),
        ],
      ),
    );
  }
}

class _Brand extends StatelessWidget {
  const _Brand();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 96,
          height: 96,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const RadialGradient(
              center: Alignment(-0.3, -0.4),
              colors: [
                Color(0xFFFFF3DC),
                Color(0xFFFFE3A8),
                Color(0xFFF4C868),
              ],
              stops: [0.0, 0.6, 1.0],
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFFFDC8C).withValues(alpha: 0.45),
                blurRadius: 40,
                spreadRadius: 2,
              ),
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.25),
                blurRadius: 16,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Center(
            child: SizedBox(
              width: 58,
              height: 58,
              child: CustomPaint(painter: _FarmerMascotPainter()),
            ),
          ),
        ),
        const SizedBox(height: 20),
        Text(
          "Krishi Mitra",
          style: GoogleFonts.baloo2(
            fontSize: 32,
            fontWeight: FontWeight.w800,
            color: Colors.white,
            letterSpacing: -1,
            shadows: [
              Shadow(color: Colors.black.withValues(alpha: 0.3), blurRadius: 16),
              Shadow(color: const Color(0xFFFFDC96).withValues(alpha: 0.4), blurRadius: 24),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text(
          "Your field. Your friend.",
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.white.withValues(alpha: 0.85),
          ),
        ),
      ],
    );
  }
}

class _GlassCard extends StatelessWidget {
  final TextEditingController phoneController;
  final bool isValidPhone;
  final bool sending;
  final VoidCallback onSendOtp;
  final VoidCallback onChanged;

  const _GlassCard({
    required this.phoneController,
    required this.isValidPhone,
    required this.sending,
    required this.onSendOtp,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 30, 24, 26),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.97),
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.25),
            blurRadius: 30,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Welcome back",
            style: GoogleFonts.baloo2(
              fontSize: 21,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF15291F),
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            "Enter your phone number to get a one-time code.",
            style: TextStyle(fontSize: 13.5, color: Color(0xFF6B6F66), height: 1.4),
          ),
          const SizedBox(height: 24),
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFFF4F5F1),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFE3E5DD), width: 1.4),
            ),
            child: Row(
              children: [
                Container(
                  height: 54,
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: const Row(
                    children: [
                      Text("🇮🇳", style: TextStyle(fontSize: 16)),
                      SizedBox(width: 6),
                      Text(
                        "+91",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF15291F),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(width: 1.4, height: 26, color: const Color(0xFFE3E5DD)),
                Expanded(
                  child: TextField(
                    controller: phoneController,
                    keyboardType: TextInputType.phone,
                    maxLength: 10,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF15291F),
                    ),
                    decoration: const InputDecoration(
                      counterText: '',
                      hintText: "98765 43210",
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(horizontal: 14),
                    ),
                    onChanged: (_) => onChanged(),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: isValidPhone && !sending ? onSendOtp : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2F5233),
                disabledBackgroundColor: const Color(0xFF2F5233).withValues(alpha: 0.35),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                elevation: 0,
              ),
              child: sending
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2.4),
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Send OTP",
                          style: GoogleFonts.baloo2(fontSize: 15.5, fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(width: 8),
                        const Icon(Icons.arrow_forward, size: 17),
                      ],
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TrustNote extends StatelessWidget {
  const _TrustNote();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          "By continuing, you agree to receive an SMS code.",
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 12, color: Colors.white.withValues(alpha: 0.8)),
        ),
        const SizedBox(height: 14),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.shield_outlined, size: 14, color: Colors.white.withValues(alpha: 0.75)),
            const SizedBox(width: 6),
            Text(
              "Your number is safe with us",
              style: TextStyle(fontSize: 12, color: Colors.white.withValues(alpha: 0.8)),
            ),
          ],
        ),
      ],
    );
  }
}

class _FieldBandsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.035)
      ..style = PaintingStyle.fill;

    const bandWidth = 70.0;
    final diagonal = size.width + size.height;
    double x = -size.height;

    while (x < diagonal) {
      final path = Path()
        ..moveTo(x, 0)
        ..lineTo(x + bandWidth, 0)
        ..lineTo(x + bandWidth - size.height, size.height)
        ..lineTo(x - size.height, size.height)
        ..close();
      canvas.drawPath(path, paint);
      x += bandWidth * 2.2;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _FarmerMascotPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final facePaint = Paint()..color = const Color(0xFFD98E4A);
    final hatBrimPaint = Paint()..color = const Color(0xFFE8B765);
    final hatCrownPaint = Paint()..color = const Color(0xFFD9A04E);
    final hatLinePaint = Paint()
      ..color = const Color(0xFFB9803A).withValues(alpha: 0.5)
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.02;
    final featurePaint = Paint()
      ..color = const Color(0xFF5A3018)
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.026
      ..strokeCap = StrokeCap.round;
    final cheekPaint = Paint()..color = const Color(0xFFF2A878).withValues(alpha: 0.55);

    canvas.drawOval(
      Rect.fromCenter(center: Offset(w * 0.5, h * 0.5), width: w * 0.56, height: h * 0.52),
      facePaint,
    );
    canvas.drawOval(
      Rect.fromCenter(center: Offset(w * 0.5, h * 0.38), width: w * 0.8, height: h * 0.16),
      hatBrimPaint,
    );

    final crown = Path()
      ..moveTo(w * 0.28, h * 0.38)
      ..quadraticBezierTo(w * 0.5, h * 0.12, w * 0.72, h * 0.38)
      ..quadraticBezierTo(w * 0.5, h * 0.26, w * 0.28, h * 0.38)
      ..close();
    canvas.drawPath(crown, hatCrownPaint);
    canvas.drawLine(Offset(w * 0.28, h * 0.38), Offset(w * 0.72, h * 0.38), hatLinePaint);

    final leftEye = Path()
      ..moveTo(w * 0.38, h * 0.52)
      ..quadraticBezierTo(w * 0.42, h * 0.48, w * 0.46, h * 0.52);
    final rightEye = Path()
      ..moveTo(w * 0.54, h * 0.52)
      ..quadraticBezierTo(w * 0.58, h * 0.48, w * 0.62, h * 0.52);
    canvas.drawPath(leftEye, featurePaint);
    canvas.drawPath(rightEye, featurePaint);

    final smile = Path()
      ..moveTo(w * 0.40, h * 0.61)
      ..quadraticBezierTo(w * 0.5, h * 0.70, w * 0.60, h * 0.61);
    canvas.drawPath(smile, featurePaint);

    canvas.drawCircle(Offset(w * 0.36, h * 0.58), w * 0.035, cheekPaint);
    canvas.drawCircle(Offset(w * 0.64, h * 0.58), w * 0.035, cheekPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
