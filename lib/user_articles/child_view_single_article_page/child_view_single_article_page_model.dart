import '/child/child_nav_bar/child_nav_bar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/user_articles/user_preview_article_component/user_preview_article_component_widget.dart';
import '/index.dart';
import 'child_view_single_article_page_widget.dart'
    show ChildViewSingleArticlePageWidget;
import 'package:flutter/material.dart';

class ChildViewSingleArticlePageModel
    extends FlutterFlowModel<ChildViewSingleArticlePageWidget> {
  ///  Local state fields for this page.

  String? placeholder;

  ///  State fields for stateful widgets in this page.

  // Model for userPreviewArticleComponent component.
  late UserPreviewArticleComponentModel userPreviewArticleComponentModel;
  // Model for childNavBar component.
  late ChildNavBarModel childNavBarModel;

  @override
  void initState(BuildContext context) {
    userPreviewArticleComponentModel =
        createModel(context, () => UserPreviewArticleComponentModel());
    childNavBarModel = createModel(context, () => ChildNavBarModel());
  }

  @override
  void dispose() {
    userPreviewArticleComponentModel.dispose();
    childNavBarModel.dispose();
  }
}
