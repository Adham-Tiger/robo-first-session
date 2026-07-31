import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class _FactoryPoint {
  final String memoryAddr;
  final String source;
  final double x;
  final double y;

  _FactoryPoint({
    required this.memoryAddr,
    required this.source,
    required this.x,
    required this.y,
  });
}

class SlideS2_11FactoryConstructorSimulator extends StatefulWidget {
  const SlideS2_11FactoryConstructorSimulator({super.key});

  @override
  State<SlideS2_11FactoryConstructorSimulator> createState() =>
      _SlideS2_11FactoryConstructorSimulatorState();
}

class _SlideS2_11FactoryConstructorSimulatorState
    extends State<SlideS2_11FactoryConstructorSimulator> {
  // Static singleton cached instance
  static const String staticOriginAddr = '0xORIGIN_001';

  final List<_FactoryPoint> _retrievedInstances = [];
  int _standardCount = 0;
  String _log = "Click buttons to observe memory addresses allocated or reused!";

  void _callFactoryOrigin() {
    setState(() {
      _retrievedInstances.add(
        _FactoryPoint(
          memoryAddr: staticOriginAddr,
          source: "factory Point.originPoint() [Cached Instance]",
          x: 0,
          y: 0,
        ),
      );
      _log =
          "Factory Constructor called: REUSED static cached memory address '$staticOriginAddr' (No new allocation).";
    });
  }

  void _callStandardConstructor() {
    _standardCount++;
    final addr = "0xALLOC_00$_standardCount";
    setState(() {
      _retrievedInstances.add(
        _FactoryPoint(
          memoryAddr: addr,
          source: "Point(0, 0) [Standard Constructor]",
          x: 0,
          y: 0,
        ),
      );
      _log =
          "Standard Constructor called: Allocated BRAND NEW memory address '$addr' on Heap!";
    });
  }

  @override
  Widget build(BuildContext context) {
    return SlideBase(
      title: "Interactive Simulator: Factory Caching",
      subtitle: "Observe Memory Address Reuse vs New Heap Allocations",
      child: Row(
        children: [
          // Left: Construction Action Controls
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
                          "Trigger Constructor Strategy",
                          style: GoogleFonts.outfit(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.neonCyan,
                          ),
                        ),
                        const SizedBox(height: 14),

                        // Factory Call Button
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: _callFactoryOrigin,
                            icon: const Icon(Icons.cached_rounded),
                            label: Text(
                              "Point.originPoint()  [Factory]",
                              style: GoogleFonts.firaCode(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppTheme.neonGreen,
                              foregroundColor: Colors.black,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),

                        // Standard Call Button
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: _callStandardConstructor,
                            icon: const Icon(Icons.add_to_photos_rounded),
                            label: Text(
                              "Point(0, 0)  [Standard]",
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

                  // Log panel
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
                          "Factory Inspection Log:",
                          style: GoogleFonts.outfit(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          _log,
                          style: GoogleFonts.firaCode(
                            fontSize: 12,
                            color: Colors.lightGreenAccent,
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

          // Right: Returned Reference History & Address Checker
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
                        "Returned Object Pointers History",
                        style: GoogleFonts.outfit(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.neonPurple,
                        ),
                      ),
                      if (_retrievedInstances.isNotEmpty)
                        TextButton(
                          onPressed: () => setState(() {
                            _retrievedInstances.clear();
                            _log = "Cleared instance history.";
                          }),
                          child: Text(
                            "Clear List",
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
                    child: _retrievedInstances.isEmpty
                        ? Center(
                            child: Text(
                              "Click constructor buttons on the left\nto test factory caching!",
                              textAlign: TextAlign.center,
                              style: GoogleFonts.outfit(
                                fontSize: 13,
                                color: AppTheme.textSecondary,
                              ),
                            ),
                          )
                        : ListView.builder(
                            itemCount: _retrievedInstances.length,
                            itemBuilder: (context, idx) {
                              final item = _retrievedInstances[idx];
                              final isCached =
                                  item.memoryAddr == staticOriginAddr;
                              return Container(
                                margin: const EdgeInsets.only(bottom: 8),
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: AppTheme.codeBg,
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: isCached
                                        ? AppTheme.neonGreen
                                        : AppTheme.neonCyan.withValues(
                                            alpha: 0.4,
                                          ),
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      isCached
                                          ? Icons.sync_rounded
                                          : Icons.open_in_new_rounded,
                                      color: isCached
                                          ? AppTheme.neonGreen
                                          : AppTheme.neonCyan,
                                      size: 20,
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            item.memoryAddr,
                                            style: GoogleFonts.firaCode(
                                              fontSize: 13,
                                              fontWeight: FontWeight.bold,
                                              color: isCached
                                                  ? AppTheme.neonGreen
                                                  : Colors.amberAccent,
                                            ),
                                          ),
                                          Text(
                                            item.source,
                                            style: GoogleFonts.outfit(
                                              fontSize: 11,
                                              color: AppTheme.textSecondary,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: (isCached
                                                ? AppTheme.neonGreen
                                                : AppTheme.neonCyan)
                                            .withValues(alpha: 0.2),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Text(
                                        isCached ? "CACHED" : "NEW HEAP",
                                        style: GoogleFonts.outfit(
                                          fontSize: 10,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                      ),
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
