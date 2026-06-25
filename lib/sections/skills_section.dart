import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/colors.dart';
import '../widgets/responsive_builder.dart';

class SkillCategory {
  final String title;
  final IconData icon;
  final List<String> skills;

  const SkillCategory({
    required this.title,
    required this.icon,
    required this.skills,
  });
}

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveBuilder.isMobile(context);
    final width = ResponsiveBuilder.getWidth(context);
    final double paddingHorizontal = isMobile ? 24.0 : (width > 1200 ? 120.0 : 60.0);

    final categories = [
      const SkillCategory(
        title: "Payments & FinTech",
        icon: Icons.payments_outlined,
        skills: ["UPI / Payments", "FinTech", "Razorpay", "PayU", "Flavor", "NPCI Regulations", "Dio & HybridInterceptor"],
      ),
      const SkillCategory(
        title: "State & Architecture",
        icon: Icons.schema_outlined,
        skills: ["Bloc Management", "Provider", "Stacked", "MVVM Architecture", "RESTful APIs", "Clean Architecture"],
      ),
      const SkillCategory(
        title: "Databases & Storage",
        icon: Icons.storage_outlined,
        skills: ["Hive", "Sqflite", "ObjectBox", "VectorDB (Offline)"],
      ),
      const SkillCategory(
        title: "AI, Platforms & DevOps",
        icon: Icons.settings_suggest_outlined,
        skills: ["Kotlin", "Isolate", "TensorFlow", "ML Integration", "E-commerce Apps", "Web Apps", "CI/CD (Fastlane/Firebase)", "Git & Azure"],
      ),
    ];

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: paddingHorizontal, vertical: 80.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Title
          Row(
            children: [
              Text(
                "02. ",
                style: GoogleFonts.outfit(
                  color: AppColors.secondary,
                  fontSize: isMobile ? 18 : 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Flexible(
                child: Text(
                  "Skills & Expertise",
                  style: GoogleFonts.outfit(
                    color: AppColors.textPrimary,
                    fontSize: isMobile ? 24 : 32,
                    fontWeight: FontWeight.bold,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Container(
                  height: 1,
                  color: AppColors.cardBorder,
                ),
              ),
            ],
          ),
          const SizedBox(height: 40),
          // Categories Grid
          ResponsiveBuilder(
            mobile: ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: categories.length,
              separatorBuilder: (context, index) => const SizedBox(height: 20),
              itemBuilder: (context, index) => _buildCategoryCard(categories[index]),
            ),
            desktop: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: width > 1200 ? 2 : 1,
                crossAxisSpacing: 24,
                mainAxisSpacing: 24,
                childAspectRatio: width > 1200 ? 1.6 : 2.5,
              ),
              itemCount: categories.length,
              itemBuilder: (context, index) => _buildCategoryCard(categories[index]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryCard(SkillCategory category) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(category.icon, color: AppColors.secondary, size: 24),
              const SizedBox(width: 12),
              Text(
                category.title,
                style: GoogleFonts.outfit(
                  color: AppColors.textPrimary,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: category.skills.map((skill) => _SkillChip(name: skill)).toList(),
          ),
        ],
      ),
    );
  }
}

class _SkillChip extends StatefulWidget {
  final String name;

  const _SkillChip({required this.name});

  @override
  State<_SkillChip> createState() => _SkillChipState();
}

class _SkillChipState extends State<_SkillChip> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: _isHovered ? AppColors.primary : AppColors.background,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: _isHovered ? AppColors.primary : AppColors.cardBorder,
            width: 1,
          ),
          boxShadow: _isHovered
              ? [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  )
                ]
              : null,
        ),
        child: Text(
          widget.name,
          style: GoogleFonts.inter(
            color: _isHovered ? Colors.white : AppColors.textSecondary,
            fontSize: 13,
            fontWeight: _isHovered ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}
