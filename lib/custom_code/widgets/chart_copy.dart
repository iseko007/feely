// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

class ChartCopy extends StatefulWidget {
  const ChartCopy({
    super.key,
    this.width,
    this.height,
    this.dataPoints,
    this.barColor,
    this.lineColor,
    this.backgroundColor,
    this.gridColor,
    this.textColor,
    this.showGrid = false,
    this.showLabels = true,
    this.title,
  });

  final double? width;
  final double? height;
  final List<DataPointsStruct>? dataPoints;
  final Color? barColor;
  final Color? lineColor;
  final Color? backgroundColor;
  final Color? gridColor;
  final Color? textColor;
  final bool showGrid;
  final bool showLabels;
  final String? title;

  @override
  State<ChartCopy> createState() => _ChartCopyState();
}

class _ChartCopyState extends State<ChartCopy> {
  int? hoveredIndex;
  OverlayEntry? tooltipOverlay;

  List<DataPointsStruct> get _sortedData {
    final pts = widget.dataPoints ?? [];
    final copy = List.of(pts);
    copy.sort((a, b) => a.date!.compareTo(b.date!));
    return copy;
  }

  void _showTooltip(BuildContext context, int index, GlobalKey barKey) {
    _hideTooltip();

    final data = _sortedData[index];
    final value = data.value;
    final label = data.label ?? '';
    final theme = FlutterFlowTheme.of(context);
    final barClr = widget.barColor ?? theme.primary;

    final valStr =
        (value % 1 == 0) ? value.toStringAsFixed(0) : value.toStringAsFixed(1);

    final RenderBox? barRenderBox =
        barKey.currentContext?.findRenderObject() as RenderBox?;
    if (barRenderBox == null) return;

    final barPosition = barRenderBox.localToGlobal(Offset.zero);
    final barSize = barRenderBox.size;
    final screenSize = MediaQuery.of(context).size;

    // Estimate tooltip width more generously to handle longer text
    final estimatedTooltipWidth =
        120.0; // Increased from 80 to handle longer text

    // Calculate initial position (centered on bar)
    final idealLeft =
        barPosition.dx + (barSize.width / 2) - (estimatedTooltipWidth / 2);
    final tooltipTop = barPosition.dy - 70;

    // Smart positioning to prevent overflow
    double finalLeft;
    if (idealLeft < 8) {
      // Too far left - position at left edge with margin
      finalLeft = 8.0;
    } else if (idealLeft + estimatedTooltipWidth > screenSize.width - 8) {
      // Too far right - position at right edge with margin
      finalLeft = screenSize.width - estimatedTooltipWidth - 8;
    } else {
      // Fits fine - use centered position
      finalLeft = idealLeft;
    }

    final finalTop = tooltipTop.clamp(50.0, screenSize.height - 100);

    tooltipOverlay = OverlayEntry(
      builder: (context) => Positioned(
        left: finalLeft,
        top: finalTop,
        child: Material(
          color: Colors.transparent,
          child: Container(
            constraints: BoxConstraints(
              maxWidth: estimatedTooltipWidth,
              minWidth: 80,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: barClr, width: 0.5),
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    color: Color(0xFF333333),
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                  textAlign: TextAlign.center,
                ),
                Text(
                  'Настроение: $valStr',
                  style: const TextStyle(
                    color: Color(0xFF333333),
                    fontWeight: FontWeight.w500,
                    fontSize: 12,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
    Overlay.of(context).insert(tooltipOverlay!);
  }

  void _hideTooltip() {
    tooltipOverlay?.remove();
    tooltipOverlay = null;
  }

  @override
  void dispose() {
    _hideTooltip();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);
    final barClr = widget.barColor ?? theme.primary;
    final lineClr = widget.lineColor ?? theme.primary;
    final bg = widget.backgroundColor ?? theme.secondaryBackground;
    final textClr = widget.textColor ?? theme.secondaryText;

    if (_sortedData.isEmpty) {
      return Container(
        width: widget.width,
        height: widget.height,
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Center(child: Text('No data')),
      );
    }

    return Container(
      width: widget.width,
      height: widget.height,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          if (widget.title != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 4, 8, 8),
              child: Text(widget.title!, style: theme.titleMedium),
            ),

          // Chart area with TRUE connected L-shaped axis
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 8, 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  // Y-axis labels
                  if (widget.showLabels)
                    SizedBox(
                      width: 20,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          for (int i = 7; i >= 1; i--)
                            Expanded(
                              child: Center(
                                child: Text(
                                  i.toString(),
                                  style: TextStyle(
                                    color: textClr,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),

                  const SizedBox(width: 4),

                  // Chart with connected L-shaped border - FIXED POSITIONING
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border(
                          left: BorderSide(color: lineClr, width: 2),
                          bottom: BorderSide(color: lineClr, width: 2),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.only(left: 4),
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            final chartHeight =
                                constraints.maxHeight; // Full height now
                            return Column(
                              children: [
                                // Bars area - takes full height
                                Expanded(
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      for (int i = 0;
                                          i < _sortedData.length;
                                          i++) ...[
                                        Expanded(
                                          child: Builder(
                                            builder: (context) {
                                              final dataPoint = _sortedData[i];
                                              final value = dataPoint.value;
                                              final barKey = GlobalKey();

                                              final barHeight = value > 0
                                                  ? ((value - 0.8) /
                                                          (7.2 - 0.8)) *
                                                      chartHeight
                                                  : 0.0;

                                              return GestureDetector(
                                                onLongPressStart: (details) {
                                                  if (value > 0) {
                                                    _showTooltip(
                                                        context, i, barKey);
                                                  }
                                                },
                                                onLongPressEnd: (details) =>
                                                    _hideTooltip(),
                                                onLongPressCancel: () =>
                                                    _hideTooltip(),
                                                child: MouseRegion(
                                                  onEnter: (_) => setState(
                                                      () => hoveredIndex = i),
                                                  onExit: (_) {
                                                    setState(() =>
                                                        hoveredIndex = null);
                                                    _hideTooltip();
                                                  },
                                                  child: Container(
                                                    key: barKey,
                                                    height: barHeight,
                                                    decoration: BoxDecoration(
                                                      color: value > 0
                                                          ? barClr
                                                          : Colors.transparent,
                                                      borderRadius:
                                                          const BorderRadius
                                                              .only(
                                                        topLeft:
                                                            Radius.circular(6),
                                                        topRight:
                                                            Radius.circular(6),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              );
                                            },
                                          ),
                                        ),
                                        if (i < _sortedData.length - 1)
                                          const SizedBox(width: 6),
                                      ],
                                    ],
                                  ),
                                ),
                                // No bottom space - bars touch the x-axis border directly
                              ],
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // X-axis labels
          if (widget.showLabels)
            Padding(
              padding: const EdgeInsets.fromLTRB(36, 0, 8, 4),
              child: Row(
                children: [
                  for (int i = 0; i < _sortedData.length; i++) ...[
                    Expanded(
                      child: Builder(
                        builder: (context) {
                          final label = _sortedData[i].label ?? '';
                          final parts =
                              label.split('-').map((s) => s.trim()).toList();

                          // If label contains a dash, show as two lines
                          if (parts.length == 2) {
                            return SizedBox(
                              height: 36,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    parts[0],
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: textClr,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12,
                                      height: 1.1,
                                    ),
                                  ),
                                  Text(
                                    parts[1],
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: textClr,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12,
                                      height: 1.1,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }

                          // Otherwise, show as single line (for daily/monthly)
                          return Text(
                            label,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: textClr,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          );
                        },
                      ),
                    ),
                    if (i < _sortedData.length - 1) const SizedBox(width: 6),
                  ],
                ],
              ),
            ),
        ],
      ),
    );
  }
}
