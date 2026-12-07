import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/upload_data.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import 'select_lens_page_widget.dart' show SelectLensPageWidget;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SelectLensPageModel extends FlutterFlowModel<SelectLensPageWidget> {
  ///  Local state fields for this page.

  String? pricingBrand = '';

  int? currentStep = 1;

  String? selectedLensType = '';

  bool? canContinue = false;

  String? selectedPackage = 'Anti Reflection';

  String? selectedRegularPrice = '';

  String? selectedOfferPrice = '';

  bool? lensPricingLoading = false;

  bool? lensPricingFailed = false;

  bool? lensPricingLoaded = false;

  dynamic lensPricing;

  double? singleVisionAntiReflectionRegularPrice = 0.0;

  double? singleVisionAntiReflectionOfferPrice = 0.0;

  String? singleVisionAntiReflectionBadge = '';

  double? singleVisionBlueCutRegularPrice = 0.0;

  double? singleVisionBlueCutOfferPrice = 0.0;

  String? singleVisionBlueCutBadge = '';

  double? singleVisionUvRegularPrice = 0.0;

  double? singleVisionUvOfferPrice = 0.0;

  double? singleVisionSuperRegularPrice = 0.0;

  double? singleVisionSuperOfferPrice = 0.0;

  double? progressiveAntiReflectionRegularPrice = 0.0;

  double? progressiveAntiReflectionOfferPrice = 0.0;

  double? progressiveBlueCutRegularPrice = 0.0;

  double? progressiveBlueCutOfferPrice = 0.0;

  double? progressiveExtraWideRegularPrice = 0.0;

  double? progressiveExtraWideOfferPrice = 0.0;

  String? selectedPrescription = '';

  bool? prescriptionAcknowledged = false;

  String? rightSphere = '';

  String? leftSphere = '';

  String? rightCylinder = '';

  String? leftCylinder = '';

  String? rightAxis = '';

  String? leftAxis = '';

  String? rightAdd = '';

  String? leftAdd = '';

  String? prescriptionPd = '';

  String? rightSphereError = '';

  String? leftSphereError = '';

  String? rightCylinderError = '';

  String? leftCylinderError = '';

  String? rightAxisError = '';

  String? leftAxisError = '';

  String? rightAddError = '';

  String? leftAddError = '';

  String? prescriptionPdError = '';

  FFUploadedFile? prescriptionLocalFile;

  String? prescriptionUrl = '';

  bool? hasPrescriptionFile = false;

  bool? prescriptionUploading = false;

  String? prescriptionUploadError = '';

  String? prescriptionFileName = '';

  ///  State fields for stateful widgets in this page.

  // State field(s) for rightSphereInput widget.
  FocusNode? rightSphereInputFocusNode;
  TextEditingController? rightSphereInputTextController;
  String? Function(BuildContext, String?)?
      rightSphereInputTextControllerValidator;
  // State field(s) for leftSphereInput widget.
  FocusNode? leftSphereInputFocusNode;
  TextEditingController? leftSphereInputTextController;
  String? Function(BuildContext, String?)?
      leftSphereInputTextControllerValidator;
  // State field(s) for rightCylinderInput widget.
  FocusNode? rightCylinderInputFocusNode;
  TextEditingController? rightCylinderInputTextController;
  String? Function(BuildContext, String?)?
      rightCylinderInputTextControllerValidator;
  // State field(s) for leftCylinderInput widget.
  FocusNode? leftCylinderInputFocusNode;
  TextEditingController? leftCylinderInputTextController;
  String? Function(BuildContext, String?)?
      leftCylinderInputTextControllerValidator;
  // State field(s) for rightAxisInput widget.
  FocusNode? rightAxisInputFocusNode;
  TextEditingController? rightAxisInputTextController;
  String? Function(BuildContext, String?)?
      rightAxisInputTextControllerValidator;
  // State field(s) for leftAxisInput widget.
  FocusNode? leftAxisInputFocusNode;
  TextEditingController? leftAxisInputTextController;
  String? Function(BuildContext, String?)? leftAxisInputTextControllerValidator;
  // State field(s) for rightAddInput widget.
  FocusNode? rightAddInputFocusNode;
  TextEditingController? rightAddInputTextController;
  String? Function(BuildContext, String?)? rightAddInputTextControllerValidator;
  // State field(s) for leftAddInput widget.
  FocusNode? leftAddInputFocusNode;
  TextEditingController? leftAddInputTextController;
  String? Function(BuildContext, String?)? leftAddInputTextControllerValidator;
  // State field(s) for prescriptionPdInput widget.
  FocusNode? prescriptionPdInputFocusNode;
  TextEditingController? prescriptionPdInputTextController;
  String? Function(BuildContext, String?)?
      prescriptionPdInputTextControllerValidator;
  bool isDataUploading_prescriptionGallery = false;
  FFUploadedFile uploadedLocalFile_prescriptionGallery =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  bool isDataUploading_prescriptionChange = false;
  FFUploadedFile uploadedLocalFile_prescriptionChange =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  // State field(s) for Checkbox widget.
  bool? checkboxValue;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    rightSphereInputFocusNode?.dispose();
    rightSphereInputTextController?.dispose();

    leftSphereInputFocusNode?.dispose();
    leftSphereInputTextController?.dispose();

    rightCylinderInputFocusNode?.dispose();
    rightCylinderInputTextController?.dispose();

    leftCylinderInputFocusNode?.dispose();
    leftCylinderInputTextController?.dispose();

    rightAxisInputFocusNode?.dispose();
    rightAxisInputTextController?.dispose();

    leftAxisInputFocusNode?.dispose();
    leftAxisInputTextController?.dispose();

    rightAddInputFocusNode?.dispose();
    rightAddInputTextController?.dispose();

    leftAddInputFocusNode?.dispose();
    leftAddInputTextController?.dispose();

    prescriptionPdInputFocusNode?.dispose();
    prescriptionPdInputTextController?.dispose();
  }

  /// Action blocks.
  Future loadLensPricing(BuildContext context) async {
    ApiCallResponse? getLensPricingDslRes0;

    logFirebaseEvent('loadLensPricing_update_page_state');
    lensPricingLoading = true;
    updatePage(() {});
    logFirebaseEvent('loadLensPricing_update_page_state');
    lensPricingFailed = false;
    updatePage(() {});
    logFirebaseEvent('loadLensPricing_backend_call');
    getLensPricingDslRes0 = await GetLensPricingCall.call(
      brand: pricingBrand,
    );

    if ((getLensPricingDslRes0?.succeeded ?? true)) {
      logFirebaseEvent('loadLensPricing_update_page_state');
      lensPricing = GetLensPricingCall.pricing(
        (getLensPricingDslRes0?.jsonBody ?? ''),
      );
      updatePage(() {});
      logFirebaseEvent('loadLensPricing_update_page_state');
      lensPricingFailed = false;
      updatePage(() {});
      logFirebaseEvent('loadLensPricing_update_page_state');
      singleVisionAntiReflectionRegularPrice =
          GetLensPricingCall.singleVisionAntiReflectionRegularPrice(
        (getLensPricingDslRes0?.jsonBody ?? ''),
      );
      updatePage(() {});
      logFirebaseEvent('loadLensPricing_update_page_state');
      singleVisionAntiReflectionOfferPrice =
          GetLensPricingCall.singleVisionAntiReflectionOfferPrice(
        (getLensPricingDslRes0?.jsonBody ?? ''),
      );
      updatePage(() {});
      logFirebaseEvent('loadLensPricing_update_page_state');
      singleVisionAntiReflectionBadge = (String a0) {
        return a0 ?? '';
      }(GetLensPricingCall.singleVisionAntiReflectionBadge(
        (getLensPricingDslRes0?.jsonBody ?? ''),
      ).toString());
      updatePage(() {});
      logFirebaseEvent('loadLensPricing_update_page_state');
      singleVisionBlueCutRegularPrice =
          GetLensPricingCall.singleVisionBlueCutRegularPrice(
        (getLensPricingDslRes0?.jsonBody ?? ''),
      );
      updatePage(() {});
      logFirebaseEvent('loadLensPricing_update_page_state');
      singleVisionBlueCutOfferPrice =
          GetLensPricingCall.singleVisionBlueCutOfferPrice(
        (getLensPricingDslRes0?.jsonBody ?? ''),
      );
      updatePage(() {});
      logFirebaseEvent('loadLensPricing_update_page_state');
      singleVisionBlueCutBadge = (String a0) {
        return a0 ?? '';
      }(GetLensPricingCall.singleVisionBlueCutBadge(
        (getLensPricingDslRes0?.jsonBody ?? ''),
      ).toString());
      updatePage(() {});
      logFirebaseEvent('loadLensPricing_update_page_state');
      singleVisionUvRegularPrice =
          GetLensPricingCall.singleVisionUvRegularPrice(
        (getLensPricingDslRes0?.jsonBody ?? ''),
      );
      updatePage(() {});
      logFirebaseEvent('loadLensPricing_update_page_state');
      singleVisionUvOfferPrice = GetLensPricingCall.singleVisionUvOfferPrice(
        (getLensPricingDslRes0?.jsonBody ?? ''),
      );
      updatePage(() {});
      logFirebaseEvent('loadLensPricing_update_page_state');
      singleVisionSuperRegularPrice =
          GetLensPricingCall.singleVisionSuperRegularPrice(
        (getLensPricingDslRes0?.jsonBody ?? ''),
      );
      updatePage(() {});
      logFirebaseEvent('loadLensPricing_update_page_state');
      singleVisionSuperOfferPrice =
          GetLensPricingCall.singleVisionSuperOfferPrice(
        (getLensPricingDslRes0?.jsonBody ?? ''),
      );
      updatePage(() {});
      logFirebaseEvent('loadLensPricing_update_page_state');
      progressiveAntiReflectionRegularPrice =
          GetLensPricingCall.progressiveAntiReflectionRegularPrice(
        (getLensPricingDslRes0?.jsonBody ?? ''),
      );
      updatePage(() {});
      logFirebaseEvent('loadLensPricing_update_page_state');
      progressiveAntiReflectionOfferPrice =
          GetLensPricingCall.progressiveAntiReflectionOfferPrice(
        (getLensPricingDslRes0?.jsonBody ?? ''),
      );
      updatePage(() {});
      logFirebaseEvent('loadLensPricing_update_page_state');
      progressiveBlueCutRegularPrice =
          GetLensPricingCall.progressiveBlueCutRegularPrice(
        (getLensPricingDslRes0?.jsonBody ?? ''),
      );
      updatePage(() {});
      logFirebaseEvent('loadLensPricing_update_page_state');
      progressiveBlueCutOfferPrice =
          GetLensPricingCall.progressiveBlueCutOfferPrice(
        (getLensPricingDslRes0?.jsonBody ?? ''),
      );
      updatePage(() {});
      logFirebaseEvent('loadLensPricing_update_page_state');
      progressiveExtraWideRegularPrice =
          GetLensPricingCall.progressiveExtraWideRegularPrice(
        (getLensPricingDslRes0?.jsonBody ?? ''),
      );
      updatePage(() {});
      logFirebaseEvent('loadLensPricing_update_page_state');
      progressiveExtraWideOfferPrice =
          GetLensPricingCall.progressiveExtraWideOfferPrice(
        (getLensPricingDslRes0?.jsonBody ?? ''),
      );
      updatePage(() {});
      logFirebaseEvent('loadLensPricing_action_block');
      await updateSelectedLensPrice(context);
      logFirebaseEvent('loadLensPricing_update_page_state');
      lensPricingLoading = false;
      updatePage(() {});
      logFirebaseEvent('loadLensPricing_update_page_state');
      lensPricingLoaded = true;
      updatePage(() {});
    } else {
      logFirebaseEvent('loadLensPricing_update_page_state');
      lensPricingLoading = false;
      updatePage(() {});
      logFirebaseEvent('loadLensPricing_update_page_state');
      lensPricingFailed = true;
      updatePage(() {});
    }
  }

  Future updateSelectedLensPrice(BuildContext context) async {
    if (selectedLensType == 'Progressive') {
      logFirebaseEvent('updateSelectedLensPrice_update_page_stat');
      selectedRegularPrice = selectedPackage == 'Anti Reflection'
          ? ((progressiveAntiReflectionRegularPrice!).toString())
          : (selectedPackage == 'Blue Cut'
              ? ((progressiveBlueCutRegularPrice!).toString())
              : ((progressiveExtraWideRegularPrice!).toString()));
      updatePage(() {});
      logFirebaseEvent('updateSelectedLensPrice_update_page_stat');
      selectedOfferPrice = selectedPackage == 'Anti Reflection'
          ? ((progressiveAntiReflectionOfferPrice!).toString())
          : (selectedPackage == 'Blue Cut'
              ? ((progressiveBlueCutOfferPrice!).toString())
              : ((progressiveExtraWideOfferPrice!).toString()));
      updatePage(() {});
    } else if (selectedLensType == 'Single Vision') {
      logFirebaseEvent('updateSelectedLensPrice_update_page_stat');
      selectedRegularPrice = selectedPackage == 'Anti Reflection'
          ? ((singleVisionAntiReflectionRegularPrice!).toString())
          : (selectedPackage == 'Blue Cut'
              ? ((singleVisionBlueCutRegularPrice!).toString())
              : (((String a0, String a1) {
                  return a0 == 'UV' || a1 == 'UV Blue';
                }(selectedPackage!, selectedPackage!))!
                  ? ((singleVisionUvRegularPrice!).toString())
                  : ((singleVisionSuperRegularPrice!).toString())));
      updatePage(() {});
      logFirebaseEvent('updateSelectedLensPrice_update_page_stat');
      selectedOfferPrice = selectedPackage == 'Anti Reflection'
          ? ((singleVisionAntiReflectionOfferPrice!).toString())
          : (selectedPackage == 'Blue Cut'
              ? ((singleVisionBlueCutOfferPrice!).toString())
              : (((String a0, String a1) {
                  return a0 == 'UV' || a1 == 'UV Blue';
                }(selectedPackage!, selectedPackage!))!
                  ? ((singleVisionUvOfferPrice!).toString())
                  : ((singleVisionSuperOfferPrice!).toString())));
      updatePage(() {});
    } else {
      logFirebaseEvent('updateSelectedLensPrice_update_page_stat');
      selectedRegularPrice = '';
      updatePage(() {});
      logFirebaseEvent('updateSelectedLensPrice_update_page_stat');
      selectedOfferPrice = '';
      updatePage(() {});
    }
  }

  Future uploadSelectedPrescription(BuildContext context) async {
    String? prescriptionRetryJwt;
    String? prescriptionRetryResult;

    if (prescriptionLocalFile == null ||
        (prescriptionLocalFile?.bytes?.isEmpty ?? true)) {
      logFirebaseEvent('uploadSelectedPrescription_update_page_s');
      prescriptionUploadError = 'Choose a prescription file to try again.';
      updatePage(() {});
      logFirebaseEvent('uploadSelectedPrescription_update_page_s');
      prescriptionUploading = false;
      updatePage(() {});
      return;
    }
    logFirebaseEvent('uploadSelectedPrescription_update_page_s');
    prescriptionUploading = true;
    updatePage(() {});
    logFirebaseEvent('uploadSelectedPrescription_update_page_s');
    prescriptionUploadError = '';
    updatePage(() {});
    logFirebaseEvent('uploadSelectedPrescription_custom_action');
    prescriptionRetryJwt = await actions.getWooJwt(
      context,
    );
    if ((prescriptionRetryJwt == null || prescriptionRetryJwt == '') ||
        (prescriptionRetryJwt == '')) {
      logFirebaseEvent('uploadSelectedPrescription_update_page_s');
      prescriptionUploading = false;
      updatePage(() {});
      logFirebaseEvent('uploadSelectedPrescription_update_page_s');
      prescriptionUploadError = 'Please login again. (HTTP 0)';
      updatePage(() {});
      return;
    }
    logFirebaseEvent('uploadSelectedPrescription_custom_action');
    prescriptionRetryResult = await actions.uploadPrescription(
      context,
      prescriptionLocalFile,
      prescriptionRetryJwt!,
    );
    logFirebaseEvent('uploadSelectedPrescription_update_page_s');
    prescriptionUploading = false;
    updatePage(() {});
    if (functions.uploadResultSuccess(prescriptionRetryResult!) &&
        (functions.uploadResultFileId(prescriptionRetryResult!) != '')) {
      logFirebaseEvent('uploadSelectedPrescription_update_page_s');
      prescriptionUrl = functions.uploadResultFileId(prescriptionRetryResult!);
      updatePage(() {});
      logFirebaseEvent('uploadSelectedPrescription_update_page_s');
      prescriptionFileName =
          functions.uploadResultFileName(prescriptionRetryResult!);
      updatePage(() {});
      logFirebaseEvent('uploadSelectedPrescription_update_page_s');
      hasPrescriptionFile = true;
      updatePage(() {});
      logFirebaseEvent('uploadSelectedPrescription_update_page_s');
      prescriptionUploadError = '';
      updatePage(() {});
    } else {
      logFirebaseEvent('uploadSelectedPrescription_update_page_s');
      prescriptionUrl = '';
      updatePage(() {});
      logFirebaseEvent('uploadSelectedPrescription_update_page_s');
      hasPrescriptionFile = false;
      updatePage(() {});
      logFirebaseEvent('uploadSelectedPrescription_update_page_s');
      prescriptionUploadError =
          'Upload failed (HTTP ${functions.uploadResultStatusCode(prescriptionRetryResult!).toString()}): ${functions.uploadResultError(prescriptionRetryResult!)}';
      updatePage(() {});
    }
  }
}
