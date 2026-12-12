import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'widgets/kremlin_illustration.dart';

/// Ilova ochilgandagi ekran (splash).
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key, this.onStart, this.onLogin});

  /// "Boshlash" tugmasi bosilganda.
  final VoidCallback? onStart;

  /// "Hisob ochish" havolasi bosilganda.
  final VoidCallback? onLogin;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [kSplashTop, kBg],
            stops: [0.0, 0.65],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            child: Column(
              children: [
                const SizedBox(height: 12),
                const _FlagStripes(),
                const SizedBox(height: 12),
                const _Title(),
                const SizedBox(height: 6),
                const Text(
                  'Tez. Oson. Samarali.',
                  style: TextStyle(color: kMuted, fontSize: 14),
                ),
                const Spacer(),
                const SizedBox(width: 230, child: KremlinIllustration()),
                const Spacer(),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: FilledButton(
                    onPressed: onStart ?? () {},
                    style: FilledButton.styleFrom(
                      backgroundColor: kBlue,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      textStyle: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                      ),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Boshlash'),
                        SizedBox(width: 6),
                        Icon(Icons.arrow_forward, size: 18),
                      ],
                    ),
                  ),
                ),
                TextButton(
                  onPressed: onLogin ?? () {},
                  child: const Text(
                    'Hisob ochish',
                    style: TextStyle(
                      color: kBlue,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Title extends StatelessWidget {
  const _Title();

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Text(
          'Rus Tili',
          style: TextStyle(
            fontSize: 31,
            height: 1,
            color: kBlue,
            fontWeight: FontWeight.w800,
          ),
        ),
        Text(
          '2 OYDA',
          style: TextStyle(
            fontSize: 40,
            height: 1.1,
            color: kRed,
            fontWeight: FontWeight.w900,
          ),
        ),
      ],
    );
  }
}

/// Rus bayrog'i: oq, ko'k, qizil gorizontal chiziqlar.
class _FlagStripes extends StatelessWidget {
  const _FlagStripes();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        boxShadow: const [
          BoxShadow(
            color: Color(0x33000000),
            blurRadius: 5,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(4),
        child: const SizedBox(
          width: 52,
          height: 34,
          child: Column(
            children: [
              Expanded(child: ColoredBox(color: kFlagWhite)),
              Expanded(child: ColoredBox(color: kFlagBlue)),
              Expanded(child: ColoredBox(color: kRed)),
            ],
          ),
        ),
      ),
    );
  }
}
