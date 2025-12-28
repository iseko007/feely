import '/backend/backend.dart';
import '/backend/custom_cloud_functions/custom_cloud_function_response_manager.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/parent/child_entry_component/child_entry_component_widget.dart';
import '/index.dart';
import 'add_child_widget.dart' show AddChildWidget;
import 'package:flutter/material.dart';

class AddChildModel extends FlutterFlowModel<AddChildWidget> {
  ///  Local state fields for this page.

  List<ChildStruct> childrenList = [];
  void addToChildrenList(ChildStruct item) => childrenList.add(item);
  void removeFromChildrenList(ChildStruct item) => childrenList.remove(item);
  void removeAtIndexFromChildrenList(int index) => childrenList.removeAt(index);
  void insertAtIndexInChildrenList(int index, ChildStruct item) =>
      childrenList.insert(index, item);
  void updateChildrenListAtIndex(int index, Function(ChildStruct) updateFn) =>
      childrenList[index] = updateFn(childrenList[index]);

  ///  State fields for stateful widgets in this page.

  // Models for childEntryComponent dynamic component.
  late FlutterFlowDynamicModels<ChildEntryComponentModel>
      childEntryComponentModels;
  // Stores action output result for [Cloud Function - createChildren] action in Button widget.
  CreateChildrenCloudFunctionCallResponse? createChildren;

  @override
  void initState(BuildContext context) {
    childEntryComponentModels =
        FlutterFlowDynamicModels(() => ChildEntryComponentModel());
  }

  @override
  void dispose() {
    childEntryComponentModels.dispose();
  }
}
