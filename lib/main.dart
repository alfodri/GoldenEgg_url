import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

void main() {
  runApp(const GoldenEggApp());
}

class GoldenEggApp extends StatelessWidget {
  const GoldenEggApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GoldenEgg',
      theme: ThemeData(
        primarySwatch: Colors.amber,
        useMaterial3: true,
      ),
      home: const WebViewScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class WebViewScreen extends StatefulWidget {
  const WebViewScreen({super.key});

  @override
  State<WebViewScreen> createState() => _WebViewScreenState();
}

class _WebViewScreenState extends State<WebViewScreen> {
  late final WebViewController _controller;
  bool _isLoading = true;
  bool _showCustomSplash = true;
  bool _canGoBack = false;
  bool _canGoForward = false;
  final String _homeUrl = 'https://goldenegg.company.site/';

  @override
  void initState() {
    super.initState();

    // Hide splash screen after 5 seconds as fallback
    Future.delayed(const Duration(seconds: 5), () {
      if (mounted) {
        setState(() {
          _showCustomSplash = false;
        });
      }
    });

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            if (progress == 100) {
              setState(() {
                _isLoading = false;
              });
              _updateNavigationState();
            }
          },
          onPageStarted: (String url) {
            setState(() {
              _isLoading = true;
            });
          },
          onPageFinished: (String url) {
            setState(() {
              _isLoading = false;
              _showCustomSplash = false;
            });
            _updateNavigationState();
          },
          onWebResourceError: (WebResourceError error) {
            setState(() {
              _isLoading = false;
              _showCustomSplash = false;
            });
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Error loading page: ${error.description}'),
                backgroundColor: Colors.red,
              ),
            );
          },
        ),
      )
      ..loadRequest(Uri.parse(_homeUrl));
  }

  Future<void> _updateNavigationState() async {
    final canGoBack = await _controller.canGoBack();
    final canGoForward = await _controller.canGoForward();
    setState(() {
      _canGoBack = canGoBack;
      _canGoForward = canGoForward;
    });
  }

  void _goHome() {
    _controller.loadRequest(Uri.parse(_homeUrl));
  }

  void _goBack() {
    if (_canGoBack) {
      _controller.goBack();
    }
  }

  void _goForward() {
    if (_canGoForward) {
      _controller.goForward();
    }
  }

  void _refresh() {
    _controller.reload();
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final screenHeight = mediaQuery.size.height;
    final bottomSafeArea = mediaQuery.padding.bottom;

    // Calculate responsive navigation bar height (8-12% of screen height)
    double navBarHeight = (screenHeight * 0.10).clamp(60.0, 90.0);

    // Adjust for smaller screens
    if (screenHeight < 600) {
      navBarHeight = navBarHeight * 0.85;
    }

    return Scaffold(
      body: Stack(
        children: [
          // Full screen WebView
          WebViewWidget(controller: _controller),

          // Custom animated splash screen
          if (_showCustomSplash)
            Positioned.fill(
              child: Container(
                color: const Color(0xFF2D5016), // Dark green background like the gif
                child: const Center(
                  child: Image(
                    image: AssetImage('assets/images/splash_screen.gif'),
                    width: double.infinity,
                    height: double.infinity,
                    fit: BoxFit.cover, // Fill entire screen
                  ),
                ),
              ),
            ),

          // Loading overlay (shown after splash if still loading)
          if (_isLoading && !_showCustomSplash)
            Positioned.fill(
              child: Container(
                color: Colors.white,
                child: const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.amber),
                      ),
                      SizedBox(height: 16),
                      Text(
                        'Loading GoldenEgg...',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

          // Navigation bar overlay at bottom
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              height: navBarHeight + bottomSafeArea,
              decoration: BoxDecoration(
                color: Colors.amber[50],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    height: navBarHeight,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildNavButton(
                          context: context,
                          icon: Icons.home,
                          label: 'Home',
                          onPressed: _goHome,
                          enabled: !_isLoading,
                          navBarHeight: navBarHeight,
                        ),
                        _buildNavButton(
                          context: context,
                          icon: Icons.arrow_back,
                          label: 'Back',
                          onPressed: _goBack,
                          enabled: _canGoBack && !_isLoading,
                          navBarHeight: navBarHeight,
                        ),
                        _buildNavButton(
                          context: context,
                          icon: Icons.arrow_forward,
                          label: 'Forward',
                          onPressed: _goForward,
                          enabled: _canGoForward && !_isLoading,
                          navBarHeight: navBarHeight,
                        ),
                        _buildNavButton(
                          context: context,
                          icon: Icons.refresh,
                          label: 'Refresh',
                          onPressed: _refresh,
                          enabled: !_isLoading,
                          navBarHeight: navBarHeight,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: bottomSafeArea),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavButton({
    required BuildContext context,
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
    required bool enabled,
    required double navBarHeight,
  }) {
    final mediaQuery = MediaQuery.of(context);
    final screenWidth = mediaQuery.size.width;

    // Calculate responsive sizes
    double iconSize = (navBarHeight * 0.35).clamp(20.0, 28.0);
    double fontSize = (navBarHeight * 0.16).clamp(10.0, 14.0);
    double horizontalPadding = (screenWidth * 0.02).clamp(8.0, 16.0);
    double verticalPadding = (navBarHeight * 0.1).clamp(4.0, 12.0);
    double spacing = (navBarHeight * 0.05).clamp(2.0, 6.0);

    return Expanded(
      child: InkWell(
        onTap: enabled ? onPressed : null,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          height: navBarHeight * 0.8,
          padding: EdgeInsets.symmetric(
            horizontal: horizontalPadding,
            vertical: verticalPadding,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                color: enabled ? Colors.amber[800] : Colors.grey,
                size: iconSize,
              ),
              SizedBox(height: spacing),
              Flexible(
                child: Text(
                  label,
                  style: TextStyle(
                    color: enabled ? Colors.amber[800] : Colors.grey,
                    fontSize: fontSize,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
