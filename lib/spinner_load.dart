import 'package:flutter/material.dart';
import 'skeleton_cards.dart';

class SpinnerNewsCardDemo extends StatefulWidget {
  const SpinnerNewsCardDemo({super.key});

  @override
  State<SpinnerNewsCardDemo> createState() => _SpinnerNewsCardDemoState();
}

class _SpinnerNewsCardDemoState extends State<SpinnerNewsCardDemo> {
  static const int _itemCount = 4;
  static const _imageUrls = [
    'https://picsum.photos/seed/spinner0/600/260',
    'https://picsum.photos/seed/spinner1/600/260',
    'https://picsum.photos/seed/spinner2/600/260',
    'https://picsum.photos/seed/spinner3/600/260',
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
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: _itemCount,
      separatorBuilder: (_, __) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        return NewsCardLoaded(
          title: 'Dummy news headline #${index + 1}',
          subtitle:
              'This is some dummy description text to simulate a news summary.',
          imageUrl: _imageUrls[index],
        );
      },
    );
  }
}

