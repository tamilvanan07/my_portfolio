import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/colors.dart';
import '../widgets/experience_timeline.dart';
import '../widgets/responsive_builder.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveBuilder.isMobile(context);
    final width = ResponsiveBuilder.getWidth(context);
    final double paddingHorizontal = isMobile ? 24.0 : (width > 1200 ? 120.0 : 60.0);

    final experiences = [
      const ExperienceItem(
        role: "Senior Software Developer",
        company: "Dexian Pvt ltd",
        period: "Oct 2025 - Present",
        details: [
          "Developing Aditya Birla App with BLOC Management, employing advanced algorithms to guarantee a safe and highly secure application environment.",
          "Led implementation and UI/logic integration of the UPI scanner module, optimizing performance and establishing smooth payment flows using custom CL (Common Library) integration.",
          "Working closely on B2B Merchant and UPI Payment Apps for ABCD (Aditya Birla Capital), ensuring adherence to strict NPCI guidelines and financial regulations.",
          "Built a Merchant App utilizing the Dio package combined with a custom HybridInterceptor for encrypting and decrypting API request and response data."
        ],
      ),
      const ExperienceItem(
        role: "Flutter Developer",
        company: "Maxpro Technology Pvt ltd",
        period: "July 2023 - Oct 2025",
        details: [
          "Developed multiple highly responsive mobile applications integrated with RESTful APIs, utilizing BLOC for robust state management.",
          "Implemented complex E-Commerce platforms and interactive E-Learning applications from the ground up.",
          "Created an on-device face attendance tracking product and various service-based applications.",
          "Acquired working knowledge of native Kotlin development and integrated on-device AI algorithms using TensorFlow Lite."
        ],
      ),
      const ExperienceItem(
        role: "Junior Software Developer",
        company: "Vish Gyana Technology Solutions",
        period: "June 2022 - May 2023",
        details: [
          "Developed and successfully published the 'Surgtest App', an interactive e-learning platform dedicated to medical postgraduate education, to the Google Play Store and Apple App Store.",
          "Developed responsive mobile applications with Stacked Management, ensuring modular and testable codebases.",
          "Collaborated directly with clients, resolving day-to-day business problems and exceeding expectations on deliverables.",
          "Tracked down complex memory leaks, fixed performance bugs, and integrated Firebase Remote Config for dynamic feature updates."
        ],
      ),
      const ExperienceItem(
        role: "Freelance Flutter Developer",
        company: "Independent Client Projects",
        period: "April 2022 - June 2022",
        details: [
          "Designed and built custom responsive mobile applications utilizing Provider State Management.",
          "Created an IoT-enabled smart app that communicates with connected hardware to unlock physical doors remotely."
        ],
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
                "03. ",
                style: GoogleFonts.outfit(
                  color: AppColors.secondary,
                  fontSize: isMobile ? 18 : 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Flexible(
                child: Text(
                  "Work Experience",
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
          const SizedBox(height: 48),
          // Timeline
          ExperienceTimeline(items: experiences),
        ],
      ),
    );
  }
}
