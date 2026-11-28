import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import 'write_review_page_widget.dart' show WriteReviewPageWidget;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';

class WriteReviewPageModel extends FlutterFlowModel<WriteReviewPageWidget> {
  ///  Local state fields for this page.

  int? rating = 0;

  bool? uploading = false;

  bool? submitting = false;

  bool? submitted = false;

  List<int> imageIds = [];
  void addToImageIds(int item) => imageIds.add(item);
  void removeFromImageIds(int item) => imageIds.remove(item);
  void removeAtIndexFromImageIds(int index) => imageIds.removeAt(index);
  void insertAtIndexInImageIds(int index, int item) =>
      imageIds.insert(index, item);
  void updateImageIdsAtIndex(int index, Function(int) updateFn) =>
      imageIds[index] = updateFn(imageIds[index]);

  List<String> imageUrls = [];
  void addToImageUrls(String item) => imageUrls.add(item);
  void removeFromImageUrls(String item) => imageUrls.remove(item);
  void removeAtIndexFromImageUrls(int index) => imageUrls.removeAt(index);
  void insertAtIndexInImageUrls(int index, String item) =>
      imageUrls.insert(index, item);
  void updateImageUrlsAtIndex(int index, Function(String) updateFn) =>
      imageUrls[index] = updateFn(imageUrls[index]);

  int? uploadedReviewImageId = 0;

  int? imageIndex = 0;

  String? uploadedReviewImageUrl = '';

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Custom Action - getWooJwt] action in Button widget.
  String? reviewImageJwt;
  // Stores action output result for [Custom Action - uploadReviewImage] action in Button widget.
  String? reviewImageResult;
  // State field(s) for reviewTextInput widget.
  FocusNode? reviewTextInputFocusNode;
  TextEditingController? reviewTextInputTextController;
  String? Function(BuildContext, String?)?
      reviewTextInputTextControllerValidator;
  // Stores action output result for [Custom Action - getWooJwt] action in Button widget.
  String? reviewSubmitJwt;
  // Stores action output result for [Backend Call - API (PostProductReview)] action in Button widget.
  ApiCallResponse? newProductReview;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    reviewTextInputFocusNode?.dispose();
    reviewTextInputTextController?.dispose();
  }
}
