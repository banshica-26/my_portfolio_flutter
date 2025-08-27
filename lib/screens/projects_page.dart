import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

class ProjectsPage extends StatelessWidget {
   ProjectsPage({super.key});

  void _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
  }

  final List<Map<String, String>> projects = [
    {"title": "Amazon Clone", "desc": "Frontend web clone of Amazon using HTML, CSS, JS.", "icon": "🛒"},
    {"title": "Spotify Clone", "desc": "Music streaming UI using HTML, CSS, JS.", "icon": "🎵"},
    {"title": "Moveet", "desc": "Taxi booking app using Flutter, Dart, REST APIs.", "icon": "🚖"},
    {"title": "Hotel Management", "desc": "Frontend web app for hotel bookings using HTML, CSS, JS.", "icon": "🏨"},
  ];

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
      //   actions: [
      //     TextButton(onPressed: () => Navigator.pushNamed(context, '/'), child: const Text('Home', style: TextStyle(color: Colors.white))),
      //     TextButton(onPressed: () => Navigator.pushNamed(context, '/intro'), child: const Text('About Me', style: TextStyle(color: Colors.white))),
      //     TextButton(onPressed: () => Navigator.pushNamed(context, '/skills'), child: const Text('Skills', style: TextStyle(color: Colors.white))),
      //     TextButton(onPressed: () => Navigator.pushNamed(context, '/projects'), child: const Text('Projects', style: TextStyle(color: Colors.white))),
      //     TextButton(onPressed: () => Navigator.pushNamed(context, '/contact'), child: const Text('Contact', style: TextStyle(color: Colors.white))),
      //   ],
      // ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.9,
              ),
              itemCount: projects.length,
              itemBuilder: (context, index) {
                return Card(
                  color: Colors.white10,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(projects[index]["icon"]!, style: const TextStyle(fontSize: 30)),
                        const SizedBox(height: 10),
                        Text(projects[index]["title"]!, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
                        const SizedBox(height: 6),
                        Text(projects[index]["desc"]!, style: const TextStyle(color: Colors.white70), textAlign: TextAlign.center),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.deepPurpleAccent),
              onPressed: () => Navigator.pushNamed(context, '/contact'),
              child: const Text("Contact Me"),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(icon: const FaIcon(FontAwesomeIcons.instagram, color: Colors.white), onPressed: () => _launchURL('https://www.instagram.com/__ban_shi_ca__/')),
                IconButton(icon: const FaIcon(FontAwesomeIcons.linkedin, color: Colors.white), onPressed: () => _launchURL('https://www.linkedin.com/in/banshica-pandey-859560239/')),
                IconButton(icon: const FaIcon(FontAwesomeIcons.github, color: Colors.white), onPressed: () => _launchURL('https://github.com/yourprofile')),
                IconButton(icon: const FaIcon(FontAwesomeIcons.whatsapp, color: Colors.white), onPressed: () => _launchURL('https://wa.me/8305956368')),
                IconButton(icon: const FaIcon(FontAwesomeIcons.telegram, color: Colors.white), onPressed: () => _launchURL('https://t.me/8305956368')),
              ],
            )
          ],
        ),
      ),
    );
  }
}
