import '/child/child_mood_calendar_emojis/child_mood_calendar_emojis_widget.dart';
import '/child/child_nav_bar/child_nav_bar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/general/empty_list_component/empty_list_component_widget.dart';
import '/index.dart';
import 'child_home_widget.dart' show ChildHomeWidget;
import 'package:flutter/material.dart';

class ChildHomeModel extends FlutterFlowModel<ChildHomeWidget> {
  ///  State fields for stateful widgets in this page.

  // Models for childMoodCalendarEmojis dynamic component.
  late FlutterFlowDynamicModels<ChildMoodCalendarEmojisModel>
      childMoodCalendarEmojisModels;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  int? queryMoodCount;
  // Model for emptyListComponent component.
  late EmptyListComponentModel emptyListComponentModel;
  // Model for childNavBar component.
  late ChildNavBarModel childNavBarModel;

  @override
  void initState(BuildContext context) {
    childMoodCalendarEmojisModels =
        FlutterFlowDynamicModels(() => ChildMoodCalendarEmojisModel());
    emptyListComponentModel =
        createModel(context, () => EmptyListComponentModel());
    childNavBarModel = createModel(context, () => ChildNavBarModel());
  }

  @override
  void dispose() {
    childMoodCalendarEmojisModels.dispose();
    emptyListComponentModel.dispose();
    childNavBarModel.dispose();
  }
}
