import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:webview_flutter/webview_flutter.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late WebViewController controller;

  @override
  void initState() {
    super.initState();
    controller = WebViewController();

    if (!kIsWeb) {
      controller.setJavaScriptMode(JavaScriptMode.unrestricted);
      controller.setBackgroundColor(Colors.black);
    }
    loadLocalHTML();
  }

  Future<void> loadLocalHTML() async {
    if (kIsWeb) {
      final webUrl = Uri.base.resolve('assets/assets/scene.html');
      print("Loading Web URL: $webUrl");
      controller.loadRequest(webUrl);
    } else {
      String htmlString = await rootBundle.loadString('assets/scene.html');
      controller.loadHtmlString(htmlString, baseUrl: "https://flutter.dev");
    }
  }

  void sendColorToJS(String hex) {
    controller.runJavaScript("window.changeColor('$hex');");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          WebViewWidget(controller: controller),
          Positioned(
            bottom: 50,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {
                    sendColorToJS('#ff0000');
                  },
                  child: Text('Red'),
                ),
                ElevatedButton(
                  onPressed: () {
                    sendColorToJS('#0000ff');
                  },
                  child: Text('Blue'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
