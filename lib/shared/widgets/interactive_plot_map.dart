import 'package:flutter/material.dart';
import '../../data/models/plot.dart';

class InteractivePlotMap extends StatefulWidget {
  final List<Plot> plots;
  final String? selectedPlotId;
  final ValueChanged<Plot> onPlotSelected;
  final bool isEditable;
  final Widget Function(BuildContext context, Plot plot, bool isSelected) plotBuilder;
  final void Function(String plotId, Offset position)? onPlotPositionChanged;
  final Size nodeSize;
  final double gridStep;
  final TransformationController? transformationController;

  const InteractivePlotMap({
    super.key,
    required this.plots,
    this.selectedPlotId,
    required this.onPlotSelected,
    this.isEditable = false,
    required this.plotBuilder,
    this.onPlotPositionChanged,
    required this.nodeSize,
    required this.gridStep,
    this.transformationController,
  });

  @override
  State<InteractivePlotMap> createState() => _InteractivePlotMapState();
}

class _InteractivePlotMapState extends State<InteractivePlotMap> {
  final Map<String, Offset> _localPlotPositions = {};

  @override
  Widget build(BuildContext context) {
    return InteractiveViewer(
      transformationController: widget.transformationController,
      constrained: false,
      boundaryMargin: const EdgeInsets.all(800),
      minScale: 0.1,
      maxScale: 4.0,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          const SizedBox(width: 4000, height: 4000),
          // Plots
          ...widget.plots.asMap().entries.map((entry) {
            final index = entry.key;
            final plot = entry.value;
            final isSelected = widget.selectedPlotId == plot.id;
            final plotId = plot.id;

            // Calculate position
            double x = _localPlotPositions[plotId]?.dx ??
                plot.positionX ??
                ((index % 4) * widget.gridStep);
            double y = _localPlotPositions[plotId]?.dy ??
                plot.positionY ??
                ((index ~/ 4) * widget.gridStep);

            return Positioned(
              left: x,
              top: y,
              child: GestureDetector(
                onTap: () => widget.onPlotSelected(plot),
                onPanUpdate: widget.isEditable
                    ? (details) {
                        setState(() {
                          _localPlotPositions[plotId] = Offset(
                            x + details.delta.dx,
                            y + details.delta.dy,
                          );
                        });
                      }
                    : null,
                onPanEnd: widget.isEditable
                    ? (details) {
                        // Snap to grid
                        final halfGrid = widget.gridStep / 2;
                        final snappedX = ((x + halfGrid) ~/ widget.gridStep) * widget.gridStep;
                        final snappedY = ((y + halfGrid) ~/ widget.gridStep) * widget.gridStep;
                        
                        setState(() {
                          _localPlotPositions[plotId] = Offset(snappedX, snappedY);
                        });
                        
                        widget.onPlotPositionChanged?.call(
                          plotId,
                          Offset(snappedX, snappedY),
                        );
                      }
                    : null,
                child: SizedBox.fromSize(
                  size: widget.nodeSize,
                  child: widget.plotBuilder(context, plot, isSelected),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
