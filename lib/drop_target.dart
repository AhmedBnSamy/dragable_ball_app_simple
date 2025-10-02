import 'package:flutter/material.dart';

// Separate widget for the drop target container
// This is stateless; state is managed by the parent
class DropTarget extends StatelessWidget {
  final Color color;
  final bool isDropped;
  final void Function(Color) onDrop;

  const DropTarget({
    super.key,
    required this.color,
    required this.isDropped,
    required this.onDrop,
  });

  @override
  Widget build(BuildContext context) {
    return DragTarget<Color>(
      // Builder for dynamic styling based on hover state
      builder: (context, candidates, rejected) {
        // Check if something is hovering
        bool hovering = candidates.isNotEmpty;
        Color? candidateColor =
        hovering ? candidates.first as Color : null;
        // Determine if we would accept this drop
        bool willAccept = candidateColor != null &&
            candidateColor == color &&
            !isDropped;
        // Set border color: green for match, red for mismatch
        Border? border;
        if (hovering) {
          border = Border.all(
            color: willAccept ? Colors.green : Colors.red,
            width: 3,
          );
        }

        return Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: color.withOpacity(0.5),
            border: border,
            borderRadius: BorderRadius.circular(8), // Slight rounding for UI
          ),
          // Show check mark if successfully dropped
          child: Center(
            child: isDropped
                ? const Icon(Icons.check, color: Colors.green, size: 40)
                : null,
          ),
        );
      },
      // Check if we should accept the drop (matching color and not already dropped)
      onWillAccept: (data) => data == color && !isDropped,
      // Handle successful drop by calling the callback
      onAccept: onDrop,
    );
  }
}