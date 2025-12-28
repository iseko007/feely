import '/child/child_nav_bar/child_nav_bar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'child_profile_widget.dart' show ChildProfileWidget;
import 'package:flutter/material.dart';

class ChildProfileModel extends FlutterFlowModel<ChildProfileWidget> {
  ///  Local state fields for this page.

  String? chosenAvatar;

  int selectedColor = 1;

  bool editNick = false;

  ///  State fields for stateful widgets in this page.

  // State field(s) for textfield widget.
  FocusNode? textfieldFocusNode;
  TextEditingController? textfieldTextController;
  String? Function(BuildContext, String?)? textfieldTextControllerValidator;
  // Model for childNavBar component.
  late ChildNavBarModel childNavBarModel;

  @override
  void initState(BuildContext context) {
    childNavBarModel = createModel(context, () => ChildNavBarModel());
  }

  @override
  void dispose() {
    textfieldFocusNode?.dispose();
    textfieldTextController?.dispose();

    childNavBarModel.dispose();
  }
}
