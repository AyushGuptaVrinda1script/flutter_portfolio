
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
          duration: "March 2025 – Present",
          points: [
            "Architected high-performance mobile applications",
            "Optimized memory and startup time for production apps",
            "Mentored junior developers and conducted code reviews",
            "Integrated Maps, APIs, and secure backend services",
          ],
        ),
        ExperienceTile(
          title: "Software Engineer – Triazinesoft",
          duration: "2022 – 2025",
          points: [
            "Architected high-performance mobile applications",
            "Optimized memory and startup time for production apps",
            "Mentored junior developers and conducted code reviews",
            "Integrated Maps, APIs, and secure backend services",
          ],
        ),
      ],
    );
  }
}


class ExperienceTile extends StatefulWidget {
  final String title;
  final String duration;
  final List<String> points;

  const ExperienceTile({
    super.key,
    required this.title,
    required this.duration,
    required this.points,
  });

  @override
  State<ExperienceTile> createState() => _ExperienceTileState();
}

class _ExperienceTileState extends State<ExperienceTile>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    ));

    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _slideAnimation,
        child: Container(
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.deepPurple.shade900, Colors.black],
            ),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade800),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Title
              Text(
                widget.title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 4),

              /// Duration
              Text(
                widget.duration,
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey.shade400,
                ),
              ),

              const SizedBox(height: 12),

              /// Bullet Points
              Column(
                children: widget.points.map((point) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "• ",
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.white,
                          ),
                        ),
                        Expanded(
                          child: Text(
                            point,
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey.shade300,
                              height: 1.4,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
class _Project {
  final String name;
  final String description;
  final String link;
  final String imageUrl;

  const _Project({
    required this.name,
    required this.description,
    required this.link,
    required this.imageUrl,
  });
}


/// ================= PROJECTS =================
class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    const List<_Project> _projects = [
      _Project(
        name: "IGL Connect",
        description: "Business utility app for PNG & CNG users.",
        link:
        "https://play.google.com/store/apps/details?id=com.CustomerApp&pcampaignid=web_share",
        imageUrl:
        "https://imgs.search.brave.com/h_5OQwqKfP_fOmEbxI0mAJwpGa7ltUVoWGrdBOJDTWE/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9pbWFn/ZXMuc2Z0Y2RuLm5l/dC9pbWFnZXMvdF9h/cHAtY292ZXItcyxm/X2F1dG8vcC83YWY3/N2IxYS0wMWFiLTQ2/YTctOTBhOS00Yzhl/N2ViYzM1YjgvMTc5/MTMwMTIwOS9pZ2wt/Y29ubmVjdC1zY3Jl/ZW5zaG90LmpwZw",
      ),
      _Project(
        name: "CUGL Connect",
        description:
        "Official mobile app for Central U.P. Gas Limited. Supports billing, complaints, meter readings, and online payments.",
        link:
        "https://play.google.com/store/apps/details?id=com.cugl_connect.cugl_connect&pcampaignid=web_share",
        imageUrl:
        "https://imgs.search.brave.com/eTjpQhUG0EkKXNwtRW0jk5GHuHgYKl3gmSMMFIpdJK4/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9pczEt/c3NsLm16c3RhdGlj/LmNvbS9pbWFnZS90/aHVtYi9QdXJwbGVT/b3VyY2UxMTYvdjQv/ZjYvZjcvN2UvZjZm/NzdlNWYtMjU0Zi1h/MjgzLWE3OGUtMjUw/NDY0ZWJmYTk0LzJh/YjkzOGRmLTJjNzIt/NDg1My1hZjE0LThm/ZTAwMWQ2ZjU1MV8x/X29wYXF1ZS5wbmcv/NzUweDc1MGJiLmpw/ZWc",
      ),
      _Project(
        name: "My MNGL",
        description:
        "The “My MNGL” app is designed exclusively for CNG users and D-PNG customers, offering seamless access to your MNGL account anytime, anywhere. This app serves as the simplest and most convenient way for MNGL customers to stay connected and access a range of essential services.",
        link:
        "https://play.google.com/store/apps/details?id=com.app.mngl&pcampaignid=web_share",
        imageUrl:
        "https://imgs.search.brave.com/UBTMTTnR9TQAv0NT7l4GRW9oVG17JskqyXvcOJ_qt3s/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9wbGF5/LWxoLmdvb2dsZXVz/ZXJjb250ZW50LmNv/bS9BV1VoOXIzcGts/cjkzdXZnT2tJSDU4/OVpSRzZJbG9MSWY5/UU1CZGhsNzEwb053/bXVPLUljS1JROTJL/RC1BMUcxMm8wPXc1/MjYtaDI5Ni1ydw",
      ),
      _Project(
        name: "Punjab Rozgar",
        description:
        "Punjab Rozgar mobile application brings all employment, skill training, entrepreneurship and career support services offered by the Employment Department of Punjab under one platform.",
        link:
        "https://play.google.com/store/apps/details?id=com.punjabrozgarorg&pcampaignid=web_share",
        imageUrl:
        "https://imgs.search.brave.com/klimzqrej65TLxLW910lzNHU1JzzL_Zx1JRGEKYheg0/rs:fit:0:180:1:0/g:ce/aHR0cDovL2FsbGlu/ZGlham9ic2FsZXJ0/LmNvbS93cC1jb250/ZW50L3VwbG9hZHMv/MjAyMS8wOS9pbWFn/ZS0xLTMwMHgxNDEu/cG5n",
      ),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        SizedBox(
          height: 340, // adjust based on ProjectCard height
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: _projects.length,
            separatorBuilder: (_, __) => const SizedBox(width: 16),
            itemBuilder: (context, index) {
              return SizedBox(
                width: 320, // card width
                child: ProjectCard(
                  name: _projects[index].name,
                  description: _projects[index].description,
                  link: _projects[index].link,
                  imageUrl: _projects[index].imageUrl,
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}




class ProjectCard extends StatefulWidget {
  final String name, description, link, imageUrl;

  const ProjectCard({
    super.key,
    required this.name,
    required this.description,
    required this.link,
    required this.imageUrl,
  });

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  bool _hovering = false;

  void _open(BuildContext context) async {
    final uri = Uri.parse(widget.link);

    if (!await canLaunchUrl(uri)) return;

    launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    );
  }

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeOut,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 20 * (1 - value)),
            child: child,
          ),
        );
      },
      child: MouseRegion(
        onEnter: (_) => setState(() => _hovering = true),
        onExit: (_) => setState(() => _hovering = false),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          transform: _hovering
              ? (Matrix4.identity()..translate(0, -6))
              : Matrix4.identity(),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              if (_hovering)
                BoxShadow(
                  color: Colors.deepPurple.withOpacity(0.4),
                  blurRadius: 24,
                  offset: const Offset(0, 12),
                ),
            ],
          ),
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            clipBehavior: Clip.antiAlias,
            elevation: 0,
            child: InkWell(
              onTap: () => _open(context),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// Project Image
                  Stack(
                    children: [
                      AspectRatio(
                        aspectRatio: 16 / 9,
                        child: Image.network(
                          widget.imageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            color: Colors.black12,
                            child: const Icon(
                              Icons.broken_image,
                              size: 48,
                            ),
                          ),
                        ),
                      ),

                      /// Gradient Overlay
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.black.withOpacity(0.6),
                                Colors.transparent,
                              ],
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  /// Content
                  Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.name,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 6),

                        Text(
                          widget.description,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey.shade700,
                          ),
                        ),

                        const SizedBox(height: 12),

                        /// Action Row
                        Row(
                          children: const [
                            Icon(Icons.open_in_new,
                                size: 16, color: Colors.deepPurple),
                            SizedBox(width: 6),
                            Text(
                              "View Project",
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.deepPurple,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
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
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeOut,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 20 * (1 - value)),
            child: child,
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.deepPurple.shade900, Colors.black],
          ),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.blueGrey.shade800),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Section Title
            Row(
              children: const [
                Icon(Icons.school, color: Colors.blueAccent),
                SizedBox(width: 8),
                Text(
                  "Education",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 14),

            /// Degree
            const Text(
              "Master of Computer Applications (MCA)",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 6),

            /// University
            Text(
              "Dr. A.P.J. Abdul Kalam Technical University (AKTU)",
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade400,
              ),
            ),

            const SizedBox(height: 10),

            /// Meta Info
            Wrap(
              spacing: 16,
              runSpacing: 8,
              children: const [
                _InfoChip(icon: Icons.calendar_today, text: "2020 – 2022"),
                _InfoChip(icon: Icons.star, text: "CGPA: 8.4"),
                _InfoChip(icon: Icons.location_on, text: "Uttar Pradesh"),
              ],
            ),

            const SizedBox(height: 12),

            /// Highlights
            Text(
              "• Specialized in Mobile Application Development\n"
                  "• Strong foundation in Data Structures & Algorithms\n"
                  "• Hands-on experience with Flutter & Android projects",
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey.shade300,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Reusable Info Chip
class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String text;

  const _InfoChip({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: Colors.blueAccent),
        const SizedBox(width: 6),
        Text(
          text,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade300,
          ),
        ),
      ],
    );
  }
}




