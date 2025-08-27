import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';


class SkillsPage extends StatelessWidget {
  const SkillsPage({super.key});

  void _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0B1C),
      // appBar: AppBar(
      //   backgroundColor: const Color(0xFF0F0B1C),
      //   elevation: 0,
      //   leading: IconButton(
      //     icon: const Icon(Icons.arrow_back, color: Colors.white),
      //     onPressed: () => Navigator.pop(context),
      //   ),
        // actions: [
        //   TextButton(
        //     onPressed: () => Navigator.pushNamed(context, '/'),
        //     child: const Text('Home', style: TextStyle(color: Colors.white)),
        //   ),
        //   TextButton(
        //     onPressed: () => Navigator.pushNamed(context, '/intro'),
        //     child: const Text('About Me', style: TextStyle(color: Colors.white)),
        //   ),
        //   TextButton(
        //     onPressed: () => Navigator.pushNamed(context, '/skills'),
        //     child: const Text('Skills', style: TextStyle(color: Colors.white)),
        //   ),
        //   TextButton(
        //     onPressed: () => Navigator.pushNamed(context, '/projects'),
        //     child: const Text('Projects', style: TextStyle(color: Colors.white)),
        //   ),
        //   TextButton(
        //     onPressed: () => Navigator.pushNamed(context, '/contact'),
        //     child: const Text('Contact', style: TextStyle(color: Colors.white)),
        //   ),
        // ],
      //),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '💻 Technical Skills',
                style: GoogleFonts.rubik(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurpleAccent,
                ),
              ),
              const SizedBox(height: 20),

              _buildSkill('Flutter & Dart',
                  'Cross-platform mobile app development, UI building, state management, API integration.',
                  'Intermediate'),
              _buildSkill('React & Node.js',
                  'Frontend and backend development for dynamic web apps.', 'Beginner'),
              _buildSkill('HTML, CSS, JavaScript, Bootstrap',
                  'Responsive website design and interactive UI creation.', 'Advanced'),
              _buildSkill('Java & C++',
                  'Object-oriented programming, data structures, and problem-solving.', 'Intermediate'),
              _buildSkill('Python',
                  'Data analysis, automation, machine learning basics.', 'Intermediate'),
              _buildSkill('REST APIs',
                  'API consumption and integration for web & mobile apps.', 'Intermediate'),
              _buildSkill('Firebase',
                  'User authentication, cloud storage, and real-time database.', 'Beginner'),

              const SizedBox(height: 40),
              Text(
                '🤝 Soft Skills',
                style: GoogleFonts.rubik(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurpleAccent,
                ),
              ),
              const SizedBox(height: 20),
              _buildSkill('Problem Solving',
                  'Finding efficient solutions to coding and real-world challenges.', 'Strong'),
              _buildSkill('Teamwork',
                  'Collaborating effectively in group projects.', 'Strong'),
              _buildSkill('Quick Learning',
                  'Grasping new technologies and concepts rapidly.', 'Excellent'),

              const SizedBox(height: 50),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    icon: const FaIcon(FontAwesomeIcons.instagram, color: Colors.white),
                    onPressed: () {
                      _launchURL('https://www.instagram.com/__ban_shi_ca__/');
                    },
                  ),
                  const SizedBox(width: 16),
                  IconButton(
                    icon: const FaIcon(FontAwesomeIcons.linkedin, color: Colors.white),
                    onPressed: () {
                      _launchURL('https://www.linkedin.com/in/banshica-pandey-859560239/');
                    },
                  ),
                  const SizedBox(width: 16),
                  IconButton(
                    icon: const FaIcon(FontAwesomeIcons.github, color: Colors.white),
                    onPressed: () {
                      _launchURL('https://github.com/yourprofile');
                    },
                  ),
                  const SizedBox(width: 16),
                  IconButton(
                    icon: const FaIcon(FontAwesomeIcons.whatsapp, color: Colors.white),
                    onPressed: () {
                      _launchURL('https://wa.me/8305956368');
                    },
                  ),
                  const SizedBox(width: 16),
                  IconButton(
                    icon: const FaIcon(FontAwesomeIcons.telegram, color: Colors.white),
                    onPressed: () {
                      _launchURL('https://t.me/8305956368');
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSkill(String title, String description, String level) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white10,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.deepPurpleAccent.withOpacity(0.5)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: GoogleFonts.rubik(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white)),
            const SizedBox(height: 6),
            Text(description,
                style: GoogleFonts.rubik(fontSize: 14, color: Colors.white70)),
            const SizedBox(height: 6),
            Text('Level: $level',
                style: GoogleFonts.rubik(
                    fontSize: 14, color: Colors.deepPurpleAccent)),
          ],
        ),
      ),
    );
  }
}
