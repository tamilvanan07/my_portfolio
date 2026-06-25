import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/colors.dart';
import '../widgets/project_card.dart';
import '../widgets/responsive_builder.dart';

class ProjectItem {
  final String title;
  final String description;
  final String? longDescription;
  final String platform;
  final List<String> tags;

  const ProjectItem({
    required this.title,
    required this.description,
    this.longDescription,
    required this.platform,
    required this.tags,
  });
}

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveBuilder.isMobile(context);
    final width = ResponsiveBuilder.getWidth(context);
    final double paddingHorizontal = isMobile ? 24.0 : (width > 1200 ? 120.0 : 60.0);

    final projects = [
      const ProjectItem(
        title: "ABCD UPI & PPI",
        platform: "Mobile App",
        description: "A production-grade banking app with robust UPI scanner, wallet modules, and MPIN biometrics integrations.",
        longDescription: "Developed and optimized two primary financial modules:\n\n"
            "• UPI Payment Module: Spearheaded performance improvements, direct API integration for payments, and standard CL (Common Library) compliance.\n\n"
            "• PPI (Wallet) Payment: Built the wallet payment flow supporting BBPS bill payments, P2P transfers, and replaced standard PIN entry with secure fingerprint authentication for MPIN setup.",
        tags: ["Flutter", "UPI", "Biometrics", "FinTech", "Bloc"],
      ),
      const ProjectItem(
        title: "ABCD Merchant",
        platform: "Mobile App",
        description: "A B2B merchant ecosystem designed for high-volume financial transactions and business services.",
        longDescription: "Designed as a comprehensive business companion to the ABCD Super App. "
            "It empowers merchants with high-volume transaction processing, daily settlement sheets, business profile management, "
            "and secure payouts using custom Interceptors for encrypted network operations.",
        tags: ["Flutter", "B2B", "API Encryption", "Dio", "Payments"],
      ),
      const ProjectItem(
        title: "Attendance App",
        platform: "Mobile App (AI & IoT)",
        description: "Offline attendance system combining Flutter with native Kotlin, TensorFlow Lite, and local Vector DB.",
        longDescription: "Created an intelligent offline attendance platform:\n\n"
            "• AI Core: Written in native Kotlin utilizing TensorFlow Lite for face biometric extraction.\n\n"
            "• UI & Presentation: Built in Flutter with clean animations.\n\n"
            "• Database: Uses an offline Vector Database stored on-device to cache and run multidimensional array matches for over 2,000 face records completely offline.",
        tags: ["Flutter", "Kotlin", "TensorFlow Lite", "Vector DB", "Biometrics"],
      ),
      const ProjectItem(
        title: "Ambika Mid App",
        platform: "Web App",
        description: "An administrative web application built from scratch to view and reconcile client transactions.",
        longDescription: "A administrative dashboard built with Flutter Web from scratch. "
            "Allows accounting teams to view, filter, and export cash collection amounts submitted by field employees. "
            "Utilizes modern navigation packages (`auto_route`) designed specifically for URL sync and deep-linking in web browsers.",
        tags: ["Flutter Web", "Dashboard", "Auto Route", "Data Reconcile"],
      ),
      const ProjectItem(
        title: "Indiashoppe",
        platform: "Mobile App",
        description: "An interactive e-commerce shopping platform featuring over 100+ product lines built with MVVM.",
        longDescription: "A full-scale B2C e-commerce platform allowing customers to browse, cart, and purchase items. "
            "Built on a strict MVVM (Model-View-ViewModel) architecture using Stacked state management to ensure complete "
            "test coverage and high performance under heavy load.",
        tags: ["Flutter", "E-Commerce", "Stacked", "MVVM", "Payment Gateway"],
      ),
      const ProjectItem(
        title: "Midigiworld",
        platform: "Mobile App",
        description: "An interactive e-learning platform featuring live classes, active chats, and query resolution.",
        longDescription: "Developed the mobile interface for an online education portal. "
            "Students can participate in live classes, interact via real-time WebSocket chats, "
            "raise doubts to instructors, and access saved learning assets.",
        tags: ["Flutter", "WebSockets", "Live Video", "E-Learning"],
      ),
      const ProjectItem(
        title: "Surgtest App",
        platform: "Mobile App",
        description: "An e-learning app using Stacked state management, offering questions and answers for NEET PG medical preparation.",
        longDescription: "Surgtest is an education platform for medical postgraduate aspirants:\n\n"
            "• State Management: Engineered using Stacked State Management to support structured MVVM flow.\n\n"
            "• Question & Answer Bank: Built an interactive module for medical professionals to study questions, read explanations, choose test sets, and track their NEET PG preparation progress.",
        tags: ["Flutter", "Stacked", "MVVM", "NEET PG", "E-Learning"],
      ),
      const ProjectItem(
        title: "Ambika Chits App",
        platform: "Mobile App (Offline First)",
        description: "An offline-first chit collection app for field employees utilizing Hive Database.",
        longDescription: "An offline-first application designed for field agents collecting payments. "
            "Features a custom-designed UI built from scratch and leverages Hive DB for lightweight, "
            "ultra-fast local storage. Transactions are cached locally and automatically sync with the server "
            "when an internet connection is established.",
        tags: ["Flutter", "Hive DB", "Offline Sync", "Custom UI"],
      ),
    ];

    int gridColumns = 1;
    if (width >= 1100) {
      gridColumns = 3;
    } else if (width >= 700) {
      gridColumns = 2;
    }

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
                "04. ",
                style: GoogleFonts.outfit(
                  color: AppColors.secondary,
                  fontSize: isMobile ? 18 : 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Flexible(
                child: Text(
                  "Projects I've Built",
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
          // Grid
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: projects.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: gridColumns,
              crossAxisSpacing: 24,
              mainAxisSpacing: 24,
              childAspectRatio: isMobile ? 1.3 : 1.15,
            ),
            itemBuilder: (context, index) {
              final project = projects[index];
              return ProjectCard(
                title: project.title,
                platform: project.platform,
                description: project.description,
                longDescription: project.longDescription,
                tags: project.tags,
              );
            },
          ),
        ],
      ),
    );
  }
}
