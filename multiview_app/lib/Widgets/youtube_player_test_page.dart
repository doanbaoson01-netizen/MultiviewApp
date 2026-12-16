import 'package:multiview_app/Widgets/youtube_iframe_widget.dart';
import 'package:material_ui/material_ui.dart';
import 'package:multiview_app/Widgets/youtube_player_widget.dart';

class YoutubePlayerTestPage extends StatelessWidget {
  const YoutubePlayerTestPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: const [
          Padding(
            padding: EdgeInsets.all(8),
            child: Text(
              'Player 1',
              style: TextStyle(fontSize: 18),
            ),
          ),

          YoutubePlayerWidget(
            videoId: 'MjeiIal1ZR0',
          ),

          Divider(thickness: 2),

          Padding(
            padding: EdgeInsets.all(8),
            child: Text(
              'Player 2',
              style: TextStyle(fontSize: 18),
            ),
          ),

          YoutubeIframeWidget(videoId: 'mU4PQPGLifU'),
        ],
      ),
    );
  }
}
