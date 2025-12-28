import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'parent_onboarding_widget.dart' show ParentOnboardingWidget;
import 'package:flutter/material.dart';

class ParentOnboardingModel extends FlutterFlowModel<ParentOnboardingWidget> {
  ///  Local state fields for this page.

  int index = 0;

  ///  State fields for stateful widgets in this page.

  final formKey2 = GlobalKey<FormState>();
  final formKey3 = GlobalKey<FormState>();
  final formKey1 = GlobalKey<FormState>();
  // State field(s) for login_Email widget.
  FocusNode? loginEmailFocusNode1;
  TextEditingController? loginEmailTextController1;
  String? Function(BuildContext, String?)? loginEmailTextController1Validator;
  String? _loginEmailTextController1Validator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Възраст is required';
    }

    return null;
  }

  // State field(s) for DropDown widget.
  String? dropDownValue1;
  FormFieldController<String>? dropDownValueController1;
  // State field(s) for login_Email widget.
  FocusNode? loginEmailFocusNode2;
  TextEditingController? loginEmailTextController2;
  String? Function(BuildContext, String?)? loginEmailTextController2Validator;
  String? _loginEmailTextController2Validator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Град, Страна is required';
    }

    return null;
  }

  // State field(s) for DropDown widget.
  String? dropDownValue2;
  FormFieldController<String>? dropDownValueController2;
  // State field(s) for DropDown widget.
  String? dropDownValue3;
  FormFieldController<String>? dropDownValueController3;
  // Stores action output result for [Validate Form] action in Button widget.
  bool? form1;
  // State field(s) for childhood widget.
  FormFieldController<String>? childhoodValueController;
  // Stores action output result for [Validate Form] action in Button widget.
  bool? form2;
  // State field(s) for DropDown widget.
  String? dropDownValue4;
  FormFieldController<String>? dropDownValueController4;
  // State field(s) for RadioButton widget.
  FormFieldController<String>? radioButtonValueController;
  // State field(s) for DropDown widget.
  String? dropDownValue5;
  FormFieldController<String>? dropDownValueController5;
  // State field(s) for DropDown widget.
  String? dropDownValue6;
  FormFieldController<String>? dropDownValueController6;
  // Stores action output result for [Validate Form] action in Button widget.
  bool? form3;
  // State field(s) for CheckboxGroup widget.
  FormFieldController<List<String>>? checkboxGroupValueController;
  List<String>? get checkboxGroupValues => checkboxGroupValueController?.value;
  set checkboxGroupValues(List<String>? v) =>
      checkboxGroupValueController?.value = v;

  @override
  void initState(BuildContext context) {
    loginEmailTextController1Validator = _loginEmailTextController1Validator;
    loginEmailTextController2Validator = _loginEmailTextController2Validator;
  }

  @override
  void dispose() {
    loginEmailFocusNode1?.dispose();
    loginEmailTextController1?.dispose();

    loginEmailFocusNode2?.dispose();
    loginEmailTextController2?.dispose();
  }

  /// Additional helper methods.
  String? get childhoodValue => childhoodValueController?.value;
  String? get radioButtonValue => radioButtonValueController?.value;
}
