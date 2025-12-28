import '/child/child_nav_bar/child_nav_bar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'child_article_page_widget.dart' show ChildArticlePageWidget;
import 'package:flutter/material.dart';

class ChildArticlePageModel extends FlutterFlowModel<ChildArticlePageWidget> {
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