class AchievementSection extends StatelessWidget {
  const AchievementSection({super.key});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeOut,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 20 * (1 - value)),
            child: child,
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.deepPurple.shade900, Colors.black],
          ),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.deepPurple.shade800),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Section Title
            Row(
              children: const [
                Icon(Icons.emoji_events, color: Colors.amber),
                SizedBox(width: 8),
                Text(
                  "Achievements",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 14),

            /// Achievement 1
            _AchievementItem(
              icon: Icons.star,
              title: "Special Recognition Award",
              subtitle: "Outstanding contribution & performance",
              meta: "2023",
            ),

            const SizedBox(height: 12),

            /// Achievement 2
            _AchievementItem(
              icon: Icons.code,
              title: "HackerRank – 3★ Problem Solving",
              subtitle: "Consistent problem-solving & algorithm skills",
              meta: "HackerRank",
            ),
          ],
        ),
      ),
    );
  }
}

/// Reusable Achievement Item
class _AchievementItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String meta;

  const _AchievementItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.meta,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 22, color: Colors.amber),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey.shade400,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                meta,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}




class InterestsSection extends StatelessWidget {
  const InterestsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeOut,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 20 * (1 - value)),
            child: child,
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.deepPurple.shade900, Colors.black],
          ),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.deepPurple.shade800),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Section Title
            Row(
              children: const [
                Icon(Icons.interests, color: Colors.amber),
                SizedBox(width: 8),
                Text(
                  "Interests",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 14),

            /// Interest Chips
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: const [
                _InterestChip(
                  icon: Icons.phone_android,
                  label: "Mobile App Development",
                ),
                _InterestChip(
                  icon: Icons.security,
                  label: "App Security & Reverse Engineering",
                ),
                _InterestChip(
                  icon: Icons.psychology,
                  label: "AI-assisted Applications",
                ),
                _InterestChip(
                  icon: Icons.lightbulb_outline,
                  label: "Product Thinking",
                ),
                _InterestChip(
                  icon: Icons.analytics,
                  label: "Performance Optimization",
                ),
                _InterestChip(
                  icon: Icons.cloud,
                  label: "Scalable Backend Integration",
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Reusable Interest Chip
class _InterestChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _InterestChip({
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.deepPurple.shade800.withOpacity(0.35),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.deepPurple.shade700),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: Colors.amber),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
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