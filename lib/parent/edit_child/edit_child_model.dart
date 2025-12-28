import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'edit_child_widget.dart' show EditChildWidget;
import 'package:flutter/material.dart';

class EditChildModel extends FlutterFlowModel<EditChildWidget> {
  ///  Local state fields for this component.

  String? chosenAvatar;

  ///  State fields for stateful widgets in this component.

  // State field(s) for childNickname widget.
  FocusNode? childNicknameFocusNode;
  TextEditingController? childNicknameTextController;
  String? Function(BuildContext, String?)? childNicknameTextControllerValidator;
  // State field(s) for DropDown widget.
  int? dropDownValue;
  FormFieldController<int>? dropDownValueController;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    childNicknameFocusNode?.dispose();
    childNicknameTextController?.dispose();
  }
}
