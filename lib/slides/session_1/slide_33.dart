import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

enum _ShapeType { circle, square, triangle }

class _ShapeItem {
  final String id;
  final _ShapeType type;
  bool isDrawing;

  _ShapeItem({required this.id, required this.type, bool? isDrawing}) : isDrawing = isDrawing ?? false;
}

class Slide33Polymorphism extends StatefulWidget {
  const Slide33Polymorphism({super.key});

  @override
  State<Slide33Polymorphism> createState() => _Slide33PolymorphismState();
}

class _Slide33PolymorphismState extends State<Slide33Polymorphism> {
  final List<_ShapeItem> _shapeList = [
    _ShapeItem(id: '1', type: _ShapeType.circle),
    _ShapeItem(id: '2', type: _ShapeType.square),
    _ShapeItem(id: '3', type: _ShapeType.triangle),
  ];

  bool _isExecuting = false;
  String _consoleOutput = 'Polymorphic list initialized: List<Shape> shapes = [Circle(), Square(), Triangle()];';

  void _addShape(_ShapeType type) {
    if (_shapeList.length >= 6) {
      setState(() {
        _consoleOutput = 'Canvas Limit: Maximum 6 shapes for demo.';
      });
      return;
    }
    setState(() {
      _shapeList.add(_ShapeItem(id: '${_shapeList.length + 1}', type: type));
      _consoleOutput = 'Added new ${_shapeName(type)} object to List<Shape> shapes.';
    });
  }

  void _clearShapes() {
    setState(() {
      _shapeList.clear();
      _consoleOutput = 'List<Shape> cleared.';
    });
  }

  String _shapeName(_ShapeType t) {
    switch (t) {
      case _ShapeType.circle:
        return 'Circle';
      case _ShapeType.square:
        return 'Square';
      case _ShapeType.triangle:
        return 'Triangle';
    }
  }

