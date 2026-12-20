
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebViewMultiviewTestPage extends StatefulWidget {
  const WebViewMultiviewTestPage({super.key});

  @override
  State<WebViewMultiviewTestPage> createState() =>
      _WebViewMultiviewTestPageState();
}

class _WebViewMultiviewTestPageState
    extends State<WebViewMultiviewTestPage> {
  late final WebViewController _controller;

  String _status = 'Loading YouTube players...';

  // IMPORTANT:
  // Replace this with the applicationId from
  // android/app/build.gradle.kts
  static const String appId = 'com.example.multiview_app';

  @override
  void initState() {
    super.initState();
    _setupWebView();
  }

  Future<void> _setupWebView() async {
    _controller = WebViewController();

    await _controller.setJavaScriptMode(
      JavaScriptMode.unrestricted,
    );

    await _controller.setBackgroundColor(
      const Color(0xFF181818),
    );

    await _controller.setNavigationDelegate(
      NavigationDelegate(
        onPageStarted: (url) {
          debugPrint('Page started: $url');
        },
        onPageFinished: (url) {
          debugPrint('Page finished: $url');

          if (mounted) {
            setState(() {
              _status = 'Players loaded. Press Play on each video.';
            });
          }
        },
        onWebResourceError: (error) {
          debugPrint(
            'WebView error: ${error.description}',
          );

          if (mounted) {
            setState(() {
              _status = 'WebView error: ${error.description}';
            });
          }
        },
      ),
    );

    await _controller.loadHtmlString(
      _buildHtml(),
      baseUrl: 'https://$appId/',
    );
  }

  String _buildHtml() {
    return '''
<!DOCTYPE html>
<html>
<head>
  <meta name="viewport"
        content="width=device-width, initial-scale=1.0">

  <meta name="referrer"
        content="strict-origin-when-cross-origin">

  <style>
    body {
      margin: 0;
      padding: 12px;
      background-color: #181818;
      color: white;
      font-family: Arial, sans-serif;
    }

    h3 {
      margin: 8px 0;
      font-size: 16px;
    }

    .player-container {
      width: 100%;
      margin-bottom: 24px;
    }

    .player {
      width: 100%;
      min-height: 200px;
      aspect-ratio: 16 / 9;
      background-color: black;
    }

    #status {
      margin-top: 12px;
      color: #cccccc;
      font-size: 13px;
    }
  </style>
</head>

<body>

  <h3>Video 1</h3>
  <div class="player-container">
    <div id="player1" class="player"></div>
  </div>

  <h3>Video 2</h3>
  <div class="player-container">
    <div id="player2" class="player"></div>
  </div>

  <div id="status">
    Initializing YouTube players...
  </div>

  <script>
    var player1;
    var player2;

    function updateStatus(message) {
      document.getElementById('status').innerText = message;
    }

    // Load the official YouTube IFrame Player API.
    var tag = document.createElement('script');
    tag.src = 'https://www.youtube.com/iframe_api';

    var firstScript = document.getElementsByTagName('script')[0];
    firstScript.parentNode.insertBefore(tag, firstScript);

    // YouTube calls this function when its API is ready.
    function onYouTubeIframeAPIReady() {

      var playerWidth = window.innerWidth - 24;
      var playerHeight = Math.max(
        200,
        Math.round(playerWidth * 9 / 16)
      );

      player1 = new YT.Player('player1', {
        width: playerWidth,
        height: playerHeight,
        videoId: 'M7lc1UVf-VE',

        playerVars: {
          autoplay: 0,
          controls: 1,
          playsinline: 1,
          rel: 0,
          origin: window.location.origin
        },

        events: {
          onReady: function(event) {
            updateStatus('Video 1 is ready.');
          },

          onStateChange: function(event) {
            console.log('Video 1 state:', event.data);
          },

          onError: function(event) {
            updateStatus('Video 1 error: ' + event.data);
          }
        }
      });

      player2 = new YT.Player('player2', {
        width: playerWidth,
        height: playerHeight,
        videoId: 'aqz-KE-bpKQ',

        playerVars: {
          autoplay: 0,
          controls: 1,
          playsinline: 1,
          rel: 0,
          origin: window.location.origin
        },

        events: {
          onReady: function(event) {
            updateStatus('Both players are ready. Press Play on each.');
          },

          onStateChange: function(event) {
            console.log('Video 2 state:', event.data);
          },

          onError: function(event) {
            updateStatus('Video 2 error: ' + event.data);
          }
        }
      });
    }

    // Resize both players if the WebView dimensions change.
    window.addEventListener('resize', function() {
      if (player1 && player2) {
        var width = window.innerWidth - 24;
        var height = Math.max(200, Math.round(width * 9 / 16));

        player1.setSize(width, height);
        player2.setSize(width, height);
      }
    });
  </script>

</body>
</html>
''';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Single WebView Test'),
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            color: Colors.blueGrey,
            child: Text(
              _status,
              style: const TextStyle(color: Colors.white),
            ),
          ),

          Expanded(
            child: WebViewWidget(
              controller: _controller,
            ),
          ),
        ],
      ),
    );
  }
}
