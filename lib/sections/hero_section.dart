import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/colors.dart';
import '../widgets/responsive_builder.dart';

class HeroSection extends StatelessWidget {
  final VoidCallback onViewWork;
  final VoidCallback onContactMe;

  const HeroSection({
    super.key,
    required this.onViewWork,
    required this.onContactMe,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveBuilder.isMobile(context);
    final width = ResponsiveBuilder.getWidth(context);

    // Padding responsive
    final double paddingHorizontal = isMobile ? 24.0 : (width > 1200 ? 120.0 : 60.0);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: paddingHorizontal, vertical: isMobile ? 64.0 : 120.0),
      child: ResponsiveBuilder(
        mobile: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _buildAvatar(120),
            const SizedBox(height: 32),
            _buildInfoColumn(context, isMobile: true),
          ],
        ),
        desktop: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              flex: 3,
              child: _buildInfoColumn(context, isMobile: false),
            ),
            const SizedBox(width: 48),
            Expanded(
              flex: 2,
              child: Center(child: _buildAvatar(240)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAvatar(double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: AppColors.primaryGradient,
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.3),
            blurRadius: 30,
            offset: const Offset(0, 10),
          )
        ],
        border: Border.all(color: AppColors.textPrimary.withOpacity(0.1), width: 4),
      ),
      child: Center(
        child: Text(
          "T",
          style: GoogleFonts.outfit(
            color: AppColors.textPrimary,
            fontSize: size * 0.45,
            fontWeight: FontWeight.bold,
            letterSpacing: -2,
          ),
        ),
      ),
    );
  }

  Widget _buildInfoColumn(BuildContext context, {required bool isMobile}) {
    final alignment = isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start;
    final textAlignment = isMobile ? TextAlign.center : TextAlign.start;

    return Column(
      crossAxisAlignment: alignment,
      children: [
        // Badge
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: AppColors.secondary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: AppColors.secondary.withOpacity(0.3)),
          ),
          child: Text(
            "AVAILABLE FOR OPPORTUNITIES",
            style: GoogleFonts.outfit(
              color: AppColors.secondary,
              fontSize: 12,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
            ),
          ),
        ),
        const SizedBox(height: 24),
        // Greeting & Name
        RichText(
          textAlign: textAlignment,
          text: TextSpan(
            style: GoogleFonts.outfit(
              fontSize: isMobile ? 38 : 64,
              fontWeight: FontWeight.bold,
              height: 1.15,
            ),
            children: [
              TextSpan(
                text: "Hi, I'm ",
                style: TextStyle(color: AppColors.textPrimary),
              ),
              WidgetSpan(
                alignment: PlaceholderAlignment.middle,
                child: ShaderMask(
                  shaderCallback: (bounds) => AppColors.primaryGradient.createShader(bounds),
                  child: Text(
                    "Tamilvanan",
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: isMobile ? 38 : 64,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        // Subtitle / Profession
        Text(
          "Flutter Developer specializing in UPI & FinTech",
          textAlign: textAlignment,
          style: GoogleFonts.outfit(
            color: AppColors.textPrimary,
            fontSize: isMobile ? 20 : 28,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 16),
        // Brief summary
        Text(
          "With over 4 years of experience, I build robust, high-performance mobile and web applications. "
          "I specialize in state-management (Bloc, Provider, Stacked), local databases (Hive, Sqflite, ObjectBox), "
          "and integrating complex payment features (UPI, Razorpay, PayU).",
          textAlign: textAlignment,
          style: GoogleFonts.inter(
            color: AppColors.textSecondary,
            fontSize: 16,
            height: 1.6,
          ),
        ),
        const SizedBox(height: 36),
        // Call to action buttons
        Wrap(
          spacing: 16,
          runSpacing: 16,
          alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
          children: [
            ElevatedButton(
              onPressed: onViewWork,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                elevation: 4,
                padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "View Projects",
                    style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(width: 8),
                  const Icon(Icons.arrow_downward_rounded, size: 18),
                ],
              ),
            ),
            OutlinedButton(
              onPressed: onContactMe,
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.textPrimary,
                side: BorderSide(color: AppColors.cardBorder, width: 2),
                padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                "Contact Me",
                style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
        const SizedBox(height: 32),
        // Social icons
        Row(
          mainAxisAlignment: isMobile ? MainAxisAlignment.center : MainAxisAlignment.start,
          children: [
            _buildSocialIcon(
              icon: Icons.chat_bubble_outline_rounded,
              tooltip: "LinkedIn",
              url: "https://www.linkedin.com/in/tamil-vanan-manimuthu-740b97203/",
            ),
            const SizedBox(width: 16),
            _buildSocialIcon(
              icon: Icons.mail_outline_rounded,
              tooltip: "Email",
              url: "mailto:tamilvananvanan120@gmail.com",
            ),
            const SizedBox(width: 16),
            _buildSocialIcon(
              icon: Icons.phone_android_rounded,
              tooltip: "Phone",
              url: "tel:+918072880711",
            ),
          ],
        )
      ],
    );
  }

  Widget _buildSocialIcon({
    required IconData icon,
    required String tooltip,
    required String url,
  }) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: () async {
          final uri = Uri.parse(url);
          if (await canLaunchUrl(uri)) {
            await launchUrl(uri);
          }
        },
        borderRadius: BorderRadius.circular(12),
        child: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: AppColors.cardBg,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.cardBorder),
          ),
          child: Icon(
            icon,
            color: AppColors.textSecondary,
            size: 20,
          ),
        ),
      ),
    );
  }
}
