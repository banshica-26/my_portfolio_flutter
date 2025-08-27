import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:lottie/lottie.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:animated_text_kit/animated_text_kit.dart';

import 'welcome_page.dart';

class IntroPage extends StatefulWidget {
  const IntroPage({super.key});

  @override
  State<IntroPage> createState() => _IntroPageState();
}

class _IntroPageState extends State<IntroPage> {
  // Hover states for social icons
  final List<bool> _isHovering = [false, false, false, false, false];

  // Function to launch URL
  void _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
  }

  // 🔹 Function to build AppBar Navigation Buttons
  Widget _navButton(BuildContext context, String label, String route) {
    return TextButton(
      onPressed: () {
        Navigator.pushReplacementNamed(context, route);
      },
      child: Text(
        label,
        style: const TextStyle(color: Colors.white, fontSize: 14),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F0B1C),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const WelcomePage()),
            );
          },
        ),
        title: const Text("Intro Page", style: TextStyle(color: Colors.white)),
        centerTitle: true,
        actions: [
          _navButton(context, "Home", "/welcome"),
          _navButton(context, "Intro", "/intro"),
          _navButton(context, "Skills", "/skills"),
          _navButton(context, "Projects", "/projects"),
          _navButton(context, "Contact", "/contact"),
        ],
      ),

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0F0B1C), Color(0xFF2A145A)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            bool isMobile = constraints.maxWidth < 800;

            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
              child: Column(
                children: [
                  // Profile + Text
                  isMobile
                      ? Column(
                          children: [
                            _buildProfileImage(),
                            const SizedBox(height: 20),
                            _buildIntroText(),
                          ],
                        )
                      : Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildProfileImage(),
                            const SizedBox(width: 40),
                            Expanded(child: _buildIntroText()),
                          ],
                        ),

                  const SizedBox(height: 40),

                  // ✅ Education + Skills responsive layout
                  isMobile
                      ? Column(
                          children: [
                            _buildEducationCard(),
                            const SizedBox(height: 20),
                            _buildCertificationsCard(),
                          ],
                        )
                      : Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(child: _buildEducationCard()),
                            const SizedBox(width: 20),
                            Expanded(child: _buildCertificationsCard()),
                          ],
                        ),

                  const SizedBox(height: 30),

                  // ✅ Next Button
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueGrey,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30)),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 24, vertical: 12),
                    ),
                    onPressed: () => Navigator.pushNamed(context, '/skills'),
                    icon: const Icon(Icons.arrow_forward),
                    label: const Text('Skills'),
                  ),

                  const SizedBox(height: 40),

                  // 🌐 Social Media Icons with Hover Scale
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _socialIcon(FontAwesomeIcons.instagram,
                          'https://www.instagram.com/__ban_shi_ca__/', 0),
                      _socialIcon(FontAwesomeIcons.linkedin,
                          'https://www.linkedin.com/in/banshica-pandey-859560239/', 1),
                      _socialIcon(FontAwesomeIcons.github,
                          'https://github.com/banshica-26?tab=repositories', 2),
                      _socialIcon(
                          FontAwesomeIcons.whatsapp, 'https://wa.me/8305956368', 3),
                      _socialIcon(
                          FontAwesomeIcons.telegram, 'https://t.me/8305956368', 4),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  // 🔹 Profile Image
  Widget _buildProfileImage() {
    return AnimatedContainer(
      duration: const Duration(seconds: 2),
      curve: Curves.easeInOut,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(100),
        boxShadow: [
          BoxShadow(
            color: Colors.deepPurpleAccent.withOpacity(0.6),
            blurRadius: 30,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(100),
        child: Image.asset(
          'assets/images/banshica.jpg',
          width: 150,
          height: 150,
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  // 🔹 Intro Text Section
  Widget _buildIntroText() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: DefaultTextStyle(
                style: GoogleFonts.rubik(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                child: AnimatedTextKit(
                  animatedTexts: [
                    TypewriterAnimatedText(
                      'Hi, I\'m Banshica Pandey 👋',
                      speed: Duration(milliseconds: 100),
                    ),
                  ],
                  totalRepeatCount: 1,
                ),
              ),
            ),
            Lottie.asset(
              'assets/animations/hey.json',
              height: 70,
            ),
          ],
        ),
        const SizedBox(height: 14),
        Text(
          'A passionate Software Developer with a creative mind and a love for building elegant, user-friendly apps.',
          style: GoogleFonts.rubik(
            fontSize: 16,
            color: Colors.white70,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Whether it\'s mobile, web, or turning ideas into reality – I code it all with curiosity and heart.',
          style: GoogleFonts.rubik(
            fontSize: 16,
            color: Colors.blueAccent,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          '"On my Flutter journey turning ideas into apps while having fun and learning every step of the way."✨📱',
          style: GoogleFonts.rubik(
            fontSize: 16,
            fontStyle: FontStyle.italic,
            color: Colors.white,
          ),
        ),

        const SizedBox(height: 12),
        Text(
          'Let\'s build something amazing together!🚀',
          style: GoogleFonts.rubik(
            fontSize: 16,
            fontStyle: FontStyle.italic,
            color: Colors.white60,
          ),
        ),
      ],
    );
    
    
  }

  // 🔹 Education Section
  Widget _buildEducationCard() {
    return Card(
      color: Colors.white.withOpacity(0.05),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 5,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('🎓 Education:',
                style: GoogleFonts.rubik(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurpleAccent)),
            const SizedBox(height: 6),
            Text(
              '- B.Tech in Computer Science and Engineering (2022 - 2025)\n'
              '  RSR Rungta College of Engineering and Technology,\n'
              '  Chhattisgarh Swami Vivekanand Technical University\n\n'
              '- Diploma in Electrical Engineering (2019 - 2022)\n'
              '  RSR Rungta College of Engineering and Technology,\n'
              '  Chhattisgarh Swami Vivekanand Technical University',
              style: GoogleFonts.rubik(
                fontSize: 15,
                color: Colors.white70,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 Certifications Section
  Widget _buildCertificationsCard() {
    return Card(
      color: Colors.white.withOpacity(0.05),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 5,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('🏆 Certifications:',
                style: GoogleFonts.rubik(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurpleAccent)),
            const SizedBox(height: 8),
            Text(
              '- Java Programming Certificate\n'
              '- Digital Application fundamentals (STEM)\n'
              '- Flutter & Dart Development\n'
              '- Web Development Bootcamp',
              style: GoogleFonts.rubik(
                fontSize: 15,
                color: Colors.white70,
              ),
            ),
          ],
        ),
      ),
    );
  }
  

  // 🔹 Social Icon with Hover Scale
  Widget _socialIcon(IconData icon, String url, int index) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: MouseRegion(
        onEnter: (_) => setState(() => _isHovering[index] = true),
        onExit: (_) => setState(() => _isHovering[index] = false),
        cursor: SystemMouseCursors.click,
        child: AnimatedScale(
          scale: _isHovering[index] ? 1.3 : 1.0,
          duration: const Duration(milliseconds: 200),
          child: InkWell(
            onTap: () => _launchURL(url),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.05),
                shape: BoxShape.circle,
              ),
              child: FaIcon(icon, color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }
}
