
import 'package:flutter/material.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart'
    as yt_iframe;

class YoutubeIframeWidget extends StatefulWidget {
  final String videoId;

  const YoutubeIframeWidget({
    super.key,
    required this.videoId,
  });

  @override
  State<YoutubeIframeWidget> createState() =>
      _YoutubeIframeWidgetState();
}

class _YoutubeIframeWidgetState
    extends State<YoutubeIframeWidget> {
  late yt_iframe.YoutubePlayerController _controller;

  @override
  void initState() {
    super.initState();

    _controller = yt_iframe.YoutubePlayerController.fromVideoId(
      videoId: widget.videoId,
      autoPlay: false,
      params: const yt_iframe.YoutubePlayerParams(
        showControls: true,
        showFullscreenButton: true,
      ),
    );
  }

  @override
  void dispose() {
    _controller.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return yt_iframe.YoutubePlayer(
      controller: _controller,
      aspectRatio: 16 / 9,
    );
  }
}
