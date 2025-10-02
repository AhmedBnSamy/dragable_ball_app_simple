import 'package:flutter/material.dart';

// Separate widget for the draggable ball
// This is stateful to handle the shake animation on rejection
class DraggableBall extends StatefulWidget {
  final Color color;

  const DraggableBall({super.key, required this.color});

  @override
  State<DraggableBall> createState() => _DraggableBallState();
}

class _DraggableBallState extends State<DraggableBall>
    with SingleTickerProviderStateMixin {
  // Animation controller for shake effect
  late AnimationController _controller;
  // Animation sequence for horizontal shake
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    // Define shake animation: left-right movements
    _animation = TweenSequence<double>([
      TweenSequenceItem(tween: Tween<double>(begin: 0, end: -5), weight: 25),
      TweenSequenceItem(tween: Tween<double>(begin: -5, end: 5), weight: 25),
      TweenSequenceItem(tween: Tween<double>(begin: 5, end: -5), weight: 25),
      TweenSequenceItem(tween: Tween<double>(begin: -5, end: 0), weight: 25),
    ]).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // Helper to build the ball widget
  Widget _buildBall() {
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        color: widget.color,
        shape: BoxShape.circle,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Wrap the Draggable in AnimatedBuilder to apply shake transform
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(_animation.value, 0),
          child: child,
        );
      },
      child: Draggable<Color>(
        // Data carried by the draggable (the color)
        data: widget.color,
        // Visual feedback during drag (semi-transparent ball)
        feedback: Opacity(
          opacity: 0.7,
          child: _buildBall(),
        ),
        // Placeholder while dragging (faded ball)
        childWhenDragging: Opacity(
          opacity: 0.3,
          child: _buildBall(),
        ),
        // Trigger shake animation if drag is canceled (e.g., incorrect drop or drop outside)
        onDraggableCanceled: (velocity, offset) {
          _controller.forward(from: 0);
        },
        child: _buildBall(),
      ),
    );
  }
}