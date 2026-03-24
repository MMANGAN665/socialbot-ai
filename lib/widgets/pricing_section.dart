import 'package:flutter/material.dart';

class PricingSection extends StatelessWidget {
  const PricingSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF0A1428),
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            'PRICING',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Color(0xFFE4F222),
              letterSpacing: 2.5,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Start free. Scale when ready.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              letterSpacing: -1.0,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Founding member rates locked for life. Limited spots available.',
            style: TextStyle(fontSize: 16, color: Color(0xFF6B7280)),
          ),
          const SizedBox(height: 48),
          Wrap(
            spacing: 20,
            runSpacing: 20,
            alignment: WrapAlignment.center,
            children: const [
              _PricingCard(
                tier: 'Starter',
                badge: 'FOUNDING RATE',
                price: '\$79',
                period: '/mo · locked for life',
                highlight: false,
                cta: 'Get Started',
                features: [
                  '1 Brand profile',
                  'AI content generator',
                  '3 social platforms',
                  'Basic analytics',
                  '10 AI videos/month',
                  'Email support',
                ],
              ),
              _PricingCard(
                tier: 'Growth',
                badge: 'MOST POPULAR',
                price: '\$149',
                period: '/mo · founding rate',
                highlight: true,
                cta: 'Start Growing →',
                features: [
                  '3 Brand profiles',
                  'AI content + voice bots',
                  '8 social platforms',
                  'Advanced analytics',
                  '30 AI videos/month',
                  'Avatar library access',
                  'Priority support',
                ],
              ),
              _PricingCard(
                tier: 'Agency',
                badge: 'WHITE LABEL',
                price: '\$197',
                period: '/mo · founding rate',
                highlight: false,
                cta: 'Go Agency',
                features: [
                  'Unlimited brands',
                  'Full voice bot suite',
                  'All platforms',
                  'White-label dashboard',
                  'Unlimited AI videos',
                  'API access',
                  'Dedicated support',
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PricingCard extends StatelessWidget {
  final String tier;
  final String badge;
  final String price;
  final String period;
  final bool highlight;
  final String cta;
  final List<String> features;

  const _PricingCard({
    required this.tier,
    required this.badge,
    required this.price,
    required this.period,
    required this.highlight,
    required this.cta,
    required this.features,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300,
      decoration: BoxDecoration(
        color: highlight ? const Color(0xFFE4F222) : Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(20),
        border: highlight ? null : Border.all(color: Colors.white.withOpacity(0.1)),
        boxShadow: highlight
            ? [
                BoxShadow(
                  color: const Color(0xFFE4F222).withOpacity(0.3),
                  blurRadius: 40,
                  offset: const Offset(0, 16),
                )
              ]
            : null,
      ),
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: highlight
                  ? const Color(0xFF0A1428).withOpacity(0.15)
                  : const Color(0xFFE4F222).withOpacity(0.15),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              badge,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                color: highlight ? const Color(0xFF0A1428) : const Color(0xFFE4F222),
                letterSpacing: 1.0,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            tier,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: highlight ? const Color(0xFF0A1428) : Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                price,
                style: TextStyle(
                  fontSize: 42,
                  fontWeight: FontWeight.w700,
                  color: highlight ? const Color(0xFF0A1428) : Colors.white,
                ),
              ),
              const SizedBox(width: 6),
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(
                  period,
                  style: TextStyle(
                    fontSize: 13,
                    color: highlight
                        ? const Color(0xFF0A1428).withOpacity(0.6)
                        : Colors.white.withOpacity(0.6),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: highlight ? const Color(0xFF0A1428) : const Color(0xFFE4F222),
                foregroundColor: highlight ? const Color(0xFFE4F222) : const Color(0xFF0A1428),
                shape: const StadiumBorder(),
                padding: const EdgeInsets.symmetric(vertical: 14),
                textStyle: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              child: Text(cta),
            ),
          ),
          const SizedBox(height: 24),
          Divider(color: highlight ? Colors.black.withOpacity(0.1) : Colors.white.withOpacity(0.1)),
          const SizedBox(height: 16),
          ...features.map(
            (f) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                children: [
                  Icon(
                    Icons.check_circle,
                    size: 16,
                    color: highlight ? const Color(0xFF0A1428) : const Color(0xFFE4F222),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      f,
                      style: TextStyle(
                        fontSize: 14,
                        color: highlight ? const Color(0xFF0A1428).withOpacity(0.8) : Colors.white.withOpacity(0.8),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
