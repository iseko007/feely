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

import '/flutter_flow/custom_functions.dart';

// BEGIN ACTION CODE
Future<void> handleQrDeepLinkSimple(
  BuildContext context,
  String scannedUrl,
) async {
  final raw = scannedUrl.trim();
  if (raw.isEmpty) return;

  Uri? uri = Uri.tryParse(raw);
  uri ??= Uri.tryParse(Uri.decodeFull(raw));
  if (uri == null) return;

  final ref = uri.queryParameters['ref'];
  final code = uri.queryParameters['code'];
  if (ref == null || ref.isEmpty || code == null || code.isEmpty) return;

  context.pushNamed(
    'childRouter', // make sure this route exists in FF
    queryParameters: {'ref': ref, 'code': code},
  );
}
// END ACTION CODE
