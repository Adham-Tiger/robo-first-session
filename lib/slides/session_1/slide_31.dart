import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class _CarObject {
  final String id;
  final String model;
  final String colorName;
  final Color color;
  final int topSpeed;
  String status;

  _CarObject({
    required this.id,
    required this.model,
    required this.colorName,
    required this.color,
    required this.topSpeed,
    String? status,
  }) : status = status ?? 'Parked';
}

class Slide31ClassVsObject extends StatefulWidget {
  const Slide31ClassVsObject({super.key});

  @override
  State<Slide31ClassVsObject> createState() => _Slide31ClassVsObjectState();
}

class _Slide31ClassVsObjectState extends State<Slide31ClassVsObject> {
  // Form fields for creating new objects
  String _selectedModel = 'CyberTruck';
  String _selectedColorName = 'Neon Cyan';
  Color _selectedColor = AppTheme.neonCyan;
  double _selectedSpeed = 240;

  // Instantiated objects pool
  final List<_CarObject> _instances = [
    _CarObject(
      id: '0x4A12',
      model: 'CyberTruck',
      colorName: 'Neon Cyan',
      color: AppTheme.neonCyan,
      topSpeed: 240,
    ),
  ];

  String _consoleOutput = 'Car object 0x4A12 created in Heap Memory.';

  void _instantiateCar() {
    if (_instances.length >= 4) {
      setState(() {
        _consoleOutput = 'Memory Warning: Maximum demo objects reached (4). Delete one first!';
      });
      return;
    }
    final newId = '0x${(1000 + _instances.length * 1337).toRadixString(16).toUpperCase()}';
    final newCar = _CarObject(
      id: newId,
      model: _selectedModel,
      colorName: _selectedColorName,
      color: _selectedColor,
      topSpeed: _selectedSpeed.toInt(),
    );
    setState(() {
      _instances.add(newCar);
      _consoleOutput = 'Car $newId = Car("$_selectedColorName", "$_selectedModel", ${_selectedSpeed.toInt()}) instantiated!';
    });
  }

  void _driveCar(_CarObject car) {
    setState(() {
      car.status = 'Driving at ${car.topSpeed} km/h 🚀';
      _consoleOutput = 'Executing: ${car.id}.drive() -> ${car.model} is accelerating to ${car.topSpeed} km/h!';
    });
  }

  void _honkCar(_CarObject car) {
    setState(() {
      car.status = 'Honking! 🔊';
      _consoleOutput = 'Executing: ${car.id}.honk() -> Beep Beep! 🔊';
    });
  }

  void _removeCar(int index) {
    setState(() {
      final removed = _instances.removeAt(index);
      _consoleOutput = 'Garbage Collector: Object ${removed.id} destroyed and freed from memory.';
    });
  }

