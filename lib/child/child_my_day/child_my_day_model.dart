import '/backend/backend.dart';
import '/backend/custom_cloud_functions/custom_cloud_function_response_manager.dart';
import '/child/child_nav_bar/child_nav_bar_widget.dart';
import '/child/child_slider_my_circle/child_slider_my_circle_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'child_my_day_widget.dart' show ChildMyDayWidget;
import 'package:flutter/material.dart';

class ChildMyDayModel extends FlutterFlowModel<ChildMyDayWidget> {
  ///  Local state fields for this page.

  List<VoteResponseStruct> answers = [];
  void addToAnswers(VoteResponseStruct item) => answers.add(item);
  void removeFromAnswers(VoteResponseStruct item) => answers.remove(item);
  void removeAtIndexFromAnswers(int index) => answers.removeAt(index);
  void insertAtIndexInAnswers(int index, VoteResponseStruct item) =>
      answers.insert(index, item);
  void updateAnswersAtIndex(int index, Function(VoteResponseStruct) updateFn) =>
      answers[index] = updateFn(answers[index]);

  ///  State fields for stateful widgets in this page.

  // Model for energySlider.
  late ChildSliderMyCircleModel energySliderModel;
  // Model for tasksSlider.
  late ChildSliderMyCircleModel tasksSliderModel;
  // Model for confidenceSlider.
  late ChildSliderMyCircleModel confidenceSliderModel;
  // Model for sleepSlider.
  late ChildSliderMyCircleModel sleepSliderModel;
  // Model for loveSlider.
  late ChildSliderMyCircleModel loveSliderModel;
  // Model for funSlider.
  late ChildSliderMyCircleModel funSliderModel;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<BadgeDefinitionsRecord>? queryBadgeDefs;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<ClaimedBadgesRecord>? claimedBadges;
  // Stores action output result for [Cloud Function - claimDayBadges] action in Button widget.
  ClaimDayBadgesCloudFunctionCallResponse? cloudFunctionx4z;
  // Model for childNavBar component.
  late ChildNavBarModel childNavBarModel;

  @override
  void initState(BuildContext context) {
    energySliderModel = createModel(context, () => ChildSliderMyCircleModel());
    tasksSliderModel = createModel(context, () => ChildSliderMyCircleModel());
    confidenceSliderModel =
        createModel(context, () => ChildSliderMyCircleModel());
    sleepSliderModel = createModel(context, () => ChildSliderMyCircleModel());
    loveSliderModel = createModel(context, () => ChildSliderMyCircleModel());
    funSliderModel = createModel(context, () => ChildSliderMyCircleModel());
    childNavBarModel = createModel(context, () => ChildNavBarModel());
  }

  @override
  void dispose() {
    energySliderModel.dispose();
    tasksSliderModel.dispose();
    confidenceSliderModel.dispose();
    sleepSliderModel.dispose();
    loveSliderModel.dispose();
    funSliderModel.dispose();
    childNavBarModel.dispose();
  }
}
