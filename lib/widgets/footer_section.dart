import 'package:flutter/material.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 768;

    return Container(
      color: const Color(0xFF051219),
      padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 32),
      child: Column(
        children: [
          if (isWide)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 2, child: _BrandCol()),
                const SizedBox(width: 40),
                const Expanded(
                    child: _FooterCol(
                        'Product',
                        ['Features', 'Pricing', 'Avatars', 'Integrations', 'API'])),
                const Expanded(
                    child: _FooterCol(
                        'Industries',
                        ['Real Estate', 'Fitness', 'Legal', 'E-Commerce', 'Coaching'])),
                const Expanded(
                    child: _FooterCol('Support',
                        ['Help Center', 'API Docs', 'Status', 'Privacy Policy'])),
              ],
            )
          else
            Column(
              children: [
                _BrandCol(),
                const SizedBox(height: 32),
                const _FooterCol(
                    'Product', ['Features', 'Pricing', 'Avatars', 'Integrations']),
                const SizedBox(height: 24),
                const _FooterCol('Support', ['Help Center', 'API Docs', 'Privacy']),
              ],
            ),
          const SizedBox(height: 40),
          Divider(color: Colors.white.withOpacity(0.08), height: 1),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                '© 2026 SocialBot AI. All rights reserved.',
                style: TextStyle(fontSize: 13, color: Color(0xFF6B7280)),
              ),
              const Text(
                'Post Less. Profit More.',
                style: TextStyle(
                  fontSize: 13,
                  color: Color(0xFFE4F222),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _BrandCol extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: const Color(0xFFE4F222),
                borderRadius: BorderRadius.circular(7),
              ),
              child: const Icon(Icons.auto_awesome, color: Color(0xFF0A1428), size: 14),
            ),
            const SizedBox(width: 8),
            RichText(
              text: const TextSpan(
                children: [
                  TextSpan(
                    text: 'SocialBot',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  TextSpan(
                    text: ' AI',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFFE4F222),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        const Text(
          'Post Less. Profit More.',
          style: TextStyle(fontSize: 14, color: Color(0xFF6B7280)),
        ),
        const SizedBox(height: 8),
        const Text(
          'AI-powered social media automation\nfor 20+ industries.',
          style: TextStyle(fontSize: 13, color: Color(0xFF4B5563), height: 1.5),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            _SocialIcon(Icons.facebook),
            const SizedBox(width: 12),
            _SocialIcon(Icons.camera_alt),
            const SizedBox(width: 12),
            _SocialIcon(Icons.play_circle_filled),
            const SizedBox(width: 12),
            _SocialIcon(Icons.business_center),
          ],
        ),
      ],
    );
  }
}

class _SocialIcon extends StatelessWidget {
  final IconData icon;
  const _SocialIcon(this.icon);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 34,
      height: 34,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.06),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
      ),
      child: Icon(icon, size: 16, color: const Color(0xFF6B7280)),
    );
  }
}

class _FooterCol extends StatelessWidget {
  final String title;
  final List<String> links;
  const _FooterCol(this.title, this.links);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: Colors.white,
            letterSpacing: 0.3,
          ),
        ),
        const SizedBox(height: 16),
        ...links.map(
          (l) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: GestureDetector(
              onTap: () {},
              child: Text(
                l,
                style: const TextStyle(
                  fontSize: 13,
                  color: Color(0xFF6B7280),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
