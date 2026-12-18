import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/theme.dart';

const _splashBlue = Color(0xFF2D5BFF);
const _title = 'پلاک‌یاب';
const _tagline = 'کد هر پلاک، تو یه نگاه';

/// Shows the animated logo first, then fades into [child].
class SplashGate extends StatefulWidget {
  const SplashGate({super.key, required this.child});

  final Widget child;

  @override
  State<SplashGate> createState() => _SplashGateState();
}

class _SplashGateState extends State<SplashGate> {
  bool _done = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 450),
      switchInCurve: Curves.easeOut,
      child: _done
          ? widget.child
          : _Splash(onDone: () => setState(() => _done = true)),
    );
  }
}

class _Splash extends StatefulWidget {
  const _Splash({required this.onDone});

  final VoidCallback onDone;

  @override
  State<_Splash> createState() => _SplashState();
}

class _SplashState extends State<_Splash> with SingleTickerProviderStateMixin {
  late final _logo = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 650),
  )..forward();
  int _typed = 0;
  bool _showTagline = false;
  Timer? _typing;
  Timer? _finish;

  @override
  void initState() {
    super.initState();
    // Let the logo settle, then type the name one letter at a time.
    Future<void>.delayed(const Duration(milliseconds: 550), () {
      if (!mounted) return;
      _typing = Timer.periodic(const Duration(milliseconds: 110), (t) {
        if (_typed >= _title.length) {
          t.cancel();
          setState(() => _showTagline = true);
          _finish = Timer(const Duration(milliseconds: 900), widget.onDone);
          return;
        }
        setState(() => _typed++);
      });
    });
  }

  @override
  void dispose() {
    _typing?.cancel();
    _finish?.cancel();
    _logo.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: ColoredBox(
        color: _splashBlue,
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              FadeTransition(
                opacity: _logo,
                child: ScaleTransition(
                  scale: Tween(begin: 0.82, end: 1.0).animate(
                    CurvedAnimation(parent: _logo, curve: Curves.easeOutCubic),
                  ),
                  child: Image.asset('assets/icon/icon.png', width: 220),
                ),
              ),
              const SizedBox(height: 4),
              SizedBox(
                height: 48,
                child: Text(
                  _title.substring(0, _typed),
                  style: const TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                    fontFamily: fontFamily,
                    decoration: TextDecoration.none,
                  ),
                ),
              ),
              AnimatedOpacity(
                opacity: _showTagline ? 1 : 0,
                duration: const Duration(milliseconds: 350),
                child: Text(
                  _tagline,
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.white.withValues(alpha: 0.8),
                    fontFamily: fontFamily,
                    decoration: TextDecoration.none,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
