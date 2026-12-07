import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

import 'app_config.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.black,
      systemNavigationBarColor: Colors.black,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );
  runApp(const FutbolLibreAgendaApp());
}

class FutbolLibreAgendaApp extends StatelessWidget {
  const FutbolLibreAgendaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fútbol Libre Agenda',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.black,
        useMaterial3: true,
      ),
      home: const AgendaBrowserScreen(),
    );
  }
}

class AgendaBrowserScreen extends StatefulWidget {
  const AgendaBrowserScreen({super.key});

  @override
  State<AgendaBrowserScreen> createState() => _AgendaBrowserScreenState();
}

class _AgendaBrowserScreenState extends State<AgendaBrowserScreen> {
  InAppWebViewController? _webViewController;
  int _progress = 0;
  bool _isLoading = true;
  bool _hasLoadError = false;

  Future<void> _reload() async {
    final controller = _webViewController;
    if (controller == null) return;
    setState(() {
      _isLoading = true;
      _hasLoadError = false;
      _progress = 0;
    });
    await controller.reload();
  }

  Future<void> _handleBack() async {
    final controller = _webViewController;
    if (controller != null && await controller.canGoBack()) {
      await controller.goBack();
      return;
    }
    await SystemNavigator.pop();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope<Object?>(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (!didPop) await _handleBack();
      },
      child: Scaffold(
        body: SafeArea(
          child: Stack(
            children: <Widget>[
              InAppWebView(
                initialUrlRequest: URLRequest(url: WebUri(agendaPageUrl)),
                initialSettings: InAppWebViewSettings(
                  javaScriptEnabled: true,
                  domStorageEnabled: true,
                  databaseEnabled: true,
                  javaScriptCanOpenWindowsAutomatically: true,
                  supportMultipleWindows: false,
                  mediaPlaybackRequiresUserGesture: false,
                  allowsInlineMediaPlayback: true,
                  thirdPartyCookiesEnabled: true,
                  useHybridComposition: true,
                  supportZoom: true,
                ),
                onWebViewCreated: (controller) {
                  _webViewController = controller;
                },
                onLoadStart: (controller, url) {
                  if (!mounted) return;
                  setState(() {
                    _isLoading = true;
                    _hasLoadError = false;
                    _progress = 0;
                  });
                },
                onProgressChanged: (controller, progress) {
                  if (mounted) setState(() => _progress = progress);
                },
                onLoadStop: (controller, url) {
                  if (!mounted) return;
                  setState(() {
                    _isLoading = false;
                    _progress = 100;
                    _hasLoadError = false;
                  });
                },
                onReceivedError: (controller, request, error) {
                  if (request.isForMainFrame == false || !mounted) return;
                  setState(() {
                    _isLoading = false;
                    _hasLoadError = true;
                  });
                },
              ),
              if (_isLoading)
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: LinearProgressIndicator(
                    minHeight: 2,
                    value: _progress > 0 ? _progress / 100 : null,
                    backgroundColor: Colors.transparent,
                  ),
                ),
              if (_hasLoadError)
                Positioned.fill(
                  child: ColoredBox(
                    color: Colors.black,
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.all(28),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            const Icon(
                              Icons.wifi_off_rounded,
                              size: 48,
                              color: Colors.white70,
                            ),
                            const SizedBox(height: 14),
                            const Text(
                              'No se pudo cargar la página. Comprueba tu conexión a Internet.',
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 18),
                            FilledButton.icon(
                              onPressed: _reload,
                              icon: const Icon(Icons.refresh),
                              label: const Text('Volver a cargar'),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
