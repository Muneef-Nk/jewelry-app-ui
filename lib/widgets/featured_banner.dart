import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';

class FeaturedBanner extends StatefulWidget {
  const FeaturedBanner({super.key});

  @override
  State<FeaturedBanner> createState() => _FeaturedBannerState();
}

class _FeaturedBannerState extends State<FeaturedBanner> {
  final PageController _controller = PageController();
  int _currentPage = 0;
  Timer? _timer;

  static const Color gold = Color(0xFFD4AF37);

  final List<_BannerData> banners = [
    _BannerData(
      tag: 'EXCLUSIVE',
      title: 'Royal Diamond\nCollection',
      subtitle: 'Crafted for eternity',
      cta: 'Explore Now',
      imageUrl: 'https://www.onlinepng.com/cdn/shop/files/NEL3618-1.jpg?v=1719401505?w=300&q=80',
    ),
    _BannerData(
      tag: 'NEW SEASON',
      title: 'Golden Hour\nEarrings',
      subtitle: 'Summer 2025 Edit',
      cta: 'Shop Collection',
      imageUrl:
          'https://www.manyavar.com/dw/image/v2/BJZV_PRD/on/demandware.static/-/Library-Sites-ManyavarSharedLibrary/default/dw3253c2aa/Trending%20Designs%20in%20Gold%20for%20Your%20Wedding%20Jewellery%20Ranging%20from%20Mangtika%20to%20Payal_Blog%201.jpg?w=300&q=80',
    ),
    _BannerData(
      tag: 'LIMITED',
      title: 'Emerald Dreams\nNecklace',
      subtitle: 'Only 12 pieces left',
      cta: 'Claim Yours',
      imageUrl:
          'https://cdn.shopify.com/s/files/1/0259/0713/files/freepik__the-style-is-candid-image-photography-with-natural__76801_600x600.png?v=1757916565?w=300&q=80',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _startAutoScroll();
  }

  void _startAutoScroll() {
    _timer = Timer.periodic(const Duration(seconds: 4), (_) {
      if (_controller.hasClients) {
        final next = (_currentPage + 1) % banners.length;
        _controller.animateToPage(
          next,
          duration: const Duration(milliseconds: 600),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 190,
          child: PageView.builder(
            controller: _controller,
            onPageChanged: (i) => setState(() => _currentPage = i),
            itemCount: banners.length,
            itemBuilder: (_, i) => _BannerCard(data: banners[i]),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            banners.length,
            (i) => AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: _currentPage == i ? 20 : 6,
              height: 6,
              decoration: BoxDecoration(
                color: _currentPage == i ? gold : Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _BannerData {
  final String tag;
  final String title;
  final String subtitle;
  final String cta;
  final String imageUrl;

  _BannerData({
    required this.tag,
    required this.title,
    required this.subtitle,
    required this.cta,
    required this.imageUrl,
  });
}

class _BannerCard extends StatelessWidget {
  final _BannerData data;

  const _BannerCard({required this.data});

  static const Color gold = Color(0xFFD4AF37);

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Stack(
        children: [
          // ✅ FULL IMAGE
          Positioned.fill(child: Image.network(data.imageUrl, fit: BoxFit.cover)),

          // ✅ LEFT → RIGHT GRADIENT BLUR (behind text)
          Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            width: 220, // controls blur coverage
            child: ClipRect(
              child: ShaderMask(
                shaderCallback: (rect) => const LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    Colors.white, // full blur on left
                    Colors.transparent, // fade out to right
                  ],
                ).createShader(rect),
                blendMode: BlendMode.dstIn,
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                  child: Container(
                    color: Colors.black.withOpacity(0.15), // subtle darken for text
                  ),
                ),
              ),
            ),
          ),

          // ✅ TEXT CONTENT (no box)
          Positioned(
            left: 16,
            right: 16,
            bottom: 16,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Tag
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(color: gold, width: 0.6),
                  ),
                  child: Text(
                    data.tag,
                    style: const TextStyle(
                      color: gold,
                      fontSize: 9,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 2,
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  data.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    height: 1.2,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  data.subtitle,
                  style: TextStyle(color: Colors.white.withOpacity(0.75), fontSize: 11),
                ),

                const SizedBox(height: 10),

                // CTA
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: gold),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        data.cta,
                        style: const TextStyle(
                          color: gold,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(width: 6),
                      const Icon(Icons.arrow_forward_rounded, color: gold, size: 12),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
