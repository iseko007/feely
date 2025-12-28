import '/child/child_nav_bar/child_nav_bar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'child_my_rewards_widget.dart' show ChildMyRewardsWidget;
import 'package:flutter/material.dart';

class ChildMyRewardsModel extends FlutterFlowModel<ChildMyRewardsWidget> {
  ///  Local state fields for this page.

  bool dailyBadges = false;

  bool circleBadges = false;

  bool relationshipsBadges = false;

  bool dayBadges = false;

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
