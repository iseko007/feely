import '/flutter_flow/flutter_flow_util.dart';
import '/parent/parent_nav_bar/parent_nav_bar_widget.dart';
import '/index.dart';
import 'parent_article_page_widget.dart' show ParentArticlePageWidget;
import 'package:flutter/material.dart';

class ParentArticlePageModel extends FlutterFlowModel<ParentArticlePageWidget> {
  ///  Local state fields for this page.

  bool showFavourites = false;

  List<String> chosenCategories = [];
  void addToChosenCategories(String item) => chosenCategories.add(item);
  void removeFromChosenCategories(String item) => chosenCategories.remove(item);
  void removeAtIndexFromChosenCategories(int index) =>
      chosenCategories.removeAt(index);
  void insertAtIndexInChosenCategories(int index, String item) =>
      chosenCategories.insert(index, item);
  void updateChosenCategoriesAtIndex(int index, Function(String) updateFn) =>
      chosenCategories[index] = updateFn(chosenCategories[index]);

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
