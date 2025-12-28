import '/flutter_flow/flutter_flow_util.dart';
import '/parent/parent_nav_bar/parent_nav_bar_widget.dart';
import '/user_articles/user_preview_article_component/user_preview_article_component_widget.dart';
import 'parent_view_single_article_page_widget.dart'
    show ParentViewSingleArticlePageWidget;
import 'package:flutter/material.dart';

class ParentViewSingleArticlePageModel
    extends FlutterFlowModel<ParentViewSingleArticlePageWidget> {
  ///  Local state fields for this page.

  String? placeholder;

  ///  State fields for stateful widgets in this page.

  // Model for userPreviewArticleComponent component.
  late UserPreviewArticleComponentModel userPreviewArticleComponentModel;
  // Model for parentNavBar component.
  late ParentNavBarModel parentNavBarModel;

  @override
  void initState(BuildContext context) {
    userPreviewArticleComponentModel =
        createModel(context, () => UserPreviewArticleComponentModel());
    parentNavBarModel = createModel(context, () => ParentNavBarModel());
  }

  @override
  void dispose() {
    userPreviewArticleComponentModel.dispose();
    parentNavBarModel.dispose();
  }
}
