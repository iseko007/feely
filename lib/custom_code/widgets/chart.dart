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

import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import 'dart:math' as math;

class Chart extends StatefulWidget {
  const Chart({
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
  State<Chart> createState() => _ChartState();
}

class _ChartState extends State<Chart> {
  List<DataPointsStruct> get _sortedData {
    final pts = widget.dataPoints ?? [];
    final copy = List.of(pts);
    copy.sort((a, b) => a.date!.compareTo(b.date!));
    return copy;
  }

  double get _minY => 0.8;
  double get _maxY => 7.2;

  // Dynamic bar width based on total label positions (including empty ones)
  double get _expandedBarWidth {
    final totalDataPoints =
        _sortedData.length; // Use total data points, not just non-empty labels
    final positions = math.max(1, totalDataPoints);
    final availableWidth = (widget.width ?? 300) - 40; // Account for padding
    final totalSpacing = (positions - 1) * 4; // 4px spacing between positions
    final barWidth = (availableWidth - totalSpacing) / positions;
    return math.max(8, math.min(60, barWidth)); // Between 8-60px
  }

  // Minimal consistent spacing between bars
  double get _expandedGroupsSpace {
    return 4; // Small consistent spacing for all views
  }

  List<BarChartGroupData> _makeBarGroups(Color barColor) {
    final sorted = _sortedData;
    return sorted.asMap().entries.map((entry) {
      final idx = entry.key;
      final val = entry.value.value.toDouble();
      final missing = val == 0;
      return BarChartGroupData(
        x: idx,
        barRods: [
          BarChartRodData(
            toY: val,
            width: _expandedBarWidth,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(6),
              topRight: Radius.circular(6),
            ),
            color: missing ? Colors.transparent : barColor,
          ),
        ],
      );
    }).toList();
  }

  /// Y-axis labels with equal spacing that stay within bounds
  Widget _leftTitleWidgets(double value, TitleMeta meta) {
    if (!widget.showLabels) return const SizedBox.shrink();
    final iv = value.toInt();
    if ((value - iv).abs() > 0.001 || iv < 1 || iv > 7) {
      return const SizedBox.shrink();
    }

    Widget txt = Text(
      iv.toString(),
      style: TextStyle(
        color: widget.textColor,
        fontWeight: FontWeight.bold,
        fontSize: 12,
      ),
    );

    // Center align all labels and use a smaller reserved size to prevent overflow
    return SideTitleWidget(
      axisSide: meta.axisSide,
      child: txt,
    );
  }

  Widget _bottomTitleWidgets(double value, TitleMeta meta) {
    if (!widget.showLabels) return const SizedBox.shrink();
    final iv = value.toInt();
    final sorted = _sortedData;
    if (iv < 0 || iv >= sorted.length) return const SizedBox.shrink();
    // Use the precomputed label (e.g. "Mon", "Tue", etc.)
    final label = sorted[iv].label ?? '';
    return SideTitleWidget(
      axisSide: meta.axisSide,
      child: Text(
        label,
        style: TextStyle(
          color: widget.textColor,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);
    final barClr = widget.barColor ?? theme.primary;
    final lineClr = widget.lineColor ?? theme.primary;
    final bg = widget.backgroundColor ?? theme.secondaryBackground;
    final gridC = widget.gridColor ?? theme.secondaryText.withAlpha(60);
    final textC = widget.textColor ?? theme.secondaryText;
    final bars = _makeBarGroups(barClr);

    return Container(
      width: widget.width,
      height: widget.height,
      // Reduced outer padding from 8 to 4
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Stack(children: [
        Padding(
          // Fine-tuned inner padding - back to original
          padding: const EdgeInsets.fromLTRB(4, 56, 8, 12),
          child: BarChart(
            BarChartData(
              alignment: BarChartAlignment.spaceAround,
              groupsSpace: _expandedGroupsSpace,
              barGroups: bars,
              minY: _minY,
              maxY: _maxY,
              gridData: FlGridData(
                show: widget.showGrid,
                drawVerticalLine: false,
                horizontalInterval: 1,
                getDrawingHorizontalLine: (_) => FlLine(
                  color: gridC,
                  strokeWidth: 1,
                  dashArray: [5, 5],
                ),
              ),
              titlesData: FlTitlesData(
                leftTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: widget.showLabels,
                    interval: 1,
                    // Increased reserved space for y-axis gap
                    reservedSize: 26,
                    getTitlesWidget: _leftTitleWidgets,
                  ),
                ),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: widget.showLabels,
                    interval: 1,
                    // Restored reserved space for bottom axis to prevent label cutoff
                    reservedSize: 20,
                    getTitlesWidget: _bottomTitleWidgets,
                  ),
                ),
                topTitles:
                    const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                rightTitles:
                    const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              ),
              borderData: FlBorderData(
                show: true,
                border: Border(
                  left: BorderSide(color: lineClr, width: 2),
                  bottom: BorderSide(color: lineClr, width: 2),
                  top: BorderSide(color: Colors.transparent),
                  right: BorderSide(color: Colors.transparent),
                ),
              ),
              barTouchData: BarTouchData(
                enabled: true,
                touchTooltipData: BarTouchTooltipData(
                  tooltipBgColor: Colors.white,
                  tooltipBorder: BorderSide(color: barClr, width: 0.5),
                  tooltipRoundedRadius: 8,
                  tooltipPadding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                  fitInsideHorizontally: true,
                  fitInsideVertically: true,
                  getTooltipItem: (group, _, rod, __) {
                    final y = rod.toY;
                    final valStr = (y % 1 == 0)
                        ? y.toStringAsFixed(0) // whole number → "3"
                        : y.toStringAsFixed(1); // fractional → "3.5"
                    // Grab the precomputed label (e.g. "Mon", "Tue", or your monthly label)
                    final label = _sortedData[group.x.toInt()].label ?? '';
                    return BarTooltipItem(
                      '',
                      const TextStyle(), // This won't be used since we're using children
                      children: [
                        TextSpan(
                          text: '$label\n',
                          style: const TextStyle(
                            color: Color(0xFF333333),
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                        TextSpan(
                          text: 'Mood: $valStr',
                          style: const TextStyle(
                            color: Color(0xFF333333),
                            fontWeight: FontWeight.w500,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ),
        if (widget.title != null)
          Positioned(
            top: 8,
            left: 16,
            child: Text(widget.title!, style: theme.titleMedium),
          ),
      ]),
    );
  }
}
