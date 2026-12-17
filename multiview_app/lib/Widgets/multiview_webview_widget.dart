import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:flutter/services.dart';

class MultiviewWebviewWidget extends StatefulWidget{
  const MultiviewWebviewWidget({super.key});

  @override
  State<MultiviewWebviewWidget> createState() => _MultiviewWebviewWidgetState();
}

class _MultiviewWebviewWidgetState extends State<MultiviewWebviewWidget> {
  late final WebViewController _controller; 

  @override
  void initState() {
    super.initState();

    _controller = WebViewController()..setJavaScriptMode(JavaScriptMode.unrestricted);
    _loadHtml();
  }

  Future<void> _loadHtml() async {
    String html = await rootBundle.loadString('assets/html/multiview.html',);
    await _controller.loadHtmlString(html, baseUrl: 'https://com.example.multiview_app/');
  }

  @override
  Widget build(BuildContext context) {
    return WebViewWidget(controller: _controller);
  }
}