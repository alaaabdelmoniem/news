
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebView extends StatefulWidget {
  const WebView({super.key, required this.url});
  final String url;
  

  @override
  State<WebView> createState() => _WebViewState();
}

class _WebViewState extends State<WebView> {
  late WebViewController controller;
  var loading = 0;

  @override
  void initState() {
    controller =
        WebViewController()
          ..setNavigationDelegate(
            NavigationDelegate(
              onPageStarted: (url) => loading = 0,
              onProgress: (progress) => loading = progress,
              onPageFinished: (url) => loading = 100,
            ),
          )
          ..loadRequest(Uri.parse(widget.url));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        WebViewWidget(controller: controller),
        loading < 100
            ? Center(child: CircularProgressIndicator(color: Colors.red, value: loading / 100))
            : Container(),
      ],
    );
  }
}