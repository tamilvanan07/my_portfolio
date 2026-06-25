import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'theme/colors.dart';
import 'widgets/responsive_builder.dart';
import 'sections/hero_section.dart';
import 'package:url_launcher/url_launcher.dart';
import 'sections/about_section.dart';
import 'sections/skills_section.dart';
import 'sections/experience_section.dart';
import 'sections/projects_section.dart';
import 'sections/contact_section.dart';

void main() {
  runApp(const MyPortfolioApp());
}

class MyPortfolioApp extends StatefulWidget {
  const MyPortfolioApp({super.key});

  @override
  State<MyPortfolioApp> createState() => _MyPortfolioAppState();
}

class _MyPortfolioAppState extends State<MyPortfolioApp> {
  void _toggleTheme() {
    setState(() {
      AppColors.isDarkMode = !AppColors.isDarkMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tamilvanan | Flutter Developer Portfolio',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: AppColors.isDarkMode ? Brightness.dark : Brightness.light,
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          brightness: AppColors.isDarkMode ? Brightness.dark : Brightness.light,
          primary: AppColors.primary,
          secondary: AppColors.secondary,
          surface: AppColors.cardBg,
        ),
        textTheme: GoogleFonts.interTextTheme(
          (AppColors.isDarkMode ? ThemeData.dark() : ThemeData.light()).textTheme,
        ),
      ),
      home: PortfolioHomePage(
        isDarkMode: AppColors.isDarkMode,
        onThemeToggle: _toggleTheme,
      ),
    );
  }
}

class PortfolioHomePage extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback onThemeToggle;

  const PortfolioHomePage({
    super.key,
    required this.isDarkMode,
    required this.onThemeToggle,
  });

  @override
  State<PortfolioHomePage> createState() => _PortfolioHomePageState();
}

class _PortfolioHomePageState extends State<PortfolioHomePage> {
  final ScrollController _scrollController = ScrollController();
  
  // Keys for section scrolling
  final GlobalKey _heroKey = GlobalKey();
  final GlobalKey _aboutKey = GlobalKey();
  final GlobalKey _skillsKey = GlobalKey();
  final GlobalKey _experienceKey = GlobalKey();
  final GlobalKey _projectsKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();

  String _activeSection = "Hero";
  late final List<Map<String, dynamic>> _sections;

  @override
  void initState() {
    super.initState();
    _sections = [
      {'name': 'Hero', 'key': _heroKey},
      {'name': 'About', 'key': _aboutKey},
      {'name': 'Skills', 'key': _skillsKey},
      {'name': 'Experience', 'key': _experienceKey},
      {'name': 'Projects', 'key': _projectsKey},
      {'name': 'Contact', 'key': _contactKey},
    ];
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;

    String currentActive = 'Hero';
    const double triggerOffset = 200.0;

    for (final section in _sections) {
      final key = section['key'] as GlobalKey;
      final renderBox = key.currentContext?.findRenderObject() as RenderBox?;
      if (renderBox != null) {
        final position = renderBox.localToGlobal(Offset.zero);
        if (position.dy <= triggerOffset) {
          currentActive = section['name'] as String;
        }
      }
    }

    // Check if reached the very bottom of the page
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    if (currentScroll >= maxScroll - 50) {
      currentActive = 'Contact';
    }

    if (currentActive != _activeSection) {
      setState(() {
        _activeSection = currentActive;
      });
    }
  }

