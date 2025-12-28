// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

Future<double> getBottomIndent(BuildContext context) async {
  final mq = MediaQuery.of(context);

  final isKeyboardVisible = mq.viewInsets.bottom > 0.0;
  // `padding` = safe area excluding keyboard.
  final safeInset = mq.padding.bottom;

  // If keyboard is up, don't trust the value — just reuse whatever we had.
  if (isKeyboardVisible) {
    return FFAppState().safeBottom;
  }

  // Keyboard is NOT visible → this is a good moment to (re)measure.
  if (FFAppState().safeBottom != safeInset) {
    FFAppState().update(() {
      FFAppState().safeBottom = safeInset;
    });
  }

  return safeInset;
}
