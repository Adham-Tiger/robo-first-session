import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class Slide28SortingGame extends StatefulWidget {
  const Slide28SortingGame({super.key});

  @override
  State<Slide28SortingGame> createState() => _Slide28SortingGameState();
}

class _ItemData {
  final String label;
  final String type;
  bool isPlaced = false;
  _ItemData(this.label, this.type);
}

class _Slide28SortingGameState extends State<Slide28SortingGame> {
  // Game Items
  final List<_ItemData> _items = [
    _ItemData("45", "int"),
    _ItemData("3.1415", "double"),
    _ItemData("\"Hello\"", "String"),
    _ItemData("true", "bool"),
    _ItemData("-99", "int"),
    _ItemData("1.75", "double"),
    _ItemData("\"Flutter\"", "String"),
    _ItemData("false", "bool"),
  ];

  // Containers holding placed items
  final Map<String, List<String>> _buckets = {
    "int": [],
    "double": [],
    "String": [],
    "bool": [],
  };

  int _score = 0;
  String? _selectedChip; // For click-to-select mobile fallback

  void _resetGame() {
    setState(() {
      for (var item in _items) {
        item.isPlaced = false;
      }
      _buckets.forEach((key, value) => value.clear());
      _score = 0;
      _selectedChip = null;
    });
  }

  void _handlePlacement(String itemLabel, String itemType, String bucketType) {
    if (itemType == bucketType) {
      setState(() {
        final item = _items.firstWhere((element) => element.label == itemLabel);
        if (!item.isPlaced) {
          item.isPlaced = true;
          _buckets[bucketType]!.add(itemLabel);
          _score += 10;
          _selectedChip = null;
        }
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Correct! $itemLabel is indeed a $itemType."),
          backgroundColor: AppTheme.neonGreen.withValues(alpha: 0.8),
          duration: const Duration(milliseconds: 600),
        ),
      );
    } else {
      setState(() {
        _score = max(0, _score - 5);
        _selectedChip = null;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Oops! Incorrect data type. Try again!"),
          backgroundColor: Colors.redAccent,
          duration: Duration(milliseconds: 600),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final gameWon = _items.every((element) => element.isPlaced);

    return SlideBase(
      title: "Game: Datatype Matcher",
      subtitle: "Dart Basics Challenge",
      action: ElevatedButton.icon(
        onPressed: _resetGame,
        icon: Icon(Icons.refresh, size: 16),
        label: Text(
          "Reset",
          style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppTheme.neonPurple,
          foregroundColor: Colors.white,
        ),
      ),
      child: SingleChildScrollView(
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    "Instructions: Drag values into the correct boxes, or Tap a value and then tap its target box.",
                    style: GoogleFonts.outfit(
                      fontSize: 15,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ),
                Text(
                  "SCORE: $_score pts",
                  style: GoogleFonts.outfit(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    color: AppTheme.neonOrange,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Remaining items list
            Container(
              height: 90,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.02),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white10),
              ),
              child: Center(
                child: gameWon
                    ? Text(
                            "🎉 CONGRATULATIONS! ALL VARIABLES DECLARED CORRECTLY! 🎉",
                            style: GoogleFonts.outfit(
                              color: AppTheme.neonGreen,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          )
                          .animate(onPlay: (c) => c.repeat())
                          .shimmer(duration: 1200.ms)
                    : Wrap(
                        spacing: 12,
                        children: _items
                            .where((item) => !item.isPlaced)
                            .map((item) => _buildDraggableChip(item))
                            .toList(),
                      ),
              ),
            ),

            const SizedBox(height: 30),

            // Buckets (Drag Targets)
            Row(
              children: [
                _buildBucket("int", AppTheme.neonCyan),
                const SizedBox(width: 16),
                _buildBucket("double", AppTheme.neonPurple),
                const SizedBox(width: 16),
                _buildBucket("String", AppTheme.neonOrange),
                const SizedBox(width: 16),
                _buildBucket("bool", AppTheme.neonGreen),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDraggableChip(_ItemData item) {
    final isSelected = _selectedChip == item.label;

    final chipWidget = ActionChip(
      label: Text(
        item.label,
        style: GoogleFonts.firaCode(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: isSelected ? Colors.black : Colors.white,
        ),
      ),
      backgroundColor: isSelected ? AppTheme.neonCyan : AppTheme.cardBg,
      side: BorderSide(
        color: isSelected ? Colors.white : Colors.white30,
        width: 1.5,
      ),
      onPressed: () {
        setState(() {
          if (_selectedChip == item.label) {
            _selectedChip = null;
          } else {
            _selectedChip = item.label;
          }
        });
      },
    );

    return Draggable<Map<String, String>>(
      data: {"label": item.label, "type": item.type},
      feedback: Material(
        color: Colors.transparent,
        child: chipWidget.animate().scale(begin: const Offset(1.1, 1.1)),
      ),
      childWhenDragging: Opacity(opacity: 0.3, child: chipWidget),
      child: chipWidget,
    );
  }

  Widget _buildBucket(String type, Color color) {
    final isTargetSelected = _selectedChip != null;
    final itemsInBucket = _buckets[type]!;

    return Expanded(
      child: DragTarget<Map<String, String>>(
        onWillAcceptWithDetails: (details) => true,
        onAcceptWithDetails: (details) {
          final data = details.data;
          _handlePlacement(data["label"]!, data["type"]!, type);
        },
        builder: (context, candidateData, rejectedData) {
          final isHovering = candidateData.isNotEmpty;
          return InkWell(
            onTap: isTargetSelected
                ? () {
                    final item = _items.firstWhere(
                      (element) => element.label == _selectedChip,
                    );
                    _handlePlacement(item.label, item.type, type);
                  }
                : null,
            borderRadius: BorderRadius.circular(20),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              decoration: BoxDecoration(
                color: isHovering
                    ? color.withValues(alpha: 0.15)
                    : (isTargetSelected
                          ? color.withValues(alpha: 0.04)
                          : AppTheme.cardBg.withValues(alpha: 0.3)),
                border: Border.all(
                  color: isHovering
                      ? color
                      : (isTargetSelected
                            ? color.withValues(alpha: 0.4)
                            : Colors.white12),
                  width: isHovering ? 2.5 : 1.5,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: isHovering
                    ? [
                        BoxShadow(
                          color: color.withValues(alpha: 0.15),
                          blurRadius: 15,
                        ),
                      ]
                    : [],
              ),
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Text(
                    type.toUpperCase(),
                    style: GoogleFonts.outfit(
                      fontWeight: FontWeight.w900,
                      fontSize: 20,
                      color: color,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    width: double.infinity,
                    constraints: BoxConstraints(minHeight: 90),
                    decoration: BoxDecoration(
                      color: Colors.black26,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.all(10),
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: itemsInBucket.length,
                      itemBuilder: (context, index) => Container(
                        margin: const EdgeInsets.only(bottom: 8),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: color.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(
                            color: color.withValues(alpha: 0.3),
                          ),
                        ),
                        child: Center(
                          child: Text(
                            itemsInBucket[index],
                            style: GoogleFonts.firaCode(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