  void _scrollToSection(GlobalKey key) {
    final context = key.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  Future<void> _launchResume() async {
    final uri = Uri.parse("resume.pdf");
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = ResponsiveBuilder.isDesktop(context);

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(80),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.background.withOpacity(0.9),
            border: Border(
              bottom: BorderSide(color: AppColors.cardBorder, width: 1),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Logo / Name
                GestureDetector(
                  onTap: () => _scrollToSection(_heroKey),
                  child: MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: AppColors.primaryGradient,
                          ),
                          child: Center(
                            child: Text(
                              "T",
                              style: GoogleFonts.outfit(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          "Tamilvanan",
                          style: GoogleFonts.outfit(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // Nav Items / Drawer trigger
                if (isDesktop)
                  Row(
                    children: [
                      _buildNavLink("About", () => _scrollToSection(_aboutKey), _activeSection == "About"),
                      _buildNavLink("Skills", () => _scrollToSection(_skillsKey), _activeSection == "Skills"),
                      _buildNavLink("Experience", () => _scrollToSection(_experienceKey), _activeSection == "Experience"),
                      _buildNavLink("Projects", () => _scrollToSection(_projectsKey), _activeSection == "Projects"),
                      _buildNavLink("Contact", () => _scrollToSection(_contactKey), _activeSection == "Contact"),
                      const SizedBox(width: 16),
                      // Theme Switch Toggle
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.wb_sunny_rounded,
                            color: widget.isDarkMode ? AppColors.textSecondary : Colors.amber,
                            size: 20,
                          ),
                          Switch(
                            value: widget.isDarkMode,
                            onChanged: (value) => widget.onThemeToggle(),
                            activeColor: AppColors.secondary,
                            activeTrackColor: AppColors.secondary.withOpacity(0.3),
                            inactiveThumbColor: AppColors.primary,
                            inactiveTrackColor: AppColors.primary.withOpacity(0.3),
                          ),
                          Icon(
                            Icons.nights_stay_rounded,
                            color: widget.isDarkMode ? Colors.indigoAccent : AppColors.textSecondary,
                            size: 20,
                          ),
                        ],
                      ),
                      const SizedBox(width: 16),
                      // Resume Button
                      ElevatedButton(
                        onPressed: _launchResume,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          foregroundColor: AppColors.secondary,
                          elevation: 0,
                          side: const BorderSide(color: AppColors.secondary, width: 1.5),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                        ),
                        child: Text(
                          "Resume",
                          style: GoogleFonts.outfit(fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  )
                else
                  Builder(
                    builder: (context) => IconButton(
                      icon: Icon(Icons.menu_rounded, color: AppColors.textPrimary, size: 28),
                      onPressed: () => Scaffold.of(context).openEndDrawer(),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
      endDrawer: !isDesktop
          ? Drawer(
              backgroundColor: AppColors.background,
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(32.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Menu",
                            style: GoogleFonts.outfit(
                              color: AppColors.textPrimary,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                           IconButton(
                            icon: Icon(Icons.close_rounded, color: AppColors.textPrimary),
                            onPressed: () => Navigator.of(context).pop(),
                          ),
                        ],
                      ),
                      const SizedBox(height: 48),
                      _buildDrawerLink("01. About", () {
                        Navigator.of(context).pop();
                        _scrollToSection(_aboutKey);
                      }, _activeSection == "About"),
                      _buildDrawerLink("02. Skills", () {
                        Navigator.of(context).pop();
                        _scrollToSection(_skillsKey);
                      }, _activeSection == "Skills"),
                      _buildDrawerLink("03. Experience", () {
                        Navigator.of(context).pop();
                        _scrollToSection(_experienceKey);
                      }, _activeSection == "Experience"),
                      _buildDrawerLink("04. Projects", () {
                        Navigator.of(context).pop();
                        _scrollToSection(_projectsKey);
                      }, _activeSection == "Projects"),
                      _buildDrawerLink("05. Contact", () {
                        Navigator.of(context).pop();
                        _scrollToSection(_contactKey);
                      }, _activeSection == "Contact"),
                      _buildDrawerLink("06. Resume", () {
                        Navigator.of(context).pop();
                        _launchResume();
                      }, false),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Dark Mode",
                            style: GoogleFonts.outfit(
                              color: AppColors.textPrimary,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Switch(
                            value: widget.isDarkMode,
                            onChanged: (value) => widget.onThemeToggle(),
                            activeColor: AppColors.secondary,
                            activeTrackColor: AppColors.secondary.withOpacity(0.3),
                            inactiveThumbColor: AppColors.primary,
                            inactiveTrackColor: AppColors.primary.withOpacity(0.3),
                          ),
                        ],
                      ),
                      const Spacer(),
                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                            _scrollToSection(_contactKey);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            "Get In Touch",
                            style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            )
          : null,
      body: Scrollbar(
        controller: _scrollController,
        child: SingleChildScrollView(
          controller: _scrollController,
          child: Column(
            children: [
              HeroSection(
                key: _heroKey,
                onViewWork: () => _scrollToSection(_projectsKey),
                onContactMe: () => _scrollToSection(_contactKey),
              ),
              AboutSection(key: _aboutKey),
              SkillsSection(key: _skillsKey),
              ExperienceSection(key: _experienceKey),
              ProjectsSection(key: _projectsKey),
              ContactSection(key: _contactKey),
              _buildFooter(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavLink(String title, VoidCallback onTap, bool isActive) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 12.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title,
                style: GoogleFonts.outfit(
                  color: isActive ? AppColors.secondary : AppColors.textSecondary,
                  fontSize: 15,
                  fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                height: 2,
                width: isActive ? 20 : 0,
                color: AppColors.secondary,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDrawerLink(String title, VoidCallback onTap, bool isActive) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: InkWell(
        onTap: onTap,
        child: Row(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              height: 20,
              width: isActive ? 4 : 0,
              color: AppColors.secondary,
            ),
            if (isActive) const SizedBox(width: 8),
            Text(
              title,
              style: GoogleFonts.outfit(
                color: isActive ? AppColors.secondary : AppColors.textPrimary,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFooter() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 40.0),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: AppColors.cardBorder, width: 1),
        ),
      ),
      child: Column(
        children: [
          Text(
            "Designed & Built by Tamilvanan",
            style: GoogleFonts.outfit(
              color: AppColors.textSecondary,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "© 2026. Made with Flutter.",
            style: GoogleFonts.inter(
              color: AppColors.textMuted,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
