import 'package:flutter/material.dart';
import '../widgets/nav_bar.dart';
import '../widgets/hero_section.dart';
import '../widgets/stats_bar.dart';
import '../widgets/features_section.dart';
import '../widgets/pricing_section.dart';
import '../widgets/testimonials_section.dart';
import '../widgets/footer_section.dart';

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A1428),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: const [
            NavBar(),
            HeroSection(),
            StatsBar(),
            FeaturesSection(),
            PricingSection(),
            TestimonialsSection(),
            FooterSection(),
          ],
        ),
      ),
    );
  }
}
