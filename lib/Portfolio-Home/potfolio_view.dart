
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_portfolio/utilities/app_assets.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webview_flutter/webview_flutter.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final GlobalKey _topKey = GlobalKey();
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: const [
            HeroSection(),
            Section(title: "Skills", child: SkillsSection()),
            Section(title: "Experience", child: ExperienceSection()),
            Section(title: "Projects", child: ProjectsSection()),
            Section(title: "Education", child: EducationSection()),
            Section(title: "Achievements", child: AchievementSection()),
            Section(title: "Interests", child: InterestsSection()),
            FooterSection(),
          ],
        ),
      ),
      floatingActionButton: ElevatedButton.icon(
        onPressed: () {
          // 3️⃣ Scroll to top
          Scrollable.ensureVisible(
            _topKey.currentContext!,
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeInOut,
          );
        },
        icon: const Icon(Icons.arrow_upward),
        label: const Text("Back to Top"),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue.shade700,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }


}

/// ================= HERO =================
class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 24),
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(colors: [Colors.blue, Colors.indigo]),
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 70,
            backgroundImage: AssetImage(AppAssets.profile),


          ),
          const SizedBox(height: 16),
          const Text(
            "Ayush Gupta",
            style: TextStyle(
                fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 8),
          const Text(
            "Flutter Developer | Mobile Application Development",
            style: TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }
}

/// ================= SECTION =================
class Section extends StatelessWidget {
  final String title;
  final Widget child;

  const Section({super.key, required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(maxWidth: 1100),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style:
              const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          child,
        ],
      ),
    );
  }
}

/// ================= SKILLS =================
class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: const [
        SkillChip("Flutter"),
        SkillChip("Dart"),
        SkillChip("Firebase"),
        SkillChip("REST API"),
        SkillChip("Git & GitHub"),
        SkillChip("Android"),
        SkillChip("iOS"),
      ],
    );
  }
}

class SkillChip extends StatelessWidget {
  final String text;
  const SkillChip(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Chip(label: Text(text), backgroundColor: Colors.blue.shade50);
  }
}

/// ================= EXPERIENCE =================
class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        ExperienceTile(
          title: "Flutter Developer – HashStudioz",
          duration: "2025 – Present",
          description: "Building scalable Flutter apps.",
        ),
        ExperienceTile(
          title: "Software Engineer – Triazinesoft",
          duration: "2022 – 2025",
          description: "Developed production mobile apps.",
        ),
      ],
    );
  }
}

class ExperienceTile extends StatelessWidget {
  final String title, duration, description;
  const ExperienceTile(
      {super.key,
        required this.title,
        required this.duration,
        required this.description});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: ListTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text("$duration\n$description"),
      ),
    );
  }
}

/// ================= PROJECTS =================
class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        ProjectCard(
          name: "IGL Connect",
          description: "Business utility app for PNG & CNG users.",
          link:
          "https://play.google.com/store/apps/details?id=com.CustomerApp&pcampaignid=web_share",
          imageUrl:
          "https://imgs.search.brave.com/h_5OQwqKfP_fOmEbxI0mAJwpGa7ltUVoWGrdBOJDTWE/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9pbWFn/ZXMuc2Z0Y2RuLm5l/dC9pbWFnZXMvdF9h/cHAtY292ZXItcyxm/X2F1dG8vcC83YWY3/N2IxYS0wMWFiLTQ2/YTctOTBhOS00Yzhl/N2ViYzM1YjgvMTc5/MTMwMTIwOS9pZ2wt/Y29ubmVjdC1zY3Jl/ZW5zaG90LmpwZw",
        ),
        ProjectCard(
          name: "cugl_connect",
          description: ''' This is an official Mobile App of Central U.P. Gas Limited (CUGL).
            This app is for PNG, I&C and CNG consumers. The App provides easy access to all our customers to their accounts.
        PNG customers (Domestic and I&C) can view billing history, payment history, raise a complaint, view status of their complaint, share feedback, update their mobile number & Email ID, submit meter reading, make online payment etc ''',
          link:
          "https://play.google.com/store/apps/details?id=com.cugl_connect.cugl_connect&pcampaignid=web_share",
          imageUrl:
          "https://imgs.search.brave.com/eTjpQhUG0EkKXNwtRW0jk5GHuHgYKl3gmSMMFIpdJK4/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9pczEt/c3NsLm16c3RhdGlj/LmNvbS9pbWFnZS90/aHVtYi9QdXJwbGVT/b3VyY2UxMTYvdjQv/ZjYvZjcvN2UvZjZm/NzdlNWYtMjU0Zi1h/MjgzLWE3OGUtMjUw/NDY0ZWJmYTk0LzJh/YjkzOGRmLTJjNzIt/NDg1My1hZjE0LThm/ZTAwMWQ2ZjU1MV8x/X29wYXF1ZS5wbmcv/NzUweDc1MGJiLmpw/ZWc",
        ),
      ],
    );
  }
}

