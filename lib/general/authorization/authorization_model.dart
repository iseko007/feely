import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'authorization_widget.dart' show AuthorizationWidget;
import 'package:flutter/material.dart';

class AuthorizationModel extends FlutterFlowModel<AuthorizationWidget> {
  ///  Local state fields for this page.

  bool? isLogin;

  ///  State fields for stateful widgets in this page.

  // State field(s) for create_Email widget.
  FocusNode? createEmailFocusNode;
  TextEditingController? createEmailTextController;
  String? Function(BuildContext, String?)? createEmailTextControllerValidator;
  // State field(s) for create_Pass widget.
  FocusNode? createPassFocusNode;
  TextEditingController? createPassTextController;
  late bool createPassVisibility;
  String? Function(BuildContext, String?)? createPassTextControllerValidator;
  // State field(s) for create_PassConfirm widget.
  FocusNode? createPassConfirmFocusNode;
  TextEditingController? createPassConfirmTextController;
  late bool createPassConfirmVisibility;
  String? Function(BuildContext, String?)?
      createPassConfirmTextControllerValidator;
  // State field(s) for Checkbox widget.
  bool? checkboxValue;
  // State field(s) for login_Email widget.
  FocusNode? loginEmailFocusNode;
  TextEditingController? loginEmailTextController;
  String? Function(BuildContext, String?)? loginEmailTextControllerValidator;
  // State field(s) for login_Pass widget.
  FocusNode? loginPassFocusNode;
  TextEditingController? loginPassTextController;
  late bool loginPassVisibility;
  String? Function(BuildContext, String?)? loginPassTextControllerValidator;

  @override
  void initState(BuildContext context) {
    createPassVisibility = false;
    createPassConfirmVisibility = false;
    loginPassVisibility = false;
  }

  @override
  void dispose() {
    createEmailFocusNode?.dispose();
    createEmailTextController?.dispose();

    createPassFocusNode?.dispose();
    createPassTextController?.dispose();

    createPassConfirmFocusNode?.dispose();
    createPassConfirmTextController?.dispose();

    loginEmailFocusNode?.dispose();
    loginEmailTextController?.dispose();

    loginPassFocusNode?.dispose();
    loginPassTextController?.dispose();
  }
}
