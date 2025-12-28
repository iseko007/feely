import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/parent/feely_links_component/feely_links_component_widget.dart';
import '/parent/parent_nav_bar/parent_nav_bar_widget.dart';
import '/index.dart';
import 'parent_profile_widget.dart' show ParentProfileWidget;
import 'package:flutter/material.dart';

class ParentProfileModel extends FlutterFlowModel<ParentProfileWidget> {
  ///  Local state fields for this page.

  int view = 0;

  ///  State fields for stateful widgets in this page.

  // State field(s) for SwitchReminders widget.
  bool? switchRemindersValue;
  // State field(s) for DropDown widget.
  String? dropDownValue1;
  FormFieldController<String>? dropDownValueController1;
  // State field(s) for DropDown widget.
  String? dropDownValue2;
  FormFieldController<String>? dropDownValueController2;
  // State field(s) for DropDown widget.
  String? dropDownValue3;
  FormFieldController<String>? dropDownValueController3;
  // State field(s) for parentSwitch widget.
  bool? parentSwitchValue;
  // State field(s) for Switch widget.
  bool? switchValue1;
  // State field(s) for Switch widget.
  bool? switchValue2;
  // Model for feelyLinksComponent component.
  late FeelyLinksComponentModel feelyLinksComponentModel;
  // State field(s) for passwordChange widget.
  FocusNode? passwordChangeFocusNode;
  TextEditingController? passwordChangeTextController;
  late bool passwordChangeVisibility;
  String? Function(BuildContext, String?)?
      passwordChangeTextControllerValidator;
  // State field(s) for passwordChangeConfirm widget.
  FocusNode? passwordChangeConfirmFocusNode;
  TextEditingController? passwordChangeConfirmTextController;
  late bool passwordChangeConfirmVisibility;
  String? Function(BuildContext, String?)?
      passwordChangeConfirmTextControllerValidator;
  // Model for parentNavBar component.
  late ParentNavBarModel parentNavBarModel;

  @override
  void initState(BuildContext context) {
    feelyLinksComponentModel =
        createModel(context, () => FeelyLinksComponentModel());
    passwordChangeVisibility = false;
    passwordChangeConfirmVisibility = false;
    parentNavBarModel = createModel(context, () => ParentNavBarModel());
  }

  @override
  void dispose() {
    feelyLinksComponentModel.dispose();
    passwordChangeFocusNode?.dispose();
    passwordChangeTextController?.dispose();

    passwordChangeConfirmFocusNode?.dispose();
    passwordChangeConfirmTextController?.dispose();

    parentNavBarModel.dispose();
  }
}
