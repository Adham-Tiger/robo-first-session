import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class Slide8WidgetTree extends StatefulWidget {
  const Slide8WidgetTree({super.key});

  @override
  State<Slide8WidgetTree> createState() => _Slide8WidgetTreeState();
}

class _Slide8WidgetTreeState extends State<Slide8WidgetTree> {
  String _activeHover = '';
  int _counter = 0;

  @override
  Widget build(BuildContext context) {
    return SlideBase(
      title: "How Flutter Works",
      subtitle: "The Widget Tree & Inspector",
      child: Row(
        children: [
          // Left: Interactive Phone Mockup Simulator
          Expanded(
            flex: 4,
            child: Center(
              child: Container(
                width: 250,
                height: 480,
                decoration: BoxDecoration(
                  color: const Color(0xFF0F172A),
                  borderRadius: BorderRadius.circular(32),
                  border: Border.all(color: Colors.white24, width: 4),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.5),
                      blurRadius: 20,
                    )
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(28),
                  child: Scaffold(
                    backgroundColor: const Color(0xFF020617),
                    appBar: PreferredSize(
                      preferredSize: const Size.fromHeight(50),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 150),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1E293B),
                          border: Border.all(
                            color: (_activeHover == 'appbar' || _activeHover == 'appbar_text')
                                ? AppTheme.neonCyan
                                : Colors.transparent,
                            width: 2,
                          ),
                        ),
                        child: AppBar(
                          backgroundColor: Colors.transparent,
                          elevation: 0,
                          centerTitle: true,
                          title: Text(
                            "Flutter Demo Page",
                            style: GoogleFonts.outfit(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: (_activeHover == 'appbar_text') ? AppTheme.neonCyan : Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                    body: Stack(
                      children: [
                        // Column & Center indicators
                        Center(
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 150),
                            margin: const EdgeInsets.all(16),
                            padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: (_activeHover == 'center' || _activeHover == 'column')
                                    ? AppTheme.neonPurple
                                    : Colors.transparent,
                                width: 1.5,
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                AnimatedContainer(
                                  duration: const Duration(milliseconds: 150),
                                  padding: const EdgeInsets.all(4),
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: (_activeHover == 'text1') ? AppTheme.neonOrange : Colors.transparent,
                                      width: 1.5,
                                    ),
                                  ),
                                  child: Text(
                                    "You have pushed the button this many times:",
                                    textAlign: TextAlign.center,
                                    style: GoogleFonts.outfit(
                                      fontSize: 12,
                                      color: (_activeHover == 'text1') ? AppTheme.neonOrange : Colors.white70,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 16),
                                AnimatedContainer(
                                  duration: const Duration(milliseconds: 150),
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: (_activeHover == 'text2') ? AppTheme.neonOrange : Colors.transparent,
                                      width: 1.5,
                                    ),
                                  ),
                                  child: Text(
                                    "$_counter",
                                    style: GoogleFonts.firaCode(
                                      fontSize: 28,
                                      fontWeight: FontWeight.bold,
                                      color: (_activeHover == 'text2') ? AppTheme.neonOrange : Colors.white,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        
                        // FloatingActionButton
                        Positioned(
                          bottom: 20,
                          right: 20,
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 150),
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppTheme.neonCyan,
                              border: Border.all(
                                color: (_activeHover == 'fab' || _activeHover == 'icon')
                                    ? Colors.white
                                    : Colors.transparent,
                                width: 2.5,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: AppTheme.neonCyan.withValues(alpha: 0.4),
                                  blurRadius: 8,
                                )
                              ],
                            ),
                            child: InkWell(
                              onTap: () {
                                setState(() {
                                  _counter++;
                                });
                              },
                              child: Center(
                                child: Icon(
                                  Icons.add,
                                  color: (_activeHover == 'icon') ? Colors.yellowAccent : Colors.black,
                                  size: 24,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          
          const SizedBox(width: 32),
          
          // Right: Visual Interactive Tree
          Expanded(
            flex: 6,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Flutter Widget Inspector Tree",
                  style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.neonCyan),
                ),
                const SizedBox(height: 12),
                Text(
                  "Hover over any node in the tree hierarchy below to see where it stands on the simulated screen to the left:",
                  style: GoogleFonts.outfit(fontSize: 14, color: AppTheme.textSecondary),
                ),
                const SizedBox(height: 24),
                
                // Nesting tree nodes
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppTheme.cardBg.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.white10),
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildInspectorNode("MyApp (MaterialApp)", "root", 0),
                          _buildInspectorNode("Scaffold (Page Layout)", "scaffold", 1),
                          Row(
                            children: [
                              const SizedBox(width: 40),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    _buildInspectorNode("AppBar (Top Navigation Bar)", "appbar", 2),
                                    _buildInspectorNode("Text (\"Flutter Demo Page\")", "appbar_text", 3),
                                    _buildInspectorNode("Center (Alignment Wrapper)", "center", 2),
                                    _buildInspectorNode("Column (Vertical Stack)", "column", 3),
                                    _buildInspectorNode("Text (\"You have pushed...\")", "text1", 4),
                                    _buildInspectorNode("Text (\"$_counter\")", "text2", 4),
                                    _buildInspectorNode("FloatingActionButton (Trigger FAB)", "fab", 2),
                                    _buildInspectorNode("Icon (Icons.add)", "icon", 3),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInspectorNode(String label, String hoverKey, int indent) {
    final isHovered = _activeHover == hoverKey;
    Color nodeColor = AppTheme.neonPurple;
    if (hoverKey == 'appbar' || hoverKey == 'appbar_text' || hoverKey == 'fab' || hoverKey == 'icon') {
      nodeColor = AppTheme.neonCyan;
    } else if (hoverKey == 'text1' || hoverKey == 'text2') {
      nodeColor = AppTheme.neonOrange;
    }

    return MouseRegion(
      onEnter: (_) => setState(() => _activeHover = hoverKey),
      onExit: (_) => setState(() => _activeHover = ''),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        margin: EdgeInsets.only(left: indent * 24.0, bottom: 6),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isHovered ? nodeColor.withValues(alpha: 0.15) : Colors.black26,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isHovered ? nodeColor : Colors.white10,
            width: isHovered ? 1.5 : 1.0,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              hoverKey == 'icon'
                  ? Icons.image
                  : (hoverKey.contains('text') ? Icons.title : Icons.widgets),
              size: 14,
              color: isHovered ? nodeColor : Colors.white54,
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: GoogleFonts.firaCode(
                fontSize: 12,
                fontWeight: isHovered ? FontWeight.bold : FontWeight.normal,
                color: isHovered ? Colors.white : Colors.white70,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
