import '/flutter_flow/flutter_flow_util.dart';
import '/parent/circle_and_day_checkins_component/circle_and_day_checkins_component_widget.dart';
import '/parent/daily_checkins_component/daily_checkins_component_widget.dart';
import '/parent/parent_nav_bar/parent_nav_bar_widget.dart';
import 'parent_dashboard_widget.dart' show ParentDashboardWidget;
import 'package:flutter/material.dart';

class ParentDashboardModel extends FlutterFlowModel<ParentDashboardWidget> {
  ///  Local state fields for this page.

  int view = 0;

  List<String> types = ['circle', 'day'];
  void addToTypes(String item) => types.add(item);
  void removeFromTypes(String item) => types.remove(item);
  void removeAtIndexFromTypes(int index) => types.removeAt(index);
  void insertAtIndexInTypes(int index, String item) =>
      types.insert(index, item);
  void updateTypesAtIndex(int index, Function(String) updateFn) =>
      types[index] = updateFn(types[index]);

  ///  State fields for stateful widgets in this page.

  // State field(s) for PageView widget.
  PageController? pageViewController1;

  int get pageViewCurrentIndex1 => pageViewController1 != null &&
          pageViewController1!.hasClients &&
          pageViewController1!.page != null
      ? pageViewController1!.page!.round()
      : 0;
  // State field(s) for PageView widget.
  PageController? pageViewController2;

  int get pageViewCurrentIndex2 => pageViewController2 != null &&
          pageViewController2!.hasClients &&
          pageViewController2!.page != null
      ? pageViewController2!.page!.round()
      : 0;
  // State field(s) for PageView widget.
  PageController? pageViewController3;

  int get pageViewCurrentIndex3 => pageViewController3 != null &&
          pageViewController3!.hasClients &&
          pageViewController3!.page != null
      ? pageViewController3!.page!.round()
      : 0;
  // Model for dailyCheckinsComponent component.
  late DailyCheckinsComponentModel dailyCheckinsComponentModel;
  // Model for circleAndDayCheckinsComponent component.
  late CircleAndDayCheckinsComponentModel circleAndDayCheckinsComponentModel;
  // Model for parentNavBar component.
  late ParentNavBarModel parentNavBarModel;

  @override
  void initState(BuildContext context) {
    dailyCheckinsComponentModel =
        createModel(context, () => DailyCheckinsComponentModel());
    circleAndDayCheckinsComponentModel =
        createModel(context, () => CircleAndDayCheckinsComponentModel());
    parentNavBarModel = createModel(context, () => ParentNavBarModel());
  }

  @override
  void dispose() {
    dailyCheckinsComponentModel.dispose();
    circleAndDayCheckinsComponentModel.dispose();
    parentNavBarModel.dispose();
  }
}
