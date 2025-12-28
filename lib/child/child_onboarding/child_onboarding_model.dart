import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'child_onboarding_widget.dart' show ChildOnboardingWidget;
import 'package:flutter/material.dart';

class ChildOnboardingModel extends FlutterFlowModel<ChildOnboardingWidget> {
  ///  Local state fields for this page.

  int index = 0;

  String? chosenAvatar;

  int selected = 1;

  ///  State fields for stateful widgets in this page.

  // State field(s) for textfield widget.
  FocusNode? textfieldFocusNode;
  TextEditingController? textfieldTextController;
  String? Function(BuildContext, String?)? textfieldTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textfieldFocusNode?.dispose();
    textfieldTextController?.dispose();
  }
}
