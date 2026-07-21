import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class Slide21Collections extends StatefulWidget {
  const Slide21Collections({super.key});

  @override
  State<Slide21Collections> createState() => _Slide21CollectionsState();
}

class _Slide21CollectionsState extends State<Slide21Collections> {
  String _activeTab = "list"; // list, set, map

  // State for List Playground
  final List<String> _listItems = ["Alpha", "Beta", "Gamma"];
  final TextEditingController _listController = TextEditingController();

  // State for Set Playground
  final Set<String> _setItems = {"Android", "iOS", "Flutter"};
  final TextEditingController _setController = TextEditingController();
  String? _setError;

  // State for Map Playground
  final Map<String, String> _mapItems = {
    "Flutter": "Cross-Platform Framework",
    "Dart": "Programming Language",
    "RoboTech": "Best Student Activity",
  };
  final TextEditingController _mapKeyController = TextEditingController();
  final TextEditingController _mapValController = TextEditingController();

  void _addToList() {
    if (_listController.text.trim().isEmpty) return;
    setState(() {
      _listItems.add(_listController.text.trim());
      _listController.clear();
    });
  }

  void _addToSet() {
    final text = _setController.text.trim();
    if (text.isEmpty) return;
    setState(() {
      if (_setItems.contains(text)) {
        _setError =
            "🚫 Duplicate '$text' blocked! Sets only allow unique values.";
      } else {
        _setItems.add(text);
        _setError = null;
      }
      _setController.clear();
    });
  }

  void _addToMap() {
    final key = _mapKeyController.text.trim();
    final val = _mapValController.text.trim();
    if (key.isEmpty || val.isEmpty) return;
    setState(() {
      _mapItems[key] = val;
      _mapKeyController.clear();
      _mapValController.clear();
    });
  }

  @override
  void dispose() {
    _listController.dispose();
    _setController.dispose();
    _mapKeyController.dispose();
    _mapValController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideBase(
      title: "Collections in Dart",
      subtitle: "How we store multiple values together",
      child: Column(
        children: [
          // Selector tabs
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildTabButton("list", "List [ ]", AppTheme.neonCyan),
              const SizedBox(width: 12),
              _buildTabButton("set", "Set { }", AppTheme.neonPurple),
              const SizedBox(width: 12),
              _buildTabButton("map", "Map {K: V}", AppTheme.neonOrange),
            ],
          ),
          const SizedBox(height: 24),

          Expanded(
            child: Row(
              children: [
                // Explanatory Panel
                Expanded(
                  flex: 4,
                  child: Card(
                    color: AppTheme.cardBg.withValues(alpha: 0.4),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                      side: BorderSide(color: Colors.white10),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [_buildTabExplanation()],
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 24),
                // Interactive Sandbox Panel
                Expanded(
                  flex: 5,
                  child: Card(
                    color: Colors.black.withValues(alpha: 0.5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                      side: BorderSide(
                        color: _activeTab == "list"
                            ? AppTheme.neonCyan.withValues(alpha: 0.3)
                            : (_activeTab == "set"
                                  ? AppTheme.neonPurple.withValues(alpha: 0.3)
                                  : AppTheme.neonOrange.withValues(alpha: 0.3)),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: _buildPlayground(),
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

  Widget _buildTabButton(String tab, String label, Color color) {
    final active = _activeTab == tab;
    return ElevatedButton(
      onPressed: () {
        setState(() {
          _activeTab = tab;
        });
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: active ? color : AppTheme.cardBg,
        foregroundColor: active ? Colors.black : Colors.white,
        side: BorderSide(
          color: active ? Colors.white : Colors.white12,
          width: 1.5,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      ),
      child: Text(
        label,
        style: GoogleFonts.outfit(fontWeight: FontWeight.w900, fontSize: 16),
      ),
    );
  }

  Widget _buildTabExplanation() {
    switch (_activeTab) {
      case "list":
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "LIST (Ordered Collection)",
              style: GoogleFonts.outfit(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppTheme.neonCyan,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              "Like a box with many smaller numbered boxes inside. Each item has a numeric index starting from 0.",
              style: GoogleFonts.outfit(
                color: AppTheme.textSecondary,
                fontSize: 15,
              ),
            ),
            const SizedBox(height: 16),
            _buildCodeSnippet(
              "List<String> list = ['Alpha', 'Beta'];\nprint(list[0]); // Output: Alpha\nlist.add('Gamma'); // Adds to end",
            ),
            const SizedBox(height: 16),
            _buildFeatureBadge("Allows duplicate values"),
            _buildFeatureBadge("Preserves insertion order"),
            _buildFeatureBadge("Accessible by index number"),
          ],
        );
      case "set":
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "SET (Unique Collection)",
              style: GoogleFonts.outfit(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppTheme.neonPurple,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              "Similar to a List, but it guarantees that duplicate values are blocked. Insertion order is not guaranteed.",
              style: GoogleFonts.outfit(
                color: AppTheme.textSecondary,
                fontSize: 15,
              ),
            ),
            const SizedBox(height: 16),
            _buildCodeSnippet(
              "Set<String> unique = {'Android', 'iOS'};\nunique.add('Android'); // Blocked! No change\nprint(unique); // {'Android', 'iOS'}",
            ),
            const SizedBox(height: 16),
            _buildFeatureBadge("NO duplicate elements allowed"),
            _buildFeatureBadge(
              "Highly optimized for membership checks (.contains)",
            ),
          ],
        );
      case "map":
      default:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "MAP (Key-Value Pairs)",
              style: GoogleFonts.outfit(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppTheme.neonOrange,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              "Stores data as key-value pairs. Keys must be unique, values can be duplicates. Like a dictionary lookup.",
              style: GoogleFonts.outfit(
                color: AppTheme.textSecondary,
                fontSize: 15,
              ),
            ),
            const SizedBox(height: 16),
            _buildCodeSnippet(
              "Map<String, String> map = {\n  'Dart': 'Programming Language',\n  'Flutter': 'Cross-Platform Framework'\n};\nprint(map['Dart']); // Output: Language \nmap[\"RoboTech\"] = Best Student Activity;",
            ),
            const SizedBox(height: 16),
            _buildFeatureBadge("Keys must be completely unique"),
            _buildFeatureBadge("Keys map to exact values"),
          ],
        );
    }
  }

  Widget _buildCodeSnippet(String code) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF0F172A),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.white10),
      ),
      child: Text(
        code,
        style: GoogleFonts.firaCode(
          fontSize: 13,
          height: 1.4,
          color: Colors.white70,
        ),
      ),
    );
  }

