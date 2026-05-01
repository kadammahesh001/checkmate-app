import 'dart:math';
import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import '../utils/constants.dart';

/// ─── Celebration Overlay ────────────────────────────────────────────────────
/// Full-screen confetti + congratulations message shown when all tasks done.
class CelebrationOverlay extends StatefulWidget {
  final VoidCallback onDismiss;
  const CelebrationOverlay({super.key, required this.onDismiss});

  @override
  State<CelebrationOverlay> createState() => _CelebrationOverlayState();
}

class _CelebrationOverlayState extends State<CelebrationOverlay>
    with SingleTickerProviderStateMixin {
  late ConfettiController _confettiCtrl;
  late AnimationController _animCtrl;
  late Animation<double> _scaleAnim;
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _confettiCtrl = ConfettiController(duration: const Duration(seconds: 3));
    _animCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 800));
    _scaleAnim = Tween<double>(begin: 0.3, end: 1.0).animate(
      CurvedAnimation(parent: _animCtrl, curve: Curves.elasticOut));
    _fadeAnim = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animCtrl, curve: Curves.easeIn));
    _confettiCtrl.play();
    _animCtrl.forward();
  }

  @override
  void dispose() {
    _confettiCtrl.dispose();
    _animCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onDismiss,
      child: Container(
        color: Colors.black.withOpacity(0.85),
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Confetti from top center
            Align(
              alignment: Alignment.topCenter,
              child: ConfettiWidget(
                confettiController: _confettiCtrl,
                blastDirection: pi / 2,
                maxBlastForce: 15, minBlastForce: 5,
                emissionFrequency: 0.06,
                numberOfParticles: 20,
                gravity: 0.15,
                shouldLoop: false,
                colors: const [
                  AppColors.gold, AppColors.goldLight, AppColors.goldDark,
                  Colors.amber, Colors.orangeAccent, Colors.white,
                ],
              ),
            ),
            // Message
            FadeTransition(
              opacity: _fadeAnim,
              child: ScaleTransition(
                scale: _scaleAnim,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Glowing checkmark
                    Container(
                      width: 100, height: 100,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(colors: [
                          AppColors.gold.withOpacity(0.3), Colors.transparent]),
                      ),
                      child: const Icon(Icons.check_circle_rounded, size: 80, color: AppColors.gold),
                    ),
                    const SizedBox(height: 24),
                    const Text(AppStrings.allCompleted,
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AppColors.gold, fontSize: 28, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    Text('Tap anywhere to dismiss',
                      style: TextStyle(color: AppColors.textMuted, fontSize: 14)),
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
