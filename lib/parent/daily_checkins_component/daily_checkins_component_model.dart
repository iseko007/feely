import '/flutter_flow/flutter_flow_util.dart';
import '/parent/daily_checkins_mood_container_component/daily_checkins_mood_container_component_widget.dart';
import 'daily_checkins_component_widget.dart' show DailyCheckinsComponentWidget;
import 'package:flutter/material.dart';

class DailyCheckinsComponentModel
    extends FlutterFlowModel<DailyCheckinsComponentWidget> {
  ///  Local state fields for this component.

  DateTime? date;

  ///  State fields for stateful widgets in this component.

  DateTime? datePicked;
  // Model for dailyCheckinsMoodContainerComponent component.
  late DailyCheckinsMoodContainerComponentModel
      dailyCheckinsMoodContainerComponentModel1;
  // Model for dailyCheckinsMoodContainerComponent component.
  late DailyCheckinsMoodContainerComponentModel
      dailyCheckinsMoodContainerComponentModel2;
  // Model for dailyCheckinsMoodContainerComponent component.
  late DailyCheckinsMoodContainerComponentModel
      dailyCheckinsMoodContainerComponentModel3;

  @override
  void initState(BuildContext context) {
    dailyCheckinsMoodContainerComponentModel1 =
        createModel(context, () => DailyCheckinsMoodContainerComponentModel());
    dailyCheckinsMoodContainerComponentModel2 =
        createModel(context, () => DailyCheckinsMoodContainerComponentModel());
    dailyCheckinsMoodContainerComponentModel3 =
        createModel(context, () => DailyCheckinsMoodContainerComponentModel());
  }

  @override
  void dispose() {
    dailyCheckinsMoodContainerComponentModel1.dispose();
    dailyCheckinsMoodContainerComponentModel2.dispose();
    dailyCheckinsMoodContainerComponentModel3.dispose();
  }
}
