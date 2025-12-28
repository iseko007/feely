import '/backend/backend.dart';
import '/backend/custom_cloud_functions/custom_cloud_function_response_manager.dart';
import '/child/child_nav_bar/child_nav_bar_widget.dart';
import '/child/child_slider_my_circle/child_slider_my_circle_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'child_my_circle_widget.dart' show ChildMyCircleWidget;
import 'package:flutter/material.dart';

class ChildMyCircleModel extends FlutterFlowModel<ChildMyCircleWidget> {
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

  // Model for friendsSlider.
  late ChildSliderMyCircleModel friendsSliderModel;
  // Model for schoolSlider.
  late ChildSliderMyCircleModel schoolSliderModel;
  // Model for teachersSlider.
  late ChildSliderMyCircleModel teachersSliderModel;
  // Model for familySlider.
  late ChildSliderMyCircleModel familySliderModel;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<BadgeDefinitionsRecord>? queryBadgeDefs;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<ClaimedBadgesRecord>? claimedBadges;
  // Stores action output result for [Cloud Function - claimCircleBadges] action in Button widget.
  ClaimCircleBadgesCloudFunctionCallResponse? cloudFunctionx4z;
  // Model for childNavBar component.
  late ChildNavBarModel childNavBarModel;

  @override
  void initState(BuildContext context) {
    friendsSliderModel = createModel(context, () => ChildSliderMyCircleModel());
    schoolSliderModel = createModel(context, () => ChildSliderMyCircleModel());
    teachersSliderModel =
        createModel(context, () => ChildSliderMyCircleModel());
    familySliderModel = createModel(context, () => ChildSliderMyCircleModel());
    childNavBarModel = createModel(context, () => ChildNavBarModel());
  }

  @override
  void dispose() {
    friendsSliderModel.dispose();
    schoolSliderModel.dispose();
    teachersSliderModel.dispose();
    familySliderModel.dispose();
    childNavBarModel.dispose();
  }
}
