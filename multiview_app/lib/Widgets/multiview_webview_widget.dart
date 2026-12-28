import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:flutter/services.dart';

class MultiviewWebviewWidget extends StatefulWidget{
  const MultiviewWebviewWidget({super.key, required this.onReady});

  final void Function(
    Future<void> Function(),
    Future<void> Function(String),
  ) onReady;

  @override
  State<MultiviewWebviewWidget> createState() => _MultiviewWebviewWidgetState();
}

class _MultiviewWebviewWidgetState extends State<MultiviewWebviewWidget> {
  late final WebViewController _controller; 

  @override
  void initState() {
    super.initState();

    _controller = WebViewController()..setJavaScriptMode(JavaScriptMode.unrestricted);
    _loadHtml().then((_) {
      if(mounted) {
        widget.onReady(addCell, addVideoToNextEmptyCell);
      }
    });
  }

  Future<void> _loadHtml() async {
    String html = await rootBundle.loadString('assets/html/multiview.html',);
    String cellManager = await rootBundle.loadString('assets/html/js/cell_manager.js');
    String youtubeManager = await rootBundle.loadString('assets/html/js/youtube_manager.js');
    String css = await rootBundle.loadString('assets/html/css/multiview.css');
    String addVideoDialog = await rootBundle.loadString('assets/html/addvideo_dialog.html');
    String addVideoDialogCss = await rootBundle.loadString('assets/html/css/add-video-dialog.css');
    
    html = html.replaceAll('<!-- CELL_MANAGER_SCRIPT -->','<script>$cellManager</script>');
    html = html.replaceAll('<!---YOUTUBE_MANAGER_SCRIPT-->', '<script>$youtubeManager</script>');
    html = html.replaceAll('<!-- MULTIVIEW_CSS -->','<style>$css</style><style>$addVideoDialogCss</style>');
    html = html.replaceAll('<!-- ADD_VIDEO_DIALOG -->', addVideoDialog);

    await _controller.loadHtmlString(html, baseUrl: 'https://com.example.multiview_app/');
  }

  Future<void> addCell() async {
    await _controller.runJavaScript('cellManager.addCell();');
  }

  Future<void> addVideoToNextEmptyCell(String videoId) async {
    await _controller.runJavaScript('cellManager.addVideoToNextEmptyCell(${jsonEncode(videoId)});');
  }

  @override
  Widget build(BuildContext context) {
    return WebViewWidget(controller: _controller);
  }
}