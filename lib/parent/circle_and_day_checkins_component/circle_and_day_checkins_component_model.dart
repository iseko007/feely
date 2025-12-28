import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/parent/circle_nday_mood_comp/circle_nday_mood_comp_widget.dart';
import 'circle_and_day_checkins_component_widget.dart'
    show CircleAndDayCheckinsComponentWidget;
import 'package:flutter/material.dart';

class CircleAndDayCheckinsComponentModel
    extends FlutterFlowModel<CircleAndDayCheckinsComponentWidget> {
  ///  Local state fields for this component.

  DateTime? date;

  List<String> types = ['circle', 'day'];
  void addToTypes(String item) => types.add(item);
  void removeFromTypes(String item) => types.remove(item);
  void removeAtIndexFromTypes(int index) => types.removeAt(index);
  void insertAtIndexInTypes(int index, String item) =>
      types.insert(index, item);
  void updateTypesAtIndex(int index, Function(String) updateFn) =>
      types[index] = updateFn(types[index]);

  List<ChildReportsRecord> reportFirstThree = [];
  void addToReportFirstThree(ChildReportsRecord item) =>
      reportFirstThree.add(item);
  void removeFromReportFirstThree(ChildReportsRecord item) =>
      reportFirstThree.remove(item);
  void removeAtIndexFromReportFirstThree(int index) =>
      reportFirstThree.removeAt(index);
  void insertAtIndexInReportFirstThree(int index, ChildReportsRecord item) =>
      reportFirstThree.insert(index, item);
  void updateReportFirstThreeAtIndex(
          int index, Function(ChildReportsRecord) updateFn) =>
      reportFirstThree[index] = updateFn(reportFirstThree[index]);

  List<ChildReportsRecord> reportLastSeven = [];
  void addToReportLastSeven(ChildReportsRecord item) =>
      reportLastSeven.add(item);
  void removeFromReportLastSeven(ChildReportsRecord item) =>
      reportLastSeven.remove(item);
  void removeAtIndexFromReportLastSeven(int index) =>
      reportLastSeven.removeAt(index);
  void insertAtIndexInReportLastSeven(int index, ChildReportsRecord item) =>
      reportLastSeven.insert(index, item);
  void updateReportLastSevenAtIndex(
          int index, Function(ChildReportsRecord) updateFn) =>
      reportLastSeven[index] = updateFn(reportLastSeven[index]);

  bool showAll = false;

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Firestore Query - Query a collection] action in circleAndDayCheckinsComponent widget.
  List<ChildReportsRecord>? queryReports;
  DateTime? datePicked;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<ChildReportsRecord>? queryReportsUpdate;
  // Models for circleNdayMoodComp dynamic component.
  late FlutterFlowDynamicModels<CircleNdayMoodCompModel>
      circleNdayMoodCompModels1;
  // Models for circleNdayMoodComp dynamic component.
  late FlutterFlowDynamicModels<CircleNdayMoodCompModel>
      circleNdayMoodCompModels2;

  @override
  void initState(BuildContext context) {
    circleNdayMoodCompModels1 =
        FlutterFlowDynamicModels(() => CircleNdayMoodCompModel());
    circleNdayMoodCompModels2 =
        FlutterFlowDynamicModels(() => CircleNdayMoodCompModel());
  }

  @override
  void dispose() {
    circleNdayMoodCompModels1.dispose();
    circleNdayMoodCompModels2.dispose();
  }
}
