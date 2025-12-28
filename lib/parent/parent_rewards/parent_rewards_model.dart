import '/flutter_flow/flutter_flow_util.dart';
import '/parent/parent_nav_bar/parent_nav_bar_widget.dart';
import '/index.dart';
import 'parent_rewards_widget.dart' show ParentRewardsWidget;
import 'package:flutter/material.dart';

class ParentRewardsModel extends FlutterFlowModel<ParentRewardsWidget> {
  ///  Local state fields for this page.

  DocumentReference? chosenChild;

  bool tipsToggle = false;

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