class ProjectCard extends StatelessWidget {
  final String name, description, link, imageUrl;

  const ProjectCard(
      {super.key,
        required this.name,
        required this.description,
        required this.link,
        required this.imageUrl});

  void _open(BuildContext context) {
    if (kIsWeb) {
      _openPlayStore(context,link);
      // showDialog(
      //   context: context,
      //   builder: (_) => _openPlayStore(context,link),
      //      // PlayStorePreviewDialog(url: link),
      // );
    } else {
      launchUrl(Uri.parse(link),
          mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Column(
        children: [
          GestureDetector(
            onTap: () => _open(context),
            child: ClipRRect(
              borderRadius:
              const BorderRadius.vertical(top: Radius.circular(16)),
              child: Image.network(imageUrl,
                  height: 180, width: double.infinity, fit: BoxFit.cover),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                Text(description),
              ],
            ),
          )
        ],
      ),
    );
  }
}
void _openPlayStore(BuildContext context, String url) async {
  final uri = Uri.parse(url);

  // Flutter Web → open new tab
  if (kIsWeb) {
    await launchUrl(
      uri,
      webOnlyWindowName: '_blank',
    );
  }
  // Mobile → open Play Store app
  else {
    await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    );
  }
}
/// ================= WEBVIEW POPUP =================
class PlayStorePreviewDialog extends StatefulWidget {
  final String url;
  const PlayStorePreviewDialog({super.key, required this.url});

  @override
  State<PlayStorePreviewDialog> createState() =>
      _PlayStorePreviewDialogState();
}

class _PlayStorePreviewDialogState extends State<PlayStorePreviewDialog> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController();
    if (!kIsWeb) {
      _controller.setJavaScriptMode(JavaScriptMode.unrestricted);
    }
    _controller.loadRequest(Uri.parse(widget.url));
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.85,
        width: MediaQuery.of(context).size.width * 0.9,
        child: WebViewWidget(controller: _controller),
      ),
    );
  }
}

/// ================= OTHER SECTIONS =================
class EducationSection extends StatelessWidget {
  const EducationSection({super.key});
  @override
  Widget build(BuildContext context) =>
      const Text("MCA – AKTU | CGPA: 8.4 (2022)");
}

class AchievementSection extends StatelessWidget {
  const AchievementSection({super.key});
  @override
  Widget build(BuildContext context) =>
      const Text("Special Recognition Award – 2023");
}

class InterestsSection extends StatelessWidget {
  const InterestsSection({super.key});
  @override
  Widget build(BuildContext context) =>
      const Text("Mobile Apps, Security, Product Development");
}


class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  // Helper to open URLs
  void _launchURL(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      debugPrint('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black87,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
      child: Column(
        children: [
          // Social Links Row
          Wrap(
            spacing: 20,
            children: [
              _socialIcon(
                  icon: AppAssets.linkedinLogo,
                  tooltip: 'LinkedIn',
                  url: 'https://www.linkedin.com/in/ayush-gupta-flutter'),
              _socialIcon(
                  icon:AppAssets.githubLogo,
                  tooltip: 'GitHub',
                  url: 'https://github.com/AyushGuptaVrinda1script'),
              _socialIcon(
                  icon: AppAssets.blogLogo,
                  tooltip: 'Blog',
                  url: 'https://extraflutter.blogspot.com/'),

            ],
          ),

          const SizedBox(height: 20),

          // Powered by Flutter Web
          const Text(
            "Powered by Flutter Web",
            style: TextStyle(color: Colors.white54),
          ),

          const SizedBox(height: 20),

          // Back to Top Button


          const SizedBox(height: 20),

          // Copyright
          const Text(
            "© 2026 Ayush Gupta",
            style: TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }

  Widget _socialIcon({
    required dynamic icon,
    required String tooltip,
    required String url,
  }) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => _launchURL(url),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
          ),
          child: Tooltip(
            message: tooltip,
            child: buildIcon(
           icon
            ),
          ),
        ),
      ),
    );
  }

}
Widget buildIcon(dynamic icon) {
  if (icon is IconData) {
    return Icon(
      icon,

      size: 28,
    );
  } else if (icon is String) {
    if (icon.startsWith('http')) {
      return Image.network(
        icon,
        width: 28,
        height: 28,

      );
    } else {
      return Image.asset(
        icon,
        width: 28,
        height: 28,

      );
    }
  }

  return const SizedBox(); // fallback
}