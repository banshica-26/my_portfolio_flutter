import 'package:flutter/material.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:lottie/lottie.dart';
import 'package:just_audio/just_audio.dart';
import 'package:my_portpolioo_flutter/screens/intro_page.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  late AudioPlayer _player;

  @override
  void initState() {
    super.initState();
    _player = AudioPlayer();
    _playSound();
  }

  Future<void> _playSound() async {
    await _player.setAsset('assets/music/audio.wav');
    _player.play();
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0B1C),
      body: LayoutBuilder(
        builder: (context, constraints) {
          bool isMobile = constraints.maxWidth < 600;

          return Center(
            child: isMobile
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildAnimation(),
                      const SizedBox(height: 30),
                      _buildText(context),
                    ],
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildAnimation(),
                      const SizedBox(width: 40),
                      _buildText(context),
                    ],
                  ),
          );
        },
      ),
    );
  }

  Widget _buildAnimation() {
    return SizedBox(
      height: 300,
      width: 300,
      child: Lottie.asset(
        'assets/animations/coding.json',
        fit: BoxFit.contain,
      ),
    );
  }

  Widget _buildText(BuildContext context) {
    return DefaultTextStyle(
      style: const TextStyle(
        fontSize: 26,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
      child: AnimatedTextKit(
        animatedTexts: [
          TypewriterAnimatedText(
            'Hello! New Here, Welcome to My World',
            speed: Duration(milliseconds: 100),
          ),
        ],
        totalRepeatCount: 1,
        onFinished: () async {
          await _player.stop();
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const IntroPage()),
          );
        },
      ),
    );
  }
}