  Future<void> _executePolymorphicLoop() async {
    if (_shapeList.isEmpty || _isExecuting) return;

    setState(() {
      _isExecuting = true;
      _consoleOutput = '>>> LOOP STARTING: for (Shape shape in shapes) shape.draw();\n';
    });

    for (int i = 0; i < _shapeList.length; i++) {
      final item = _shapeList[i];
      setState(() {
        item.isDrawing = true;
        _consoleOutput += '\n[Step ${i + 1}] shape reference type: Shape\nRuntime type: ${item.type.name.toUpperCase()}\nExecuting @override draw() -> Drawn ${item.type.name}! ✨';
      });

      await Future.delayed(const Duration(milliseconds: 700));

      if (mounted) {
        setState(() {
          item.isDrawing = false;
        });
      }
    }

    if (mounted) {
      setState(() {
        _isExecuting = false;
        _consoleOutput += '\n\n>>> LOOP COMPLETED! Dynamic binding resolved all calls correctly at runtime.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SlideBase(
      title: "Polymorphism",
      subtitle: "OOP Pillar #2: Dynamic Method Dispatch",
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left Panel: Concept & Controls
          Expanded(
            flex: 5,
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.only(right: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Concept explanation card
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppTheme.cardBg.withValues(alpha: 0.5),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: AppTheme.neonCyan.withValues(alpha: 0.3),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.style, color: AppTheme.neonCyan, size: 22),
                              const SizedBox(width: 8),
                              Text(
                                "POLYMORPHISM (Many Forms)",
                                style: GoogleFonts.outfit(
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.neonCyan,
                                  fontSize: 14,
                                  letterSpacing: 1.2,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(
                            "Treating child objects via a common parent interface. The exact method implementation is determined at runtime based on the actual object instance!",
                            style: GoogleFonts.outfit(color: AppTheme.textSecondary, fontSize: 13, height: 1.4),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Controls to build list
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppTheme.cardBg,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.white10),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "BUILD POLYMORPHIC ARRAY (List<Shape>):",
                            style: GoogleFonts.outfit(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.neonCyan,
                              letterSpacing: 1,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Expanded(
                                child: ElevatedButton.icon(
                                  onPressed: _isExecuting ? null : () => _addShape(_ShapeType.circle),
                                  icon: const Icon(Icons.circle_outlined, size: 16),
                                  label: Text("+ Circle", style: GoogleFonts.outfit(fontSize: 12)),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppTheme.neonCyan.withValues(alpha: 0.2),
                                    foregroundColor: AppTheme.neonCyan,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 6),
                              Expanded(
                                child: ElevatedButton.icon(
                                  onPressed: _isExecuting ? null : () => _addShape(_ShapeType.square),
                                  icon: const Icon(Icons.crop_square, size: 16),
                                  label: Text("+ Square", style: GoogleFonts.outfit(fontSize: 12)),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppTheme.neonPurple.withValues(alpha: 0.2),
                                    foregroundColor: AppTheme.neonPurple,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 6),
                              Expanded(
                                child: ElevatedButton.icon(
                                  onPressed: _isExecuting ? null : () => _addShape(_ShapeType.triangle),
                                  icon: const Icon(Icons.change_history, size: 16),
                                  label: Text("+ Triangle", style: GoogleFonts.outfit(fontSize: 12)),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppTheme.neonGreen.withValues(alpha: 0.2),
                                    foregroundColor: AppTheme.neonGreen,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              onPressed: _isExecuting || _shapeList.isEmpty ? null : _executePolymorphicLoop,
                              icon: const Icon(Icons.play_circle_fill, size: 20),
                              label: Text(
                                "Run: for (Shape s in shapes) s.draw();",
                                style: GoogleFonts.firaCode(fontSize: 13, fontWeight: FontWeight.bold),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppTheme.neonOrange,
                                foregroundColor: Colors.black,
                                padding: const EdgeInsets.symmetric(vertical: 12),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Right Panel: Interactive Shape Stage & Dynamic Dispatch Console
          Expanded(
            flex: 5,
            child: Column(
              children: [
                // Visual Stage
                Container(
                  height: 180,
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.black45,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.white10),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "POLYMORPHIC SHAPE CANVAS (List<Shape>)",
                            style: GoogleFonts.outfit(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.white70),
                          ),
                          TextButton(
                            onPressed: _isExecuting ? null : _clearShapes,
                            child: Text("Clear", style: GoogleFonts.outfit(fontSize: 11, color: Colors.redAccent)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Expanded(
                        child: _shapeList.isEmpty
                            ? Center(child: Text("List is empty. Add shapes above!", style: GoogleFonts.outfit(color: Colors.white30)))
                            : SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  children: _shapeList.map((item) => _buildShapeWidget(item)).toList(),
                                ),
                              ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                // Console output
                Expanded(
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppTheme.neonCyan.withValues(alpha: 0.4)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "DYNAMIC METHOD DISPATCH LOG:",
                          style: GoogleFonts.outfit(fontSize: 10, fontWeight: FontWeight.bold, color: AppTheme.neonCyan),
                        ),
                        const SizedBox(height: 6),
                        Expanded(
                          child: SingleChildScrollView(
                            child: Text(
                              _consoleOutput,
                              style: GoogleFonts.firaCode(fontSize: 12, color: Colors.cyanAccent, height: 1.4),
                            ),
                          ),
                        ),
                      ],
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

  Widget _buildShapeWidget(_ShapeItem item) {
    Color itemColor;
    IconData iconData;

    switch (item.type) {
      case _ShapeType.circle:
        itemColor = AppTheme.neonCyan;
        iconData = Icons.circle_outlined;
        break;
      case _ShapeType.square:
        itemColor = AppTheme.neonPurple;
        iconData = Icons.crop_square;
        break;
      case _ShapeType.triangle:
        itemColor = AppTheme.neonGreen;
        iconData = Icons.change_history;
        break;
    }

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(12),
      width: 80,
      decoration: BoxDecoration(
        color: item.isDrawing ? itemColor.withValues(alpha: 0.3) : AppTheme.cardBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: item.isDrawing ? itemColor : Colors.white24,
          width: item.isDrawing ? 2.5 : 1,
        ),
        boxShadow: item.isDrawing
            ? [BoxShadow(color: itemColor.withValues(alpha: 0.6), blurRadius: 15)]
            : [],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(iconData, color: itemColor, size: 28)
              .animate(target: item.isDrawing ? 1 : 0)
              .scale(begin: const Offset(1, 1), end: const Offset(1.3, 1.3))
              .rotate(duration: 400.ms),
          const SizedBox(height: 6),
          Text(
            item.type.name,
            style: GoogleFonts.outfit(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.white),
          ),
        ],
      ),
    );
  }
}
