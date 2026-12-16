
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

  late final WebViewController _controller1;
  late final WebViewController _controller2;

  @override
  void initState() {
    super.initState();

    // First independent WebView
    _controller1 = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageFinished: (url) {
            debugPrint('Player 1 loaded: $url');
          },
          onWebResourceError: (error) {
            debugPrint('Player 1 error: ${error.description}');
          },
        ),
      )
      ..loadRequest(
  Uri.parse(
    'https://www.youtube.com/embed/M7lc1UVf-VE?autoplay=0&playsinline=1&controls=1',
  ),
  headers: {
    'Referer': 'https://com.example.multiview_app/',
  },
);

    // Second independent WebView
    _controller2 = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageFinished: (url) {
            debugPrint('Player 2 loaded: $url');
          },
          onWebResourceError: (error) {
            debugPrint('Player 2 error: ${error.description}');
          },
        ),
      )
      ..loadRequest(
  Uri.parse(
    'https://www.youtube.com/embed/aqz-KE-bpKQ?autoplay=0&playsinline=1&controls=1',
  ),
  headers: {
    'Referer': 'https://com.example.multiview_app/',
  },
);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Two WebView Test'),
      ),

      body: Column(
        children: [

          // First video
          Expanded(
            child: Column(
              children: [
                const Padding(
                  padding: EdgeInsets.all(8),
                  child: Text(
                    'Player 1',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                Expanded(
                  child: WebViewWidget(
                    controller: _controller1,
                  ),
                ),
              ],
            ),
          ),

          const Divider(
            thickness: 3,
            color: Colors.black,
          ),

          // Second video
          Expanded(
            child: Column(
              children: [
                const Padding(
                  padding: EdgeInsets.all(8),
                  child: Text(
                    'Player 2',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                Expanded(
                  child: WebViewWidget(
                    controller: _controller2,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
