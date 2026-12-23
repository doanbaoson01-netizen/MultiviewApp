import 'package:multiview_app/Receiver%20models/video_data.dart';
import 'package:multiview_app/Widgets/multiview_webview_widget.dart';
import 'package:multiview_app/youtube_handler.dart';
import 'package:signals/signals_hooks.dart';

import 'youtube_player_widget.dart';
import 'package:material_ui/material_ui.dart';
import 'package:multiview_app/Widgets/login_widget.dart';


final YoutubeHandler youtube_handler= YoutubeHandler();

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title, required this.onAddCellReady});
  final String title;
  final void Function(Future<void> Function()) onAddCellReady;
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  Signal<List<Video>> more_videos=signal<List<Video>>([]);
  late final Computed<bool> _hasVideos = computed(() => more_videos.value.isNotEmpty);
  final Signal<bool> _isLoadingMoreSignal = signal<bool>(false);
  final Signal<bool> _isLoadingSignal = signal<bool>(false);


@override
void dispose() {
  more_videos.dispose();
  _isLoadingMoreSignal.dispose();
  _isLoadingSignal.dispose();
  _hasVideos.dispose();
  super.dispose();
}
  @override
  void initState() {
    super.initState();
    _initVideos();
  }

  Future<void>_initVideos() async {
  if (_isLoadingSignal.value) return;

  batch(() {
    _isLoadingSignal.value = true;
  });

  try {
    final fetched = await youtube_handler.fetchVideos();
    if (!mounted) return;
    final typedVideos = fetched.cast<Video>();
    batch(() {
      more_videos.value = typedVideos;
      _isLoadingSignal.value = false;
    });
  } catch (e) {
    if (!mounted) return;
    debugPrint('Failed to load initial videos: $e');
    batch(() {
      _isLoadingSignal.value = false;
    });
  }
}

  String _formatViewCount(String views) {
    if (int.fromEnvironment(views) == null || int.fromEnvironment(views) < 0) return '';
    if (int.fromEnvironment(views) >= 1000000000) {
      return '${(int.fromEnvironment(views) / 1000000000).toStringAsFixed(1)}B views';
    }
    if (int.fromEnvironment(views) >= 1000000) {
      return '${(int.fromEnvironment(views) / 1000000).toStringAsFixed(1)}M views';
    }
    if (int.fromEnvironment(views) >= 1000) {
      return '${(int.fromEnvironment(views) / 1000).toStringAsFixed(1)}K views';
    }
    return '$views views';
  }
  Widget _buildVideo(Video video) {
    final double dpr = MediaQuery.of(context).devicePixelRatio;
    const double horizontalMargin = 12.0;
    final double cardWidth =
    (MediaQuery.of(context).size.width - (horizontalMargin * 2)).clamp(200.0, 600.0);
    final double thumbHeight = cardWidth * 9 / 16;
    final String formattedViews = _formatViewCount(video.viewCount.toString());
    return GestureDetector(
      // onTap: () => Navigator.push(
      //   context,
      //   MaterialPageRoute(
      //     builder: (_) => VideoScreen(id: video.id),
      //   ),
      // ),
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
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            SizedBox(
              height: thumbHeight,
              child: Image.network(
                video.thumbnailUrl,
                fit: BoxFit.cover,
                width: double.infinity,
                cacheWidth: (cardWidth * dpr).round(),
                cacheHeight: (thumbHeight * dpr).round(),
                gaplessPlayback: true,
                errorBuilder: (context, error, stackTrace) => Container(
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
              padding: const EdgeInsets.fromLTRB(12.0, 10.0, 12.0, 12.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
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
              ]
              )
            ),
          ],
        ),
      ),
    );
  }




  Future<void>_loadMoreVideos() async {
  if (_isLoadingSignal.value || _isLoadingMoreSignal.value) return;
  batch(() {
    _isLoadingMoreSignal.value = true;
  });
  try {
    final fetched = await youtube_handler.fetchVideos();
    final typedVideos = fetched.cast<Video>();
    batch(() {
      // Assign a new list reference so Signal notifies subscribers reliably
      more_videos.value = [...more_videos.value, ...typedVideos];
      _isLoadingMoreSignal.value = false;
    });
  } catch (e) {
    if (!mounted) return;
    batch(() {
      // _errorMessageSignal.value = 'Failed to load more videos: $e';
      _isLoadingMoreSignal.value = false;
    });
  }
}

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return
     Scaffold(
        body:SafeArea(top: true,
          child: Column(
            children: [ Container(decoration: BoxDecoration(border: Border.all(color: Colors.black, width: 2)),

                child: Row(mainAxisAlignment: MainAxisAlignment.center,children: [
                  IconButton(onPressed: (){Navigator.push(context,
                      MaterialPageRoute(builder: ((context) => LoginPage(onAddCellReady: widget.onAddCellReady))));},
                      icon: CircleAvatar(child: Icon(Icons.person),)),
                  Expanded(child: SingleChildScrollView(scrollDirection: Axis.horizontal, child: Row(
                    children: [
                      IconButton(onPressed: (){}, icon: CircleAvatar()),
                      IconButton(onPressed: (){}, icon: CircleAvatar()),
                      IconButton(onPressed: (){}, icon: CircleAvatar()),
                      IconButton(onPressed: (){}, icon: CircleAvatar()),
                      IconButton(onPressed: (){}, icon: CircleAvatar()),
                      IconButton(onPressed: (){}, icon: CircleAvatar()),
                      IconButton(onPressed: (){}, icon: CircleAvatar())],
                  ),))])),
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black, width: 2),
                  ),
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      // Each section takes at least half the viewport height,
                      // but grows dynamically if its content is taller.
                      final minSectionHeight = (constraints.maxHeight * 0.3);
                      return NotificationListener<ScrollNotification>(
                          onNotification: (ScrollNotification scrollDetails) {
                            if (scrollDetails.metrics.pixels >=
                                scrollDetails.metrics.maxScrollExtent - 100) {
                              _loadMoreVideos();
                            }
                            return false;
                          },
                          child:  SingleChildScrollView(
                            scrollDirection: Axis.vertical,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  ConstrainedBox(
                                      constraints: BoxConstraints(minHeight: minSectionHeight),
                                      child: SignalBuilder(
                                        builder: (BuildContext context) {
                                          final videos = more_videos.value;
                                          final hasVideos = _hasVideos.value;
                                          final isLoading = _isLoadingSignal.value;
                                          final isLoadingMore = _isLoadingMoreSignal.value;

                                          if (isLoading && !hasVideos) {
                                            return const Padding(
                                              padding: EdgeInsets.all(32.0),
                                              child: Center(
                                                child: CircularProgressIndicator(),
                                              ),
                                            );
                                          }

                                          if (!hasVideos) {
                                            return Padding(
                                              padding: const EdgeInsets.all(24.0),
                                              child: Column(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                children: [
                                                  Text(
                                                    'No videos available.',
                                                    textAlign: TextAlign.center,
                                                  ),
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
                                          return Column(
                                            crossAxisAlignment: CrossAxisAlignment.stretch,
                                            children: [
                                              ListView.builder(
                                                itemCount: videos.length,
                                                shrinkWrap: true,
                                                physics:
                                                const NeverScrollableScrollPhysics(),
                                                itemBuilder: (BuildContext context, int index) {
                                                  return _buildVideo(videos[index]);
                                                },
                                              ),
                                              if (isLoadingMore)
                                                const Padding(
                                                  padding: EdgeInsets.all(16.0),
                                                  child: Center(
                                                    child: CircularProgressIndicator(),
                                                  ),
                                                ),
                                            ],
                                          );
                                        }
                                        ,))
                                ]
                                ,
                              )
                          ),

                         //child: //Column(
                        //   crossAxisAlignment: CrossAxisAlignment.stretch,
                        //   children: [
                            // ConstrainedBox(
                            //   constraints: BoxConstraints(minHeight: minSectionHeight),
                            //   child: Padding(
                            //     padding: const EdgeInsets.all(0),
                            //     child: Column(
                            //       mainAxisAlignment: MainAxisAlignment.center,
                            //       children: const [
                            //         //YoutubePlayerWidget(videoId: 'MjeiIal1ZR0')
                            //         // Add any dynamic or variable-height widgets here
                            //       ],
                            //     ),
                            //   ),
                            // ),
                            // const Divider(color: Colors.blue, thickness: 2, height: 2),
                            // ConstrainedBox(
                            //   constraints: BoxConstraints(minHeight: minSectionHeight),
                            //   child: Padding(
                            //     padding: const EdgeInsets.all(0),
                            //     child: Column(
                            //       mainAxisAlignment: MainAxisAlignment.center,
                            //       children: const [
                            //         //YoutubePlayerWidget(videoId: 'mU4PQPGLifU')
                            //         // Add any dynamic or variable-height widgets here
                            //       ],
                            //     ),
                            //   ),
                            // ),
                            // const Divider(color: Colors.blue, thickness: 2, height: 2),
                            // ConstrainedBox(
                            //   constraints: BoxConstraints(minHeight: minSectionHeight),
                            //   child: Padding(
                            //     padding: const EdgeInsets.all(16.0),
                            //     child: Column(
                            //       mainAxisAlignment: MainAxisAlignment.center,
                            //       children: const [
                            //         Text('Multiview Row 3'),
                            //         // Add any dynamic or variable-height widgets here
                            //       ],
                            //     ),
                            //   ),
                            // ),

                          //],
                        //),
                      );
                    },
                  ),
                ),
              )
            ],
          ),
        )

    );
  }
}