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

import 'dart:typed_data';
import 'package:signature/signature.dart';

class DrawingWidget extends StatefulWidget {
  const DrawingWidget({
    super.key,
    this.width,
    this.height,
    required this.backgroundColor,
    required this.penColor,
    this.penWidth,
    required this.clearRequest,
    required this.onAnalyse,
    required this.analyseRequest,
  });

  final double? width;
  final double? height;
  final Color backgroundColor;
  final Color penColor;
  final double? penWidth;
  final bool clearRequest;
  final Future Function(FFUploadedFile drawing) onAnalyse;
  final bool analyseRequest;

  @override
  State<DrawingWidget> createState() => _DrawingWidgetState();
}

class _DrawingWidgetState extends State<DrawingWidget> {
  late final SignatureController _controller;

  @override
  void initState() {
    super.initState();
    _controller = SignatureController(
      penStrokeWidth: widget.penWidth ?? 4.0,
      penColor: widget.penColor,
      exportBackgroundColor: widget.backgroundColor,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant DrawingWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.clearRequest && !oldWidget.clearRequest) {
      _controller.clear();
    }
    if (widget.analyseRequest && !oldWidget.analyseRequest) {
      _analyse();
    }
  }

  Future<void> _analyse() async {
    final pngBytes = await _controller.toPngBytes();
    if (pngBytes == null) return;
    if (!mounted) return;
    final uploadedFile = FFUploadedFile(
      name: 'drawing.png',
      bytes: pngBytes,
    );
    widget.onAnalyse(uploadedFile);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.all(Radius.circular(16)),
                child: Signature(
                  controller: _controller,
                  backgroundColor: widget.backgroundColor,
                ),
              ),
              // Border overlay
              Positioned.fill(
                child: IgnorePointer(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.all(Radius.circular(16)),
                      border: Border.all(
                        color: const Color(0xFFE0E3E7),
                        width: 1,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
