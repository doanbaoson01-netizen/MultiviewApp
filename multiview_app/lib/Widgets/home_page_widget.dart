import 'package:multiview_app/Receiver%20models/video_data.dart';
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
  Widget _buildVideo(Video video) {
    return GestureDetector(
      // onTap: () => Navigator.push(
      //   context,
      //   MaterialPageRoute(
      //     builder: (_) => VideoScreen(id: video.id),
      //   ),
      // ),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 4.0),
        padding: const EdgeInsets.all(8.0),
        height: 104.0,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8.0),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              offset: Offset(0, 1),
              blurRadius: 4.0,
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            ClipRRect(
              borderRadius: BorderRadius.circular(6.0),
              child: Image(
                width: 128.0,
                height: double.infinity,
                fit: BoxFit.cover,
                image: NetworkImage(video.thumbnailUrl),
              ),
            ),
            const SizedBox(width: 10.0),
            Expanded(
              child: Text(
                video.title,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 15.0,
                  height: 1.25,
                ),
              ),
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
                              child: ConstrainedBox(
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
                                            //return _buildVideo(videos[index]);
                                            return ConstrainedBox(
                                              constraints: BoxConstraints(minHeight: minSectionHeight),
                                                child: Padding(
                                                  padding: const EdgeInsets.all(0),
                                                  child: Column(
                                                    mainAxisAlignment: MainAxisAlignment.center,
                                                    children: [
                                                      _buildVideo(videos[index])
                                                    ],
                                                  )
                                                )
                                            );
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
                                  ,),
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