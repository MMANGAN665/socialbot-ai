import 'package:flutter/material.dart';

class FeaturesSection extends StatelessWidget {
  const FeaturesSection({super.key});

  static const _features = [
    _Feature(Icons.auto_awesome, 'AI Content Generation',
        'Industry-specific captions, hashtags, and posts generated in seconds — no copywriter needed.'),
    _Feature(Icons.schedule_send, 'Auto-Scheduling',
        'Post to Instagram, TikTok, Facebook, LinkedIn & more — completely hands free.'),
    _Feature(Icons.record_voice_over, 'Voice Bot Campaigns',
        'Re-engage lost leads automatically with AI-powered outbound call sequences.'),
    _Feature(Icons.video_library, 'AI Video Creation',
        'Turn your content into polished branded video with your custom industry avatar.'),
    _Feature(Icons.people_alt, '20 Industry Avatars',
        'Pre-built for Real Estate, Fitness, Legal, E-Commerce, Coaching, and 15 more.'),
    _Feature(Icons.analytics, 'Analytics Dashboard',
        'Track engagement, follower growth, and revenue impact across every platform in one view.'),
  ];

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 768;

    return Container(
      color: const Color(0xFFF7F8FC),
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            'FEATURES',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Color(0xFFE4F222),
              letterSpacing: 2.5,
            ),
          ),
          const SizedBox(height: 12),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: const Text(
              'Everything your social media needs — automated.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1A1A2E),
                letterSpacing: -1.0,
                height: 1.1,
              ),
            ),
          ),
          const SizedBox(height: 48),
          Wrap(
            spacing: 20,
            runSpacing: 20,
            alignment: WrapAlignment.center,
            children: _features
                .map((f) => _FeatureCard(feature: f, isWide: isWide))
                .toList(),
          ),
        ],
      ),
    );
  }
}

class _Feature {
  final IconData icon;
  final String title;
  final String body;
  const _Feature(this.icon, this.title, this.body);
}

class _FeatureCard extends StatelessWidget {
  final _Feature feature;
  final bool isWide;
  const _FeatureCard({required this.feature, required this.isWide});

  @override
  Widget build(BuildContext context) {
    final cardWidth = isWide
        ? (MediaQuery.of(context).size.width - 68) / 3
        : double.infinity;

    return Container(
      width: cardWidth.clamp(260.0, 380.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5E7EB)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: const Color(0xFFE4F222).withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(feature.icon, color: const Color(0xFFE4F222), size: 22),
          ),
          const SizedBox(height: 16),
          Text(
            feature.title,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1A1A2E),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            feature.body,
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF6B7280),
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}
