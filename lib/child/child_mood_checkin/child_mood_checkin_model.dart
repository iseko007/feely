import '/backend/backend.dart';
import '/backend/custom_cloud_functions/custom_cloud_function_response_manager.dart';
import '/child/child_nav_bar/child_nav_bar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'child_mood_checkin_widget.dart' show ChildMoodCheckinWidget;
import 'package:flutter/material.dart';

class ChildMoodCheckinModel extends FlutterFlowModel<ChildMoodCheckinWidget> {
  ///  Local state fields for this page.

  int? selectedMood;

  bool analysedAI = false;

  bool clearDrawing = false;

  bool analyseRequest = false;

  ///  State fields for stateful widgets in this page.

  // State field(s) for Column widget.
  ScrollController? columnController;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  DailySummaryRecord? queryDailySummary;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  WeeklySummaryRecord? queryWeeklySummary;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  MonthlySummaryRecord? queryMonthlySummary;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  int? queryMoodCounts;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<BadgeDefinitionsRecord>? queryBadgeDefs;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<ClaimedBadgesRecord>? claimedBadges;
  // Stores action output result for [Cloud Function - claimMoodBadges] action in Button widget.
  ClaimMoodBadgesCloudFunctionCallResponse? cloudFunctionx4z;
  bool isDataUploading_uploadDataUoea = false;
  FFUploadedFile uploadedLocalFile_uploadDataUoea =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataUoea = '';

  // Stores action output result for [AI Agent - Send Message to Image Analyser] action in DrawingWidget widget.
  String? aIresult;
  // Model for childNavBar component.
  late ChildNavBarModel childNavBarModel;

  @override
  void initState(BuildContext context) {
    columnController = ScrollController();
    childNavBarModel = createModel(context, () => ChildNavBarModel());
  }

  @override
  void dispose() {
    columnController?.dispose();
    childNavBarModel.dispose();
  }
}
