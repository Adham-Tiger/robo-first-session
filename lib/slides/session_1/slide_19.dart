import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class Slide19ForLoop extends StatefulWidget {
  const Slide19ForLoop({super.key});

  @override
  State<Slide19ForLoop> createState() => _Slide19ForLoopState();
}

class _Slide19ForLoopState extends State<Slide19ForLoop> {
  int _i = 1;

  // -1:reset, 0: initial, 1: checking, 2: executing/printing, 3: incrementing, 4: terminated
  int _step =-1;
    final List<String> _consoleLogs = [];

  void _resetSimulator() {
    setState(() {
      _i = 1;
      _step = -1;
      _consoleLogs.clear();
    });
  }

  void _nextStep() {
    setState(() {
      if(_step==-1){
        //init phase
        _i=1;
        _step=0;
      }
      else if (_step == 0) {
        _step = 1;
      } else if (_step == 1) {
        // Condition check phase
        if (_i <= 5) {
          _step = 2;
        } else {
          _step = 4; // Terminated
        }
      } else if (_step == 2) {
        // Execution/Print phase
        _consoleLogs.add("[$_i] Hello World");
        _step = 3;
      } else if (_step == 3) {
        // Increment phase
        _i++;
        _step = 1; // Back to condition checking
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SlideBase(
      title: "Loops: For Loop",
      subtitle: "Repeating Actions",
      child: Row(
        children: [
          // Left: Explanation & Controller
          Expanded(
            flex: 5,
            child: Padding(
              padding: const EdgeInsets.only(right: 24.0),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Loops are used to run a block of code multiple times. A for loop is ideal when you know in advance how many times you want the loop to execute.",
                      style: GoogleFonts.outfit(
                        fontSize: 16,
                        height: 1.6,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Interactive Controller Card
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: AppTheme.cardBg,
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
                                "Variable state: i = $_i",
                                style: GoogleFonts.outfit(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.neonCyan,
                                ),
                              ),
                              Text(
                                _getStepDescription(),
                                style: GoogleFonts.outfit(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: AppTheme.neonOrange,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              ElevatedButton.icon(
                                onPressed: _step == 4 ? null : _nextStep,
                                icon: Icon(Icons.play_arrow),
                                label: Text(
                                  _step == 0 ? "Start Loop" : "Next Step",
                                  style: GoogleFonts.outfit(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppTheme.neonCyan,
                                  foregroundColor: Colors.black,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                              ),
                              OutlinedButton.icon(
                                onPressed: _resetSimulator,
                                icon: Icon(Icons.refresh),
                                label: Text(
                                  "Reset",
                                  style: GoogleFonts.outfit(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: AppTheme.neonPurple,
                                  side: BorderSide(color: AppTheme.neonPurple),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Right: Visual Loop Code Trace & Virtual Console Output
          Expanded(
            flex: 5,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // Code block with phase highlight
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0F172A),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.white10),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Code execution trace:",
                          style: GoogleFonts.outfit(
                            fontSize: 12,
                            color: AppTheme.textSecondary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        _buildCodeLine("void main() {", false),

                        // Highlight sections of the for loop head
                        Padding(
                          padding: const EdgeInsets.only(left: 12.0),
                          child: RichText(
                            text: TextSpan(
                              style: GoogleFonts.firaCode(
                                fontSize: 12,
                                color: AppTheme.textSecondary,
                              ),
                              children: [
                                TextSpan(text: "for ("),
                                TextSpan(
                                  text: "int i = 1;",
                                  style: TextStyle(
                                    color: _step == 0 
                                        ? Colors.white
                                        : AppTheme.textSecondary,
                                    backgroundColor: _step == 0 
                                        ? AppTheme.neonCyan.withValues(
                                            alpha: 0.2,
                                          )
                                        : Colors.transparent,
                                    fontWeight: _step == 0 
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                  ),
                                ),
                                TextSpan(text: " "),
                                TextSpan(
                                  text: "i <= 5;",
                                  style: TextStyle(
                                    color: _step == 1 && _i >= 1
                                        ? Colors.white
                                        : AppTheme.textSecondary,
                                    backgroundColor: _step == 1 && _i >= 1
                                        ? AppTheme.neonPurple.withValues(
                                            alpha: 0.2,
                                          )
                                        : Colors.transparent,
                                    fontWeight: _step == 1 && _i >= 1
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                  ),
                                ),
                                TextSpan(text: " "),
                                TextSpan(
                                  text: "i++",
                                  style: TextStyle(
                                    color: _step == 3
                                        ? Colors.white
                                        : AppTheme.textSecondary,
                                    backgroundColor: _step == 3
                                        ? AppTheme.neonOrange.withValues(
                                            alpha: 0.2,
                                          )
                                        : Colors.transparent,
                                    fontWeight: _step == 3
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                  ),
                                ),
                                TextSpan(text: ") {"),
                              ],
                            ),
                          ),
                        ),

                        _buildCodeLine(
                          "    print(\"Hello World\");",
                          _step == 2,
                        ),
                        _buildCodeLine("  }", false),
                        _buildCodeLine("}", false),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Virtual Console Output
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.white12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Virtual Output Console:",
                          style: GoogleFonts.outfit(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.white54,
                          ),
                        ),
                        const SizedBox(height: 12),
                        LimitedBox(
                          maxHeight: 100,
                          child: _consoleLogs.isEmpty
                              ? Center(
                                  child: Text(
                                    "[Console is empty. Start loop to see output]",
                                    style: GoogleFonts.firaCode(
                                      fontSize: 12,
                                      color: Colors.white24,
                                    ),
                                  ),
                                )
                              : ListView.builder(
                                  itemCount: _consoleLogs.length,
                                  itemBuilder: (context, index) {
                                    return Text(
                                      _consoleLogs[index],
                                      style: GoogleFonts.firaCode(
                                        fontSize: 13,
                                        color: AppTheme.neonCyan,
                                      ),
                                    );
                                  },
                                ),
                        ),
                      ],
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

  String _getStepDescription() {
    switch (_step) {
      case 0: return "intializing variable";
      case -1:
        return "Not Started";
      case 1:
        return _i <= 5
            ? "Checking: $_i <= 5 (TRUE)"
            : "Checking: $_i <= 5 (FALSE)";
      case 2:
        return "Executing Loop Body";
      case 3:
        return "Incrementing i";
      case 4:
        return "Loop Terminated";
      default:
        return "";
    }
  }

  Widget _buildCodeLine(String line, bool isHighlighted) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: isHighlighted
            ? AppTheme.neonCyan.withValues(alpha: 0.12)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        line,
        style: GoogleFonts.firaCode(
          fontSize: 12,
          fontWeight: isHighlighted ? FontWeight.bold : FontWeight.normal,
          color: isHighlighted ? Colors.white : AppTheme.textSecondary,
        ),
      ),
    );
  }
}
