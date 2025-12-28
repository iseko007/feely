import '/flutter_flow/flutter_flow_util.dart';
import '/parent/parent_nav_bar/parent_nav_bar_widget.dart';
import '/index.dart';
import 'admin_articles_main_page_widget.dart' show AdminArticlesMainPageWidget;
import 'package:flutter/material.dart';

class AdminArticlesMainPageModel
    extends FlutterFlowModel<AdminArticlesMainPageWidget> {
  ///  Local state fields for this page.

  String typeShow = 'parent';

  ///  State fields for stateful widgets in this page.

  // Model for parentNavBar component.
  late ParentNavBarModel parentNavBarModel;

  @override
  void initState(BuildContext context) {
    parentNavBarModel = createModel(context, () => ParentNavBarModel());
  }

  @override
  void dispose() {
    parentNavBarModel.dispose();
  }
}
