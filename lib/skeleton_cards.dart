import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class SkeletonNewsCardDemo extends StatefulWidget {
  const SkeletonNewsCardDemo({super.key});

  @override
  State<SkeletonNewsCardDemo> createState() => _SkeletonNewsCardDemoState();
}

class _SkeletonNewsCardDemoState extends State<SkeletonNewsCardDemo> {
  static const int _itemCount = 4;
  static const _imageUrls = [
    'https://picsum.photos/seed/news0/600/260',
    'https://picsum.photos/seed/news1/600/260',
    'https://picsum.photos/seed/news2/600/260',
    'https://picsum.photos/seed/news3/600/260',
  ];

  bool _isLoading = true;
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_started) {
      _started = true;
      _precacheAllImages();
    }
  }

  Future<void> _precacheAllImages() async {
    await Future.wait([
      Future.delayed(const Duration(seconds: 5)),
      ..._imageUrls.map((url) =>
          precacheImage(NetworkImage(url), context).catchError((_) {})),
    ]);
    if (!mounted) return;
    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: _isLoading,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            for (int i = 0; i < _itemCount; i++) ...[
              if (i > 0) const SizedBox(height: 16),
              NewsCardLoaded(
                title: 'Dummy news headline #${i + 1}',
                subtitle:
                    'This is some dummy description text to simulate a news summary.',
                imageUrl: _imageUrls[i],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class NewsCardLoaded extends StatelessWidget {
  const NewsCardLoaded({
    required this.title,
    required this.subtitle,
    required this.imageUrl,
    super.key,
  });

  final String title;
  final String subtitle;
  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 18,
                  backgroundColor: Color(0xFFE0E0E0),
                  child: Icon(
                    Icons.article_outlined,
                    color: Colors.black54,
                    size: 18,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Flutter Daily',
                        style: theme.textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '2 min ago',
                        style: theme.textTheme.bodySmall
                            ?.copyWith(color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.more_horiz,
                  color: Colors.grey,
                )
              ],
            ),
          ),
          ClipRRect(
            borderRadius: BorderRadius.circular(0),
            child: AspectRatio(
              aspectRatio: 16 / 9,
              child: Skeleton.replace(
                width: double.infinity,
                height: double.infinity,
                child: Image.network(
                  imageUrl,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 8),
                Text(
                  subtitle,
                  style: theme.textTheme.bodyMedium
                      ?.copyWith(color: Colors.grey[700]),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

