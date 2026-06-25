import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/colors.dart';
import '../widgets/responsive_builder.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveBuilder.isMobile(context);
    final width = ResponsiveBuilder.getWidth(context);
    final double paddingHorizontal = isMobile ? 24.0 : (width > 1200 ? 120.0 : 60.0);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: paddingHorizontal, vertical: 80.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section title
          Row(
            children: [
              Text(
                "01. ",
                style: GoogleFonts.outfit(
                  color: AppColors.secondary,
                  fontSize: isMobile ? 18 : 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Flexible(
                child: Text(
                  "About Me",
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
          // Content
          ResponsiveBuilder(
            mobile: Column(
              children: [
                _buildBio(isMobile: true),
                const SizedBox(height: 40),
                _buildStatsGrid(isMobile: true),
              ],
            ),
            desktop: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 3,
                  child: _buildBio(isMobile: false),
                ),
                const SizedBox(width: 60),
                Expanded(
                  flex: 2,
                  child: _buildStatsGrid(isMobile: false),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBio({required bool isMobile}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "My Journey",
          style: GoogleFonts.outfit(
            color: AppColors.secondary,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          "I am a passionate Flutter Developer with a solid track record of building and publishing production-ready applications for both Android and iOS.",
          style: GoogleFonts.inter(
            color: AppColors.textPrimary,
            fontSize: 16,
            height: 1.6,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          "Over my career, I've had the privilege to develop and maintain high-volume payment ecosystems, including UPI scanner workflows, wallet modules, and merchant applications aligned with complex banking and NPCI regulations. State management, clean code, and API security are second nature to me.",
          style: GoogleFonts.inter(
            color: AppColors.textSecondary,
            fontSize: 15,
            height: 1.6,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          "Beyond Flutter, I explore Kotlin and integrate ML models (such as TensorFlow) directly into client devices to deliver cutting-edge features like face attendance tracking.",
          style: GoogleFonts.inter(
            color: AppColors.textSecondary,
            fontSize: 15,
            height: 1.6,
          ),
        ),
      ],
    );
  }

  Widget _buildStatsGrid({required bool isMobile}) {
    final stats = [
      _StatItem(value: "4+", label: "Years Experience"),
      _StatItem(value: "5", label: "Apps on Stores"),
      _StatItem(value: "8+", label: "Projects Delivered"),
      _StatItem(value: "100%", label: "Client Satisfaction"),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 1.2,
      ),
      itemCount: stats.length,
      itemBuilder: (context, index) {
        final stat = stats[index];
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.cardBg,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.cardBorder),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                stat.value,
                style: GoogleFonts.outfit(
                  color: AppColors.secondary,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                stat.label,
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(
                  color: AppColors.textPrimary,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _StatItem {
  final String value;
  final String label;

  _StatItem({required this.value, required this.label});
}
