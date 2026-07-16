import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class SlideInfo {
  final String title;
  final String section;
  final Widget builder;

  SlideInfo({
    required this.title,
    required this.section,
    required this.builder,
  });
}

class PresentationHarness extends StatefulWidget {
  final List<SlideInfo> slides;

  const PresentationHarness({
    super.key,
    required this.slides,
  });

  @override
  State<PresentationHarness> createState() => _PresentationHarnessState();
}

class _PresentationHarnessState extends State<PresentationHarness> {
  late PageController _pageController;
  int _currentIndex = 0;
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _currentIndex);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentIndex < widget.slides.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  void _previousPage() {
    if (_currentIndex > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  void _jumpToPage(int index) {
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 1000),
      curve: Curves.easeInOutCubic,
    );
    Navigator.of(context).pop(); // Close drawer if open
  }

  bool _isTextBoxFocused() {
    final focusNode = FocusManager.instance.primaryFocus;
    if (focusNode == null || focusNode.context == null) return false;
    bool isEditable = false;
    focusNode.context!.visitAncestorElements((element) {
      if (element.widget is EditableText) {
        isEditable = true;
        return false;
      }
      return true;
    });
    return isEditable || focusNode.context!.widget is EditableText;
  }

  void _handleKeyEvent(KeyEvent event) {
    if (_isTextBoxFocused()) return;
    if (event is KeyDownEvent) {
      if (event.logicalKey == LogicalKeyboardKey.arrowRight ||
          event.logicalKey == LogicalKeyboardKey.space) {
        _nextPage();
      } else if (event.logicalKey == LogicalKeyboardKey.arrowLeft ||
          event.logicalKey == LogicalKeyboardKey.backspace) {
        _previousPage();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: AppTheme.isDarkMode,
      builder: (context, isDark, _) {
        final currentSlide = widget.slides[_currentIndex];

        // Group slides by section for drawer
        final Map<String, List<MapEntry<int, SlideInfo>>> sections = {};
        for (int i = 0; i < widget.slides.length; i++) {
          final s = widget.slides[i];
          sections.putIfAbsent(s.section, () => []).add(MapEntry(i, s));
        }

        return Theme(
          data: AppTheme.themeData,
          child: KeyboardListener(
            focusNode: _focusNode,
            onKeyEvent: _handleKeyEvent,
            child: Scaffold(
              backgroundColor: AppTheme.bgColor,
              appBar: AppBar(
                backgroundColor: AppTheme.bgColorSecondary,
                elevation: 0,
                iconTheme: IconThemeData(color: AppTheme.neonCyan),
                leading: Builder(
                  builder: (context) => IconButton(
                    icon: Icon(Icons.menu, color: AppTheme.neonCyan),
                    onPressed: () => Scaffold.of(context).openDrawer(),
                    tooltip: "Show Slide Index",
                  ),
                ),
                title: Row(
                  children: [
                    Text(
                      "ROBOTECH FLUTTER ACADEMY",
                      style: GoogleFonts.outfit(
                        fontWeight: FontWeight.w800,
                        fontSize: 16,
                        color: AppTheme.textPrimary,
                        letterSpacing: 1.0,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      width: 4,
                      height: 16,
                      color: AppTheme.neonCyan,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      currentSlide.section,
                      style: GoogleFonts.outfit(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: AppTheme.neonCyan,
                      ),
                    ),
                  ],
                ),
                actions: [
                  IconButton(
                    icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode, color: AppTheme.neonCyan),
                    onPressed: () {
                      AppTheme.isDarkMode.value = !isDark;
                    },
                    tooltip: isDark ? "Switch to Light Mode" : "Switch to Dark Mode",
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Center(
                      child: Text(
                        "${_currentIndex + 1} / ${widget.slides.length}",
                        style: GoogleFonts.outfit(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              drawer: Drawer(
                backgroundColor: AppTheme.bgColorSecondary,
                child: Column(
                  children: [
                    DrawerHeader(
                      decoration: BoxDecoration(
                        color: AppTheme.bgColor,
                        border: Border(
                          bottom: BorderSide(color: AppTheme.neonPurple, width: 2),
                        ),
                      ),
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "ROBOTECH",
                              style: GoogleFonts.outfit(
                                fontSize: 28,
                                fontWeight: FontWeight.w900,
                                color: AppTheme.neonCyan,
                                letterSpacing: 2,
                              ),
                            ),
                            Text(
                              "Session 1: Flutter & Dart",
                              style: GoogleFonts.outfit(
                                fontSize: 12,
                                color: AppTheme.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: ListView(
                        padding: EdgeInsets.zero,
                        children: sections.entries.map((entry) {
                          return ExpansionTile(
                            initiallyExpanded: true,
                            iconColor: AppTheme.neonCyan,
                            collapsedIconColor: AppTheme.textSecondary,
                            title: Text(
                              entry.key,
                              style: GoogleFonts.outfit(
                                fontWeight: FontWeight.bold,
                                color: AppTheme.textPrimary,
                              ),
                            ),
                            children: entry.value.map((slideEntry) {
                              final idx = slideEntry.key;
                              final slide = slideEntry.value;
                              final isCurrent = idx == _currentIndex;
                              return ListTile(
                                dense: true,
                                selected: isCurrent,
                                selectedColor: AppTheme.neonCyan,
                                leading: Text(
                                  "${idx + 1}",
                                  style: GoogleFonts.outfit(
                                    fontWeight: isCurrent ? FontWeight.bold : FontWeight.normal,
                                    color: isCurrent ? AppTheme.neonCyan : AppTheme.textSecondary,
                                  ),
                                ),
                                title: Text(
                                  slide.title,
                                  style: GoogleFonts.outfit(
                                    fontWeight: isCurrent ? FontWeight.w600 : FontWeight.normal,
                                    color: isCurrent ? AppTheme.neonCyan : AppTheme.textPrimary,
                                  ),
                                ),
                                onTap: () => _jumpToPage(idx),
                              );
                            }).toList(),
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ),
              ),
              body: Column(
                children: [
                  // Progress Bar
                  Container(
                    height: 4,
                    width: double.infinity,
                    color: AppTheme.bgColor,
                    child: Row(
                      children: [
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          width: MediaQuery.of(context).size.width *
                              ((_currentIndex + 1) / widget.slides.length),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [AppTheme.neonCyan, AppTheme.neonPurple],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  // Slide Content
                  Expanded(
                    child: PageView.builder(
                      controller: _pageController,
                      physics: const NeverScrollableScrollPhysics(), // Managed via keyboard/buttons
                      itemCount: widget.slides.length,
                      onPageChanged: (index) {
                        setState(() {
                          _currentIndex = index;
                        });
                      },
                      itemBuilder: (context, index) {
                        return KeyedSubtree(
                          key: ValueKey('${isDark}_$index'),
                          child: widget.slides[index].builder,
                        );
                      },
                    ),
                  ),
                  
                  // Bottom Control Bar
                  Container(
                    height: 64,
                    color: AppTheme.bgColorSecondary,
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Previous Button
                        OutlinedButton.icon(
                          onPressed: _currentIndex > 0 ? _previousPage : null,
                          icon: Icon(Icons.arrow_back),
                          label: Text(
                            "Back",
                            style: GoogleFonts.outfit(fontWeight: FontWeight.w600),
                          ),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppTheme.neonCyan,
                            side: BorderSide(
                              color: _currentIndex > 0
                                  ? AppTheme.neonCyan.withValues(alpha: 0.5)
                                  : Colors.transparent,
                            ),
                            disabledForegroundColor: Colors.grey.withValues(alpha: 0.3),
                          ),
                        ),
                        
                        // Helper navigation tip
                        Text(
                          "Tip: Use Left/Right Arrow keys to navigate",
                          style: GoogleFonts.outfit(
                            fontSize: 12,
                            color: AppTheme.textSecondary.withValues(alpha: 0.5),
                          ),
                        ),
                        
                        // Next Button
                        ElevatedButton.icon(
                          onPressed: _currentIndex < widget.slides.length - 1 ? _nextPage : null,
                          label: Text(
                            _currentIndex < widget.slides.length - 1 ? "Next" : "Finish",
                            style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
                          ),
                          icon: Icon(Icons.arrow_forward),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppTheme.neonCyan,
                            foregroundColor: isDark ? AppTheme.darkBg : Colors.white,
                            disabledBackgroundColor: Colors.grey.withValues(alpha: 0.1),
                            disabledForegroundColor: Colors.grey.withValues(alpha: 0.3),
                            elevation: 4,
                            shadowColor: AppTheme.neonCyan.withValues(alpha: 0.4),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
