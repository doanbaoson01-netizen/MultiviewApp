import 'package:multiview_app/Receiver%20models/stream_data.dart';
import 'package:multiview_app/Widgets/multiview_webview_widget.dart';
import 'package:multiview_app/Widgets/stream_grid_item_widget.dart';
import 'package:multiview_app/channel_handler.dart';
import 'package:material_ui/material_ui.dart';
import 'package:multiview_app/Widgets/login_widget.dart';
import 'package:multiview_app/Widgets/profile-page_widget.dart';
import 'package:multiview_app/Database%20models/user.dart';


class MyHomePage extends StatefulWidget {
  final bool isLoggedIn;
  final Function(User) onLoginSuccess;
  final VoidCallback onLogout;
  final User? currentUser;
  const MyHomePage({super.key, required this.title, required this.onAddCellReady, 
    required this.isLoggedIn, required this.onLoginSuccess, required this.onLogout, required this.currentUser});

  final String title;
  final void Function(
    Future<void> Function(),
    Future<void> Function(String, int),
  ) onAddCellReady;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  void initState() {
    super.initState();
    fetchStreams();
  }
  Future<void> Function(String, int)? onAddVideoToNextEmptyCell;
  Set<String> occupiedVideoIds = {};

  List<StreamData> streams = [];

  // Future<void> fetchChannelsWithStream() async {
  //   channels = await ChannelHandler().getUpcomingStreams(); 
  //   setState(() {
  //     channels = channels.where((channel) => channel.upcomingStream?.isNotEmpty ?? false).toList();
  //   });
  // } 

  Future<void> fetchStreams() async {
    final fetchedStreams = await ChannelHandler().getUpcomingStreams();
    final now = DateTime.now();
    final visibleStreams = fetchedStreams.where((stream) {
      if(stream.status == 'live') {
        return true;
      }

      if(stream.status == 'upcoming') {
        final scheduledTime = stream.startScheduled;

        if(scheduledTime == null) return false;

        final remaining = scheduledTime.difference(now);
        return !remaining.isNegative && remaining <= const Duration(hours: 2);
      }

      return false;
    }).toList();

    visibleStreams.sort((a, b) {
      if(a.status != b.status) {
        return a.status == 'live' ? -1 : 1;
      } else {
        if(a.status == 'live' && a.startActual != null && b.startActual != null) {
          return a.startActual!.compareTo(b.startActual!);
        }
        else if(a.status == 'upcoming') {
          return a.startScheduled!.compareTo(b.startScheduled!);
        }
        else {
          return 0;
        }
      }
    });

    if(!mounted) return;

    setState(() {
      streams = visibleStreams;
    });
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
            children: [ Container(height: 60,
                                  decoration:  BoxDecoration(border: Border.all(color: Colors.black, width: 2)),
                child: Row(mainAxisAlignment: MainAxisAlignment.center,children: [
                  IconButton(onPressed: () 
                  { 
                    if(widget.isLoggedIn && widget.currentUser != null) {
                      Navigator.push(context, MaterialPageRoute(builder: (profileContext) => ProfilePage(currentUser: widget.currentUser! , onLogout: () {
                        widget.onLogout();
                        Navigator.of(profileContext).pop();
                      }),),);
                    } else {
                    Navigator.push(context,
                      MaterialPageRoute(builder: ((context) => LoginPage(onAddCellReady: widget.onAddCellReady, onLoginSuccess: widget.onLoginSuccess,))));}},
                      icon: CircleAvatar(child: Icon(Icons.person),)),
                  Expanded(
                    // child: CircleAvatar(),
                    child: GridView.builder(
                      itemCount: streams.length, 
                      scrollDirection: Axis.horizontal,
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 1,
                      crossAxisSpacing: 8,
                      mainAxisSpacing: 8,
                      childAspectRatio: 1 ),
                      itemBuilder: (context, index) {
                        // return null;
                        final stream = streams[index];
                        return StreamGridItemWidget(
                          stream: stream,
                          isOccupied: occupiedVideoIds.contains(stream.videoId),
                          onTap: (videoId, channelId) {
                            onAddVideoToNextEmptyCell?.call(videoId, channelId);
                          }
                        );
                      }
                    )
                  )
                ])),
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black, width: 2),
                  ),
                    child: MultiviewWebviewWidget(onReady:(addCell, addVideo) {
                      widget.onAddCellReady(addCell, addVideo);
                      onAddVideoToNextEmptyCell = addVideo;
                    },
                    onOccupiedVideosChanged: (videoIds) {
                      setState(() {
                        occupiedVideoIds = videoIds.toSet();
                      });
                    },), 
                ),
              )
            ],
          ),
        )

    );
  }
}