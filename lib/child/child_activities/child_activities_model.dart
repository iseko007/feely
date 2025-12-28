import '/child/child_nav_bar/child_nav_bar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'child_activities_widget.dart' show ChildActivitiesWidget;
import 'package:flutter/material.dart';

class ChildActivitiesModel extends FlutterFlowModel<ChildActivitiesWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for childNavBar component.
  late ChildNavBarModel childNavBarModel;

  @override
  void initState(BuildContext context) {
    childNavBarModel = createModel(context, () => ChildNavBarModel());
  }

  @override
  void dispose() {
    childNavBarModel.dispose();
  }
}
