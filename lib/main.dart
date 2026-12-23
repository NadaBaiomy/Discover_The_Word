import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:webview_flutter/webview_flutter.dart';

void main() => runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: Game()));

class Game extends StatefulWidget {
  const Game({super.key});
  @override
  State<Game> createState() => _GameState();
}

class _GameState extends State<Game> {
  late final WebViewController web = WebViewController()
    ..setJavaScriptMode(JavaScriptMode.unrestricted)
    ..setOnJavaScriptConfirmDialog((request) => ask(request.message))
    ..loadFlutterAsset('assets/index.html');

  Future<bool> ask(String text) async =>
      await showDialog<bool>(
        context: context,
        builder: (c) => AlertDialog(
          content: Text(text, textDirection: TextDirection.rtl),
          actions: [
            TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('لا')),
            TextButton(onPressed: () => Navigator.pop(c, true), child: const Text('أيوه')),
          ],
        ),
      ) ??
      false;

  @override
  Widget build(BuildContext context) => PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, result) async {
          if (!didPop && await ask('تخرجي من اللعبة؟')) SystemNavigator.pop();
        },
        child: Scaffold(
          backgroundColor: const Color(0xFF3B2A78),
          body: SafeArea(child: WebViewWidget(controller: web)),
        ),
      );
}
