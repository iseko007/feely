import '/admin_articles/paragraph_component/paragraph_component_widget.dart';
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/parent/parent_nav_bar/parent_nav_bar_widget.dart';
import '/index.dart';
import 'admin_add_article_page_widget.dart' show AdminAddArticlePageWidget;
import 'package:flutter/material.dart';

class AdminAddArticlePageModel
    extends FlutterFlowModel<AdminAddArticlePageWidget> {
  ///  Local state fields for this page.

  List<ArticleParagraphsStruct> paragraphs = [];
  void addToParagraphs(ArticleParagraphsStruct item) => paragraphs.add(item);
  void removeFromParagraphs(ArticleParagraphsStruct item) =>
      paragraphs.remove(item);
  void removeAtIndexFromParagraphs(int index) => paragraphs.removeAt(index);
  void insertAtIndexInParagraphs(int index, ArticleParagraphsStruct item) =>
      paragraphs.insert(index, item);
  void updateParagraphsAtIndex(
          int index, Function(ArticleParagraphsStruct) updateFn) =>
      paragraphs[index] = updateFn(paragraphs[index]);

  DateTime? date;

  ///  State fields for stateful widgets in this page.

  bool isDataUploading_uploadDataFhm1 = false;
  FFUploadedFile uploadedLocalFile_uploadDataFhm1 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataFhm1 = '';

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode1;
  TextEditingController? textFieldTextController1;
  String? Function(BuildContext, String?)? textFieldTextController1Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode2;
  TextEditingController? textFieldTextController2;
  String? Function(BuildContext, String?)? textFieldTextController2Validator;
  // State field(s) for categories widget.
  List<String>? categoriesValue;
  FormFieldController<List<String>>? categoriesValueController;
  // State field(s) for DropDown widget.
  String? dropDownValue;
  FormFieldController<String>? dropDownValueController;
  DateTime? datePicked;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode3;
  TextEditingController? textFieldTextController3;
  String? Function(BuildContext, String?)? textFieldTextController3Validator;
  // Models for paragraphComponent dynamic component.
  late FlutterFlowDynamicModels<ParagraphComponentModel>
      paragraphComponentModels;
  // Model for parentNavBar component.
  late ParentNavBarModel parentNavBarModel;

  @override
  void initState(BuildContext context) {
    paragraphComponentModels =
        FlutterFlowDynamicModels(() => ParagraphComponentModel());
    parentNavBarModel = createModel(context, () => ParentNavBarModel());
  }

  @override
  void dispose() {
    textFieldFocusNode1?.dispose();
    textFieldTextController1?.dispose();

    textFieldFocusNode2?.dispose();
    textFieldTextController2?.dispose();

    textFieldFocusNode3?.dispose();
    textFieldTextController3?.dispose();

    paragraphComponentModels.dispose();
    parentNavBarModel.dispose();
  }
}
