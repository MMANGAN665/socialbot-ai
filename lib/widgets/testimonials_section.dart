import 'package:flutter/material.dart';

class TestimonialsSection extends StatelessWidget {
  const TestimonialsSection({super.key});

  static const _testimonials = [
    _Testimonial(
      quote:
          'SocialBot AI saves me 15 hours a week. My listings get more engagement than ever and I haven\'t written a caption myself in months.',
      name: 'Sarah M.',
      title: 'Real Estate Agent · Boston, MA',
      initials: 'SM',
      color: Color(0xFFE4F222),
    ),
    _Testimonial(
      quote:
          'I was spending \$2,000/month on a social media manager. Now I pay \$149 and get better results. It\'s insane.',
      name: 'Marcus T.',
      title: 'Fitness Studio Owner · Austin, TX',
      initials: 'MT',
      color: Color(0xFF6C47FF),
    ),
    _Testimonial(
      quote:
          'The voice bot campaign brought back 11 old clients in the first week. I\'d written those leads off. ROI was immediate.',
      name: 'Jennifer K.',
      title: 'Business Coach · Miami, FL',
      initials: 'JK',
      color: Color(0xFFF59E0B),
    ),
    _Testimonial(
      quote:
          'My law firm needed industry-specific content. The Legal avatar nailed our tone perfectly on day one. Clients keep commenting on our posts.',
      name: 'David R.',
      title: 'Attorney · Chicago, IL',
      initials: 'DR',
      color: Color(0xFFEC4899),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF7F8FC),
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            'RESULTS',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Color(0xFFE4F222),
              letterSpacing: 2.5,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Real businesses. Real results.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1A1A2E),
              letterSpacing: -1.0,
            ),
          ),
          const SizedBox(height: 48),
          SizedBox(
            height: 240,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              itemCount: _testimonials.length,
              separatorBuilder: (_, __) => const SizedBox(width: 20),
              itemBuilder: (context, i) =>
                  _TestimonialCard(t: _testimonials[i]),
            ),
          ),
        ],
      ),
    );
  }
}

class _Testimonial {
  final String quote;
  final String name;
  final String title;
  final String initials;
  final Color color;
  const _Testimonial({
    required this.quote,
    required this.name,
    required this.title,
    required this.initials,
    required this.color,
  });
}

class _TestimonialCard extends StatelessWidget {
  final _Testimonial t;
  const _TestimonialCard({required this.t});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 320,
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
          Row(
            children: List.generate(
              5,
              (_) => const Icon(Icons.star, color: Color(0xFFE4F222), size: 16),
            ),
          ),
          const SizedBox(height: 14),
          Expanded(
            child: Text(
              '"${t.quote}"',
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF1A1A2E),
                height: 1.65,
              ),
              overflow: TextOverflow.fade,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: t.color.withOpacity(0.15),
                child: Text(
                  t.initials,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: t.color,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      t.name,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1A1A2E),
                      ),
                    ),
                    Text(
                      t.title,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF6B7280),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
