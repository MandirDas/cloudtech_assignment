import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class AnimatedErrorCharacter extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const AnimatedErrorCharacter({
    super.key,
    required this.message,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildRobot(),
          const SizedBox(height: 32),
          Text(
            'Oh no!',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
          ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.2, end: 0),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40.0),
            child: Text(
              message,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Colors.grey[600],
                  ),
            ),
          ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.1, end: 0),
          const SizedBox(height: 32),
          ElevatedButton.icon(
            onPressed: onRetry,
            icon: const Icon(Icons.refresh),
            label: const Text('Try Again'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              backgroundColor: Theme.of(context).colorScheme.primary,
              foregroundColor: Theme.of(context).colorScheme.onPrimary,
            ),
          ).animate().fadeIn(delay: 400.ms).scale(),
        ],
      ),
    );
  }

  Widget _buildRobot() {
    return SizedBox(
      width: 150,
      height: 150,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Antenna
          Positioned(
            top: 0,
            child: Container(
              width: 6,
              height: 30,
              decoration: BoxDecoration(
                color: Colors.grey[400],
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ).animate(onPlay: (controller) => controller.repeat(reverse: true))
           .slideY(begin: 0, end: 0.1, duration: 1.seconds, curve: Curves.easeInOut),
           
          // Antenna bulb
          Positioned(
            top: -5,
            child: Container(
              width: 16,
              height: 16,
              decoration: const BoxDecoration(
                color: Colors.redAccent,
                shape: BoxShape.circle,
              ),
            ),
          ).animate(onPlay: (controller) => controller.repeat(reverse: true))
           .slideY(begin: 0, end: 0.2, duration: 1.seconds, curve: Curves.easeInOut)
           .tint(color: Colors.orange, duration: 500.ms),

          // Head
          Positioned(
            bottom: 20,
            child: Container(
              width: 100,
              height: 80,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.grey[400]!, width: 3),
              ),
            ),
          )
          .animate(onPlay: (controller) => controller.repeat(reverse: true))
          .shake(hz: 2, offset: const Offset(4, 0), rotation: 0.05, duration: 2.seconds),

          // Eyes Container
          Positioned(
            top: 60,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildEye(),
                const SizedBox(width: 24),
                _buildEye(),
              ],
            ),
          )
          .animate(onPlay: (controller) => controller.repeat(reverse: true))
          .shake(hz: 2, offset: const Offset(4, 0), rotation: 0.05, duration: 2.seconds),
          
          // Mouth (Sad / Zigzag)
          Positioned(
            bottom: 40,
            child: Container(
              width: 40,
              height: 6,
              decoration: BoxDecoration(
                color: Colors.grey[500],
                borderRadius: BorderRadius.circular(4),
              ),
            )
            .animate(onPlay: (controller) => controller.repeat(reverse: true))
            .shake(hz: 2, offset: const Offset(4, 0), rotation: 0.05, duration: 2.seconds)
            .scaleXY(begin: 1.0, end: 0.8, duration: 500.ms),
          ),
        ],
      ),
    );
  }

  Widget _buildEye() {
    return Container(
      width: 16,
      height: 16,
      decoration: BoxDecoration(
        color: Colors.grey[800],
        shape: BoxShape.circle,
      ),
    )
    .animate(onPlay: (controller) => controller.repeat(reverse: true))
    .scale(begin: const Offset(1, 1), end: const Offset(1, 0.2), duration: 2.seconds, curve: Curves.bounceInOut);
  }
}
