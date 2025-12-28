import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'child_entry_component_widget.dart' show ChildEntryComponentWidget;
import 'package:flutter/material.dart';

class ChildEntryComponentModel
    extends FlutterFlowModel<ChildEntryComponentWidget> {
  ///  Local state fields for this component.

  String? chosenAvatar;

  ///  State fields for stateful widgets in this component.

  // State field(s) for childNickname widget.
  FocusNode? childNicknameFocusNode;
  TextEditingController? childNicknameTextController;
  String? Function(BuildContext, String?)? childNicknameTextControllerValidator;
  // State field(s) for DropDown widget.
  String? dropDownValue1;
  FormFieldController<String>? dropDownValueController1;
  // State field(s) for DropDown widget.
  int? dropDownValue2;
  FormFieldController<int>? dropDownValueController2;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    childNicknameFocusNode?.dispose();
    childNicknameTextController?.dispose();
  }
}
