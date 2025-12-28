import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _code = prefs.getString('ff_code') ?? _code;
    });
    _safeInit(() {
      _ref = prefs.getString('ff_ref') ?? _ref;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  double _safeBottom = 0.0;
  double get safeBottom => _safeBottom;
  set safeBottom(double value) {
    _safeBottom = value;
  }

  String _code = '';
  String get code => _code;
  set code(String value) {
    _code = value;
    prefs.setString('ff_code', value);
  }

  String _ref = '';
  String get ref => _ref;
  set ref(String value) {
    _ref = value;
    prefs.setString('ff_ref', value);
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
