import 'package:flutter/material.dart';
import 'package:webviewdemo/home.dart';

void main() {
  runApp(const WebViewDemo());
}

class WebViewDemo extends StatefulWidget {
  const WebViewDemo({super.key});

  @override
  State<WebViewDemo> createState() => _WebViewDemoState();
}

class _WebViewDemoState extends State<WebViewDemo> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WebView Demo Flutter',
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}
