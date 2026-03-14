import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

class ImageCarousel extends StatefulWidget {
  final List<String> imageUrls;
  final Function(String) onDoubleTap;

  const ImageCarousel({
    super.key,
    required this.imageUrls,
    required this.onDoubleTap,
  });

  @override
  State<ImageCarousel> createState() => _ImageCarouselState();
}

class _ImageCarouselState extends State<ImageCarousel> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SizedBox(
          height: 400,
          child: PageView.builder(
            controller: _pageController,
            onPageChanged: (index) => setState(() => _currentPage = index),
            itemCount: widget.imageUrls.length,
            itemBuilder: (context, index) {
              return GestureDetector(
                onDoubleTap: () => widget.onDoubleTap(widget.imageUrls[index]),
                child: _ZoomableImageWidget(
                  imageUrl: widget.imageUrls[index],
                  child: Container(
                    width: double.infinity,
                    height: 400,
                    child: CachedNetworkImage(
                      imageUrl: widget.imageUrls[index],
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: 400,
                      memCacheWidth: 400,
                      memCacheHeight: 400,
                      fadeInDuration: Duration.zero,
                      placeholderFadeInDuration: Duration.zero,
                      placeholder: (context, url) => Container(
                        width: double.infinity,
                        height: 400,
                        color: Colors.grey[300],
                        child: Center(
                          child: CircularProgressIndicator(color: Colors.grey[600]),
                        ),
                      ),
                      errorWidget: (context, url, error) => Container(
                        width: double.infinity,
                        height: 400,
                        color: Colors.grey[300],
                        child: Center(
                          child: Icon(Icons.error, color: Colors.grey[600], size: 40),
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        if (widget.imageUrls.length > 1)
          Positioned(
            top: 8,
            right: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.6),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '${_currentPage + 1}/${widget.imageUrls.length}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        if (widget.imageUrls.length > 1)
          Positioned(
            bottom: 8,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                widget.imageUrls.length,
                (index) => Container(
                  margin: const EdgeInsets.symmetric(horizontal: 2),
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _currentPage == index
                        ? const Color(0xFF0095F6)
                        : Colors.white.withValues(alpha: 0.5),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _ZoomableImageWidget extends StatefulWidget {
  final String imageUrl;
  final Widget child;

  const _ZoomableImageWidget({
    required this.imageUrl,
    required this.child,
  });

  @override
  State<_ZoomableImageWidget> createState() => _ZoomableImageWidgetState();
}

class _ZoomableImageWidgetState extends State<_ZoomableImageWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<Offset> _positionAnimation;
  
  double _scale = 1.0;
  Offset _position = Offset.zero;
  bool _isZooming = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onScaleStart(ScaleStartDetails details) {
    _controller.stop();
    setState(() => _isZooming = true);
  }

  void _onScaleUpdate(ScaleUpdateDetails details) {
    setState(() {
      _scale = details.scale.clamp(1.0, 5.0);
      if (_scale > 1.0) {
        _position = details.focalPoint - Offset(200, 200);
      }
    });
  }

  void _onScaleEnd(ScaleEndDetails details) {
    if (_scale > 1.0) {
      _scaleAnimation = Tween<double>(begin: _scale, end: 1.0)
          .animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
      _positionAnimation = Tween<Offset>(begin: _position, end: Offset.zero)
          .animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
      
      _controller.forward(from: 0).then((_) {
        setState(() {
          _scale = 1.0;
          _position = Offset.zero;
          _isZooming = false;
        });
      });
    } else {
      setState(() => _isZooming = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        widget.child,
        if (_isZooming)
          Positioned.fill(
            child: Container(
              color: Colors.black.withOpacity(0.8),
              child: Center(
                child: AnimatedBuilder(
                  animation: _controller,
                  builder: (context, child) {
                    final scale = _controller.isAnimating ? _scaleAnimation.value : _scale;
                    final position = _controller.isAnimating ? _positionAnimation.value : _position;
                    
                    return Transform.translate(
                      offset: position,
                      child: Transform.scale(
                        scale: scale,
                        child: GestureDetector(
                          onScaleStart: _onScaleStart,
                          onScaleUpdate: _onScaleUpdate,
                          onScaleEnd: _onScaleEnd,
                          child: widget.child,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        if (!_isZooming)
          Positioned.fill(
            child: GestureDetector(
              onScaleStart: _onScaleStart,
              onScaleUpdate: _onScaleUpdate,
              onScaleEnd: _onScaleEnd,
              child: Container(color: Colors.transparent),
            ),
          ),
      ],
    );
  }
}
