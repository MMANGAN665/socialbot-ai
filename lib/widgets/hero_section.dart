import 'package:flutter/material.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 900;

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF0A1428), // dark navy top
            Color(0xFF1A3A52), // lighter blue bottom
          ],
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(48, 60, 48, 0),
        child: isWide ? _WideLayout() : _NarrowLayout(),
      ),
    );
  }
}

class _WideLayout extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          flex: 5,
          child: Padding(
            padding: const EdgeInsets.only(bottom: 80),
            child: _HeroText(),
          ),
        ),
        const SizedBox(width: 48),
        Expanded(
          flex: 6,
          child: _DashboardMockup(),
        ),
      ],
    );
  }
}

class _NarrowLayout extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _HeroText(),
        const SizedBox(height: 48),
        _DashboardMockup(),
      ],
    );
  }
}

class _HeroText extends StatelessWidget {
  final TextEditingController _emailCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Social proof badge
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.08),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: const Color(0xFFE4F222).withOpacity(0.3)),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.star, color: Color(0xFFE4F222), size: 13),
              SizedBox(width: 6),
              Text(
                '500+ Businesses Growing With AI',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.white70,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 32),

        // Headline — short, punchy, 2 lines
        const Text(
          'Post Less.',
          style: TextStyle(
            fontSize: 56,
            fontWeight: FontWeight.w700,
            color: Colors.white,
            letterSpacing: -1.5,
            height: 1.1,
          ),
        ),
        ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            colors: [Color(0xFFE4F222), Color(0xFFE4F222)],
          ).createShader(bounds),
          child: const Text(
            'Profit More.',
            style: TextStyle(
              fontSize: 56,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              letterSpacing: -1.5,
              height: 1.1,
            ),
          ),
        ),

        const SizedBox(height: 20),

        // Subtext
        const Text(
          'AI-powered social media that grows your business\n24/7 — on autopilot.',
          style: TextStyle(
            fontSize: 16,
            color: Color(0xFFB0B8C8),
            height: 1.6,
          ),
        ),

        const SizedBox(height: 32),

        // Email capture + CTA
        Container(
          constraints: const BoxConstraints(maxWidth: 440),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFE4F222).withOpacity(0.15),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _emailCtrl,
                  decoration: const InputDecoration(
                    hintText: "What's your work email?",
                    hintStyle: TextStyle(
                      fontSize: 14,
                      color: Color(0xFF9CA3AF),
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  ),
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF1A1A2E),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(6),
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE4F222),
                    foregroundColor: const Color(0xFF0A1428),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    textStyle: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                    elevation: 0,
                  ),
                  child: const Text('Start Free Today'),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 14),

        // Trust note
        const Text(
          'No credit card required · Free forever plan available',
          style: TextStyle(
            fontSize: 12,
            color: Color(0xFF6B7280),
          ),
        ),
      ],
    );
  }
}

class _DashboardMockup extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 640),
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xFF1A2A3C),
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(16),
              topRight: Radius.circular(16),
            ),
            border: Border.all(
              color: Colors.white.withOpacity(0.1),
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFE4F222).withOpacity(0.15),
                blurRadius: 40,
                offset: const Offset(0, -8),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(16),
              topRight: Radius.circular(16),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Window chrome
                Container(
                  height: 36,
                  color: const Color(0xFF0D0F1F),
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: Row(
                    children: [
                      _MacDot(const Color(0xFFEF4444)),
                      const SizedBox(width: 5),
                      _MacDot(const Color(0xFFF59E0B)),
                      const SizedBox(width: 5),
                      _MacDot(const Color(0xFF22C55E)),
                      const Spacer(),
                      Container(
                        width: 180,
                        height: 18,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.06),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        alignment: Alignment.center,
                        child: const Text(
                          'app.socialbotai.com',
                          style: TextStyle(fontSize: 10, color: Colors.white24),
                        ),
                      ),
                      const Spacer(),
                    ],
                  ),
                ),
                // Dashboard content
                Container(
                  height: 300,
                  color: const Color(0xFF0D0F1F),
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Sidebar
                      Container(
                        width: 140,
                        decoration: BoxDecoration(
                          color: const Color(0xFF1A2A3C),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('SocialBot AI', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Colors.white)),
                            const SizedBox(height: 16),
                            _SideItem('Dashboard', true),
                            _SideItem('Create', false),
                            _SideItem('Schedule', false),
                            _SideItem('Analytics', false),
                          ],
                        ),
                      ),
                      const SizedBox(width: 14),
                      // Main area
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                _StatCard('47', 'Posts', const Color(0xFFE4F222)),
                                const SizedBox(width: 10),
                                _StatCard('12.4K', 'Reach', const Color(0xFF6C47FF)),
                                const SizedBox(width: 10),
                                _StatCard('3.2x', 'ROI', const Color(0xFFF59E0B)),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                  color: const Color(0xFF151C2C),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                padding: const EdgeInsets.all(12),
                                child: const Center(
                                  child: Text(
                                    '📊 Analytics',
                                    style: TextStyle(color: Colors.white24, fontSize: 12),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MacDot extends StatelessWidget {
  final Color color;
  const _MacDot(this.color);
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 10, height: 10,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

class _SideItem extends StatelessWidget {
  final String label;
  final bool active;
  const _SideItem(this.label, this.active);
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 4),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: active ? const Color(0xFFE4F222).withOpacity(0.15) : Colors.transparent,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.dashboard, size: 12, color: active ? const Color(0xFFE4F222) : Colors.white38),
          const SizedBox(width: 6),
          Text(label, style: TextStyle(fontSize: 10, color: active ? Colors.white : Colors.white38, fontWeight: active ? FontWeight.w600 : FontWeight.w400)),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String value, label;
  final Color color;
  const _StatCard(this.value, this.label, this.color);
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: const Color(0xFF1A2A3C),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: color.withOpacity(0.25)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: color)),
            Text(label, style: const TextStyle(fontSize: 9, color: Colors.white38)),
          ],
        ),
      ),
    );
  }
}
