import 'package:flutter/material.dart';
import 'draggable_ball.dart';
import 'drop_target.dart';

// Main screen widget that manages the state of dropped balls
class DragDropScreen extends StatefulWidget {
  const DragDropScreen({super.key});

  @override
  State<DragDropScreen> createState() => _DragDropScreenState();
}

class _DragDropScreenState extends State<DragDropScreen> {
  // List of colors for balls and targets
  final List<Color> _colors = [Colors.red, Colors.green, Colors.blue];

  // Map to track which colors have been successfully dropped
  late Map<Color, bool> _dropped;

  @override
  void initState() {
    super.initState();
    _dropped = {for (var color in _colors) color: false};
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Interactive Drag Drop'),
      ),
      body: Column(
        children: [
          // Upper section for draggable balls
          Expanded(
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: _colors
                    .where((color) => !_dropped[color]!)
                    .map((color) => DraggableBall(color: color))
                    .toList(),
              ),
            ),
          ),
          // Bottom section for drop targets
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: _colors
                .map((color) => DropTarget(
              color: color,
              isDropped: _dropped[color]!,
              onDrop: (droppedColor) {
                setState(() {
                  _dropped[droppedColor] = true;
                });
                // Show success feedback via SnackBar
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Success!')),
                );
              },
            ))
                .toList(),
          ),
          const SizedBox(height: 150), // Bottom padding
        ],
      ),
    );
  }
}