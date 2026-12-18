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
    String cellManager = await rootBundle.loadString('assets/html/js/cell_manager.js');
    String youtubeManager = await rootBundle.loadString('assets/html/js/youtube_manager.js');
    String css = await rootBundle.loadString('assets/html/css/multiview.css');
    
    html = html.replaceAll('<!-- CELL_MANAGER_SCRIPT -->','<script>$cellManager</script>');
    html = html.replaceAll('<!---YOUTUBE_MANAGER_SCRIPT-->', '<script>$youtubeManager</script>');
    html = html.replaceAll('<!-- MULTIVIEW_CSS -->','<style>$css</style>');
    await _controller.loadHtmlString(html, baseUrl: 'https://com.example.multiview_app/');
  }

  @override
  Widget build(BuildContext context) {
    return WebViewWidget(controller: _controller);
  }
}