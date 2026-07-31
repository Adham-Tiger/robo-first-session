import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class _PointObject {
  final String address;
  double x;
  double y;

  _PointObject({
    required this.address,
    required this.x,
    required this.y,
  });
}

class SlideS2_04ClassObjectSimulator extends StatefulWidget {
  const SlideS2_04ClassObjectSimulator({super.key});

  @override
  State<SlideS2_04ClassObjectSimulator> createState() =>
      _SlideS2_04ClassObjectSimulatorState();
}

class _SlideS2_04ClassObjectSimulatorState
    extends State<SlideS2_04ClassObjectSimulator> {
  double _inputX = 5.0;
  double _inputY = 10.0;

  final List<_PointObject> _heapMemory = [
    _PointObject(address: '0x10A9', x: 3.0, y: 4.0),
  ];

  String _consoleOutput = "Initialized heap memory with Point(3.0, 4.0).";

  void _createPoint() {
    if (_heapMemory.length >= 4) {
      setState(() {
        _consoleOutput =
            "Memory Full: Maximum 4 demo instances allowed. Delete one first!";
      });
      return;
    }
    final addr =
        "0x${(1000 + _heapMemory.length * 3721).toRadixString(16).toUpperCase()}";
    final obj = _PointObject(address: addr, x: _inputX, y: _inputY);
    setState(() {
      _heapMemory.add(obj);
      _consoleOutput =
          "Point object instantiated at $addr with x=$_inputX, y=$_inputY.";
    });
  }

  void _mutatePoint(int index, double dx, double dy) {
    setState(() {
      _heapMemory[index].x += dx;
      _heapMemory[index].y += dy;
      _consoleOutput =
          "Mutated heap object at ${_heapMemory[index].address}: x=${_heapMemory[index].x}, y=${_heapMemory[index].y}";
    });
  }

  void _deletePoint(int index) {
    final addr = _heapMemory[index].address;
    setState(() {
      _heapMemory.removeAt(index);
      _consoleOutput = "Garbage Collector freed object at $addr.";
    });
  }

  @override
  Widget build(BuildContext context) {
    return SlideBase(
      title: "Interactive Simulator: Class Instantiation",
      subtitle: "Live Memory Heap & Field Mutator",
      child: Row(
        children: [
          // Left: Object Construction Controls & Live Code
          Expanded(
            flex: 5,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: AppTheme.cardBg.withValues(alpha: 0.6),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: AppTheme.neonCyan.withValues(alpha: 0.3),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Configure Instance Parameters",
                          style: GoogleFonts.outfit(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.neonCyan,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "X Coordinate: ${_inputX.toStringAsFixed(1)}",
                                    style: GoogleFonts.outfit(
                                      fontSize: 13,
                                      color: AppTheme.textPrimary,
                                    ),
                                  ),
                                  Slider(
                                    value: _inputX,
                                    min: -20,
                                    max: 20,
                                    divisions: 40,
                                    activeColor: AppTheme.neonCyan,
                                    onChanged: (val) =>
                                        setState(() => _inputX = val),
                                  ),
                                ],
                              ),
                            ),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Y Coordinate: ${_inputY.toStringAsFixed(1)}",
                                    style: GoogleFonts.outfit(
                                      fontSize: 13,
                                      color: AppTheme.textPrimary,
                                    ),
                                  ),
                                  Slider(
                                    value: _inputY,
                                    min: -20,
                                    max: 20,
                                    divisions: 40,
                                    activeColor: AppTheme.neonPurple,
                                    onChanged: (val) =>
                                        setState(() => _inputY = val),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: _createPoint,
                            icon: const Icon(Icons.add_location_alt_rounded),
                            label: Text(
                              "Point p = Point(${_inputX.toStringAsFixed(1)}, ${_inputY.toStringAsFixed(1)});",
                              style: GoogleFonts.firaCode(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppTheme.neonCyan,
                              foregroundColor: Colors.black,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Output Console
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppTheme.codeBg,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.white12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Runtime Heap Log:",
                          style: GoogleFonts.outfit(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          _consoleOutput,
                          style: GoogleFonts.firaCode(
                            fontSize: 12,
                            color: Colors.greenAccent,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 20),

          // Right: Active Heap Objects Pool
          Expanded(
            flex: 5,
            child: Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: AppTheme.cardBg.withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: AppTheme.neonPurple.withValues(alpha: 0.3),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Allocated Objects in Heap (${_heapMemory.length}/4)",
                        style: GoogleFonts.outfit(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.neonPurple,
                        ),
                      ),
                      if (_heapMemory.isNotEmpty)
                        TextButton(
                          onPressed: () => setState(() {
                            _heapMemory.clear();
                            _consoleOutput = "Heap memory cleared.";
                          }),
                          child: Text(
                            "Clear Heap",
                            style: GoogleFonts.outfit(
                              fontSize: 12,
                              color: Colors.redAccent,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const Divider(color: Colors.white12),
                  Expanded(
                    child: _heapMemory.isEmpty
                        ? Center(
                            child: Text(
                              "No Point objects in Heap.\nClick button on left to instantiate!",
                              textAlign: TextAlign.center,
                              style: GoogleFonts.outfit(
                                fontSize: 13,
                                color: AppTheme.textSecondary,
                              ),
                            ),
                          )
                        : ListView.builder(
                            itemCount: _heapMemory.length,
                            itemBuilder: (context, idx) {
                              final item = _heapMemory[idx];
                              return Container(
                                margin: const EdgeInsets.only(bottom: 10),
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: AppTheme.codeBg,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: AppTheme.neonCyan.withValues(
                                      alpha: 0.3,
                                    ),
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        color: AppTheme.neonCyan.withValues(
                                          alpha: 0.15,
                                        ),
                                        shape: BoxShape.circle,
                                      ),
                                      child: Icon(
                                        Icons.memory_rounded,
                                        color: AppTheme.neonCyan,
                                        size: 20,
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "Point@${item.address}",
                                            style: GoogleFonts.firaCode(
                                              fontSize: 13,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.amberAccent,
                                            ),
                                          ),
                                          Text(
                                            "x: ${item.x.toStringAsFixed(1)}, y: ${item.y.toStringAsFixed(1)}",
                                            style: GoogleFonts.firaCode(
                                              fontSize: 12,
                                              color: AppTheme.textPrimary,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    IconButton(
                                      icon: const Icon(
                                        Icons.add_circle_outline,
                                        size: 20,
                                        color: Colors.greenAccent,
                                      ),
                                      tooltip: "Mutate (+1, +1)",
                                      onPressed: () => _mutatePoint(idx, 1, 1),
                                    ),
                                    IconButton(
                                      icon: const Icon(
                                        Icons.delete_outline,
                                        size: 20,
                                        color: Colors.redAccent,
                                      ),
                                      tooltip: "Free Memory",
                                      onPressed: () => _deletePoint(idx),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