  @override
  Widget build(BuildContext context) {
    return SlideBase(
      title: "Class vs. Object",
      subtitle: "Blueprint vs. Live Instances",
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left Panel: Concept & Blueprint Factory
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
                              Icon(Icons.architecture, color: AppTheme.neonCyan, size: 22),
                              const SizedBox(width: 8),
                              Text(
                                "CLASS (Blueprint)",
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
                            "Defines properties (color, model) & behaviors (drive, honk). No memory allocated until instantiated.",
                            style: GoogleFonts.outfit(color: AppTheme.textSecondary, fontSize: 13, height: 1.4),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Object Creator Controls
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
                            "CONSTRUCTOR ARGUMENTS (Instantiation)",
                            style: GoogleFonts.outfit(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.neonPurple,
                              letterSpacing: 1,
                            ),
                          ),
                          const SizedBox(height: 12),

                          // Model Selector
                          Row(
                            children: [
                              Text("Model: ", style: GoogleFonts.outfit(color: Colors.white70, fontSize: 13)),
                              const SizedBox(width: 8),
                              Wrap(
                                spacing: 6,
                                children: ['CyberTruck', 'Roadster', 'Phantom'].map((m) {
                                  final isSel = _selectedModel == m;
                                  return ChoiceChip(
                                    label: Text(m, style: GoogleFonts.outfit(fontSize: 12, color: isSel ? Colors.black : Colors.white)),
                                    selected: isSel,
                                    selectedColor: AppTheme.neonCyan,
                                    backgroundColor: Colors.white10,
                                    onSelected: (sel) {
                                      if (sel) setState(() => _selectedModel = m);
                                    },
                                  );
                                }).toList(),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),

                          // Color Selector
                          Row(
                            children: [
                              Text("Color: ", style: GoogleFonts.outfit(color: Colors.white70, fontSize: 13)),
                              const SizedBox(width: 8),
                              Wrap(
                                spacing: 6,
                                children: [
                                  _buildColorChip('Neon Cyan', AppTheme.neonCyan),
                                  _buildColorChip('Neon Purple', AppTheme.neonPurple),
                                  _buildColorChip('Neon Orange', AppTheme.neonOrange),
                                  _buildColorChip('Neon Green', AppTheme.neonGreen),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),

                          // Speed Slider
                          Row(
                            children: [
                              Text("Top Speed: ${_selectedSpeed.toInt()} km/h", style: GoogleFonts.outfit(color: Colors.white70, fontSize: 13)),
                              Expanded(
                                child: Slider(
                                  value: _selectedSpeed,
                                  min: 150,
                                  max: 350,
                                  divisions: 4,
                                  activeColor: AppTheme.neonCyan,
                                  onChanged: (val) => setState(() => _selectedSpeed = val),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 12),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              onPressed: _instantiateCar,
                              icon: const Icon(Icons.add_circle_outline, size: 18),
                              label: Text(
                                "Instantiate: Car car = Car(...)",
                                style: GoogleFonts.firaCode(fontSize: 13, fontWeight: FontWeight.bold),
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
                  ],
                ),
              ),
            ),
          ),

          // Right Panel: Heap Memory / Live Instances Pool & Console
          Expanded(
            flex: 5,
            child: Column(
              children: [
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "HEAP MEMORY (Live Objects)",
                      style: GoogleFonts.outfit(
                        color: AppTheme.neonGreen,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.2,
                      ),
                    ),
                    Text(
                      "${_instances.length} / 4 Allocated",
                      style: GoogleFonts.outfit(color: AppTheme.textSecondary, fontSize: 12),
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                // Instances list
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.black38,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.white10),
                    ),
                    child: _instances.isEmpty
                        ? Center(
                            child: Text(
                              "No objects in memory.\nClick Instantiate to build one from the class blueprint!",
                              textAlign: TextAlign.center,
                              style: GoogleFonts.outfit(color: Colors.white38),
                            ),
                          )
                        : ListView.builder(
                            itemCount: _instances.length,
                            itemBuilder: (context, index) {
                              final car = _instances[index];
                              return Container(
                                margin: const EdgeInsets.only(bottom: 10),
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: AppTheme.cardBg,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: car.color.withValues(alpha: 0.5), width: 1.5),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          children: [
                                            Icon(Icons.directions_car, color: car.color, size: 20),
                                            const SizedBox(width: 8),
                                            Text(
                                              "${car.model} (${car.id})",
                                              style: GoogleFonts.outfit(
                                                fontWeight: FontWeight.bold,
                                                color: Colors.white,
                                                fontSize: 14,
                                              ),
                                            ),
                                          ],
                                        ),
                                        IconButton(
                                          icon: const Icon(Icons.delete_outline, color: Colors.redAccent, size: 18),
                                          onPressed: () => _removeCar(index),
                                          tooltip: "Garbage Collect Object",
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      "Status: ${car.status}",
                                      style: GoogleFonts.outfit(color: car.color, fontSize: 12, fontWeight: FontWeight.w500),
                                    ),
                                    const SizedBox(height: 8),
                                    Row(
                                      children: [
                                        ElevatedButton(
                                          onPressed: () => _driveCar(car),
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: car.color.withValues(alpha: 0.2),
                                            foregroundColor: car.color,
                                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                            minimumSize: Size.zero,
                                          ),
                                          child: Text(".drive()", style: GoogleFonts.firaCode(fontSize: 11)),
                                        ),
                                        const SizedBox(width: 8),
                                        ElevatedButton(
                                          onPressed: () => _honkCar(car),
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: Colors.white10,
                                            foregroundColor: Colors.white,
                                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                            minimumSize: Size.zero,
                                          ),
                                          child: Text(".honk()", style: GoogleFonts.firaCode(fontSize: 11)),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ).animate().fadeIn().scale(begin: const Offset(0.9, 0.9));
                            },
                          ),
                  ),
                ),

                const SizedBox(height: 10),

                // Console output
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppTheme.neonGreen.withValues(alpha: 0.3)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "DART RUNTIME CONSOLE:",
                        style: GoogleFonts.outfit(fontSize: 10, fontWeight: FontWeight.bold, color: AppTheme.neonGreen),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _consoleOutput,
                        style: GoogleFonts.firaCode(fontSize: 12, color: Colors.lightGreenAccent),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildColorChip(String label, Color color) {
    final isSel = _selectedColorName == label;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedColorName = label;
          _selectedColor = color;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: isSel ? color.withValues(alpha: 0.3) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isSel ? color : Colors.white24),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(width: 10, height: 10, decoration: BoxDecoration(shape: BoxShape.circle, color: color)),
            const SizedBox(width: 4),
            Text(label, style: GoogleFonts.outfit(fontSize: 11, color: isSel ? Colors.white : Colors.white60)),
          ],
        ),
      ),
    );
  }
}