  Widget _buildFeatureBadge(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(
        children: [
          Icon(
            Icons.check_circle_outline,
            size: 16,
            color: _activeTab == "list"
                ? AppTheme.neonCyan
                : (_activeTab == "set"
                      ? AppTheme.neonPurple
                      : AppTheme.neonOrange),
          ),
          const SizedBox(width: 8),
          Text(
            text,
            style: GoogleFonts.outfit(
              fontSize: 14,
              color: AppTheme.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlayground() {
    if (_activeTab == "list") {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "List Playground",
            style: GoogleFonts.outfit(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          // List input
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _listController,
                  style: GoogleFonts.firaCode(
                    color: AppTheme.textPrimary,
                    fontSize: 14,
                  ),
                  decoration: InputDecoration(
                    isDense: true,
                    hintText: "Type item to add...",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              ElevatedButton(
                onPressed: _addToList,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.neonCyan,
                  foregroundColor: Colors.black,
                ),
                child: const Text("ADD"),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Visualization of List
          Expanded(
            child: ListView.builder(
              itemCount: _listItems.length,
              itemBuilder: (context, index) => Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: AppTheme.neonCyan.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: AppTheme.neonCyan.withValues(alpha: 0.2),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Index [$index]",
                      style: GoogleFonts.firaCode(
                        color: AppTheme.neonCyan,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      _listItems[index],
                      style: GoogleFonts.outfit(
                        color: AppTheme.textPrimary,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      );
    } else if (_activeTab == "set") {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Set Playground",
            style: GoogleFonts.outfit(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          // Set Input
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _setController,
                  style: GoogleFonts.firaCode(
                    color: AppTheme.textPrimary,
                    fontSize: 14,
                  ),
                  decoration: InputDecoration(
                    isDense: true,
                    hintText: "Type unique item...",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              ElevatedButton(
                onPressed: _addToSet,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.neonPurple,
                  foregroundColor: Colors.white,
                ),
                child: const Text("ADD"),
              ),
            ],
          ),
          if (_setError != null) ...[
            const SizedBox(height: 8),
            Text(
              _setError!,
              style: GoogleFonts.outfit(
                color: Colors.redAccent,
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
          const SizedBox(height: 16),
          // Set items grid
          Expanded(
            child: SingleChildScrollView(
              child: Wrap(
                spacing: 12,
                runSpacing: 12,
                children: _setItems
                    .map(
                      (item) => Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.neonPurple.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: AppTheme.neonPurple.withValues(alpha: 0.3),
                          ),
                        ),
                        child: Text(
                          item,
                          style: GoogleFonts.outfit(
                            color: AppTheme.textPrimary,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
          ),
        ],
      );
    } else {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Map Playground",
            style: GoogleFonts.outfit(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          // Map inputs
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _mapKeyController,
                  style: GoogleFonts.firaCode(
                    color: AppTheme.textPrimary,
                    fontSize: 13,
                  ),
                  decoration: InputDecoration(
                    isDense: true,
                    hintText: "Key",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: TextField(
                  controller: _mapValController,
                  style: GoogleFonts.firaCode(
                    color: AppTheme.textPrimary,
                    fontSize: 13,
                  ),
                  decoration: InputDecoration(
                    isDense: true,
                    hintText: "Value",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: _addToMap,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.neonOrange,
                  foregroundColor: Colors.black,
                ),
                child: const Text("PUT"),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Map entries
          Expanded(
            child: ListView.builder(
              itemCount: _mapItems.length,
              itemBuilder: (context, index) {
                final key = _mapItems.keys.elementAt(index);
                final val = _mapItems[key]!;
                return Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: AppTheme.neonOrange.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: AppTheme.neonOrange.withValues(alpha: 0.2),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        key,
                        style: GoogleFonts.firaCode(
                          color: AppTheme.neonOrange,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Icon(
                        Icons.arrow_forward_ios,
                        size: 12,
                        color: AppTheme.textSecondary.withValues(alpha: 0.4),
                      ),
                      Expanded(
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            val,
                            style: GoogleFonts.outfit(
                              color: AppTheme.textPrimary,
                              fontSize: 15,
                            ),
                            overflow: TextOverflow.ellipsis,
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
      );
    }
  }
}
