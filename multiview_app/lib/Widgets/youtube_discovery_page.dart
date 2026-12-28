
import 'package:material_ui/material_ui.dart';
import 'package:signals/signals_hooks.dart';

import 'package:multiview_app/Receiver%20models/video_data.dart';
import 'package:multiview_app/youtube_handler.dart';

final YoutubeHandler youtubeHandler = YoutubeHandler();

class YoutubeDiscoveryPage extends StatefulWidget {
  const YoutubeDiscoveryPage({super.key});

  @override
  State<YoutubeDiscoveryPage> createState() =>
      _YoutubeDiscoveryPageState();
}

class _YoutubeDiscoveryPageState extends State<YoutubeDiscoveryPage> {
  Signal<List<Video>> more_videos = signal<List<Video>>([]);

  late final Computed<bool> _hasVideos =
      computed(() => more_videos.value.isNotEmpty);

  final Signal<bool> _isLoadingMoreSignal = signal<bool>(false);
  final Signal<bool> _isLoadingSignal = signal<bool>(false);

  @override
  void initState() {
    super.initState();
    _initVideos();
  }

  @override
  void dispose() {
    more_videos.dispose();
    _isLoadingMoreSignal.dispose();
    _isLoadingSignal.dispose();
    _hasVideos.dispose();
    super.dispose();
  }

  Future<void> _initVideos() async {
    if (_isLoadingSignal.value) return;

    debugPrint('1. Starting video initialization');

    batch(() {
      _isLoadingSignal.value = true;
    });

    try {
      debugPrint('2. Calling YouTube API');
      final fetched = await youtubeHandler.fetchVideos();

      debugPrint('3. API returned ${fetched.length} videos');

      if (!mounted) return;

      batch(() {
        more_videos.value = fetched;
        _isLoadingSignal.value = false;
      });

      debugPrint('4. Finished updating videos');
    } catch (e) {
      debugPrint('ERROR: $e');  
      if (!mounted) return;

      debugPrint('Failed to load initial videos: $e');

      batch(() {
        _isLoadingSignal.value = false;
      });
    }
  }

  String _formatViewCount(String views) {
    final count = int.tryParse(views);

    if (count == null || count < 0) return '';

    if (count >= 1000000000) {
      return '${(count / 1000000000).toStringAsFixed(1)}B views';
    }

    if (count >= 1000000) {
      return '${(count / 1000000).toStringAsFixed(1)}M views';
    }

    if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}K views';
    }

    return '$views views';
  }

  Widget _buildVideo(Video video) {
    final double dpr = MediaQuery.of(context).devicePixelRatio;

    const double horizontalMargin = 12.0;

    final double cardWidth =
        (MediaQuery.of(context).size.width -
                (horizontalMargin * 2))
            .clamp(200.0, 600.0);

    final double thumbHeight = cardWidth * 9 / 16;

    final String formattedViews =
        _formatViewCount(video.viewCount.toString());

    return GestureDetector(
      child: Container(
        margin: const EdgeInsets.symmetric(
          horizontal: horizontalMargin,
          vertical: 6.0,
        ),
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10.0),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              offset: Offset(0, 1),
              blurRadius: 4.0,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: thumbHeight,
              child: Image.network(
                video.thumbnailUrl,
                fit: BoxFit.cover,
                width: double.infinity,
                cacheWidth: (cardWidth * dpr).round(),
                cacheHeight: (thumbHeight * dpr).round(),
                gaplessPlayback: true,
                errorBuilder: (context, error, stackTrace) =>
                    Container(
                  color: Colors.black12,
                  alignment: Alignment.center,
                  child: const Icon(
                    Icons.broken_image,
                    size: 28,
                    color: Colors.black54,
                  ),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(
                  12.0, 10.0, 12.0, 12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    video.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 15.5,
                      fontWeight: FontWeight.w500,
                      height: 1.25,
                    ),
                  ),

                  if (formattedViews.isNotEmpty) ...[
                    const SizedBox(height: 4.0),
                    Text(
                      formattedViews,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.black54,
                        fontSize: 13.0,
                        height: 1.2,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _loadMoreVideos() async {
    if (_isLoadingSignal.value ||
        _isLoadingMoreSignal.value) {
      return;
    }

    batch(() {
      _isLoadingMoreSignal.value = true;
    });

    try {
      final fetched = await youtubeHandler.fetchVideos();

      if (!mounted) return;

      batch(() {
        more_videos.value = [
          ...more_videos.value,
          ...fetched,
        ];

        _isLoadingMoreSignal.value = false;
      });
    } catch (e) {
      if (!mounted) return;

      debugPrint('Failed to load more videos: $e');

      batch(() {
        _isLoadingMoreSignal.value = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: NotificationListener<ScrollNotification>(
        onNotification: (scrollDetails) {
          if (scrollDetails.metrics.pixels >=
              scrollDetails.metrics.maxScrollExtent - 100) {
            _loadMoreVideos();
          }

          return false;
        },
        child: SignalBuilder(
          builder: (BuildContext context) {
            final videos = more_videos.value;
            final hasVideos = _hasVideos.value;
            final isLoading = _isLoadingSignal.value;
            final isLoadingMore = _isLoadingMoreSignal.value;

            if (isLoading && !hasVideos) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            if (!hasVideos) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('No videos available.'),
                    const SizedBox(height: 12.0),
                    ElevatedButton.icon(
                      onPressed: _initVideos,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Reload'),
                    ),
                  ],
                ),
              );
            }

            return ListView.builder(
              itemCount: videos.length + (isLoadingMore ? 1 : 0),
              itemBuilder: (context, index) {
                if (index >= videos.length) {
                  return const Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Center(
                      child: CircularProgressIndicator(),
                    ),
                  );
                }

                return _buildVideo(videos[index]);
              },
            );
          },
        ),
      ),
    );
  }
}
