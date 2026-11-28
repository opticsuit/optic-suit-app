import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/components/detail_row2_widget.dart';
import '/components/product_colour_tile/product_colour_tile_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'product_details_widget.dart' show ProductDetailsWidget;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';

class ProductDetailsModel extends FlutterFlowModel<ProductDetailsWidget> {
  ///  Local state fields for this page.

  int? quantity = 1;

  int? maxQuantity = 10;

  bool? buyNowAfterLensSelection = false;

  bool? descriptionExpanded = false;

  bool? isWishlisted = false;

  int? cartItemCount = 0;

  double? reviewsAverageRating = 0.0;

  int? reviewsCount = 0;

  List<ProductReviewBreakdownStruct> reviewBreakdown = [];
  void addToReviewBreakdown(ProductReviewBreakdownStruct item) =>
      reviewBreakdown.add(item);
  void removeFromReviewBreakdown(ProductReviewBreakdownStruct item) =>
      reviewBreakdown.remove(item);
  void removeAtIndexFromReviewBreakdown(int index) =>
      reviewBreakdown.removeAt(index);
  void insertAtIndexInReviewBreakdown(
          int index, ProductReviewBreakdownStruct item) =>
      reviewBreakdown.insert(index, item);
  void updateReviewBreakdownAtIndex(
          int index, Function(ProductReviewBreakdownStruct) updateFn) =>
      reviewBreakdown[index] = updateFn(reviewBreakdown[index]);

  List<ProductReviewStruct> customerReviews = [];
  void addToCustomerReviews(ProductReviewStruct item) =>
      customerReviews.add(item);
  void removeFromCustomerReviews(ProductReviewStruct item) =>
      customerReviews.remove(item);
  void removeAtIndexFromCustomerReviews(int index) =>
      customerReviews.removeAt(index);
  void insertAtIndexInCustomerReviews(int index, ProductReviewStruct item) =>
      customerReviews.insert(index, item);
  void updateCustomerReviewsAtIndex(
          int index, Function(ProductReviewStruct) updateFn) =>
      customerReviews[index] = updateFn(customerReviews[index]);

  bool? reviewsLoading = true;

  int? reviewRating = 0;

  List<ProductColourStruct> productColours = [];
  void addToProductColours(ProductColourStruct item) =>
      productColours.add(item);
  void removeFromProductColours(ProductColourStruct item) =>
      productColours.remove(item);
  void removeAtIndexFromProductColours(int index) =>
      productColours.removeAt(index);
  void insertAtIndexInProductColours(int index, ProductColourStruct item) =>
      productColours.insert(index, item);
  void updateProductColoursAtIndex(
          int index, Function(ProductColourStruct) updateFn) =>
      productColours[index] = updateFn(productColours[index]);

  bool? productColoursLoading = true;

  List<dynamic> relatedProducts = [];
  void addToRelatedProducts(dynamic item) => relatedProducts.add(item);
  void removeFromRelatedProducts(dynamic item) => relatedProducts.remove(item);
  void removeAtIndexFromRelatedProducts(int index) =>
      relatedProducts.removeAt(index);
  void insertAtIndexInRelatedProducts(int index, dynamic item) =>
      relatedProducts.insert(index, item);
  void updateRelatedProductsAtIndex(int index, Function(dynamic) updateFn) =>
      relatedProducts[index] = updateFn(relatedProducts[index]);

  bool? relatedProductsLoading = true;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (GetCart)] action in ProductDetails widget.
  ApiCallResponse? productDetailsCart;
  // Stores action output result for [Backend Call - API (ProductDetails)] action in ProductDetails widget.
  ApiCallResponse? productDetailsDslRes0;
  // Models for ProductColourTile.
  late FlutterFlowDynamicModels<ProductColourTileModel> productColourTileModels;
  // Model for DetailRow2.
  late DetailRow2Model detailRow2Model1;
  // Model for DetailRow2.
  late DetailRow2Model detailRow2Model2;
  // Model for DetailRow2.
  late DetailRow2Model detailRow2Model3;
  // Model for DetailRow2.
  late DetailRow2Model detailRow2Model4;
  // Model for DetailRow2.
  late DetailRow2Model detailRow2Model5;
  // Model for DetailRow2.
  late DetailRow2Model detailRow2Model6;
  // Model for DetailRow2.
  late DetailRow2Model detailRow2Model7;
  // Model for DetailRow2.
  late DetailRow2Model detailRow2Model8;
  // Model for DetailRow2.
  late DetailRow2Model detailRow2Model9;

  @override
  void initState(BuildContext context) {
    productColourTileModels =
        FlutterFlowDynamicModels(() => ProductColourTileModel());
    detailRow2Model1 = createModel(context, () => DetailRow2Model());
    detailRow2Model2 = createModel(context, () => DetailRow2Model());
    detailRow2Model3 = createModel(context, () => DetailRow2Model());
    detailRow2Model4 = createModel(context, () => DetailRow2Model());
    detailRow2Model5 = createModel(context, () => DetailRow2Model());
    detailRow2Model6 = createModel(context, () => DetailRow2Model());
    detailRow2Model7 = createModel(context, () => DetailRow2Model());
    detailRow2Model8 = createModel(context, () => DetailRow2Model());
    detailRow2Model9 = createModel(context, () => DetailRow2Model());
  }

  @override
  void dispose() {
    productColourTileModels.dispose();
    detailRow2Model1.dispose();
    detailRow2Model2.dispose();
    detailRow2Model3.dispose();
    detailRow2Model4.dispose();
    detailRow2Model5.dispose();
    detailRow2Model6.dispose();
    detailRow2Model7.dispose();
    detailRow2Model8.dispose();
    detailRow2Model9.dispose();
  }

  /// Action blocks.
  Future loadProductReviews(BuildContext context) async {
    ApiCallResponse? productReviews;

    logFirebaseEvent('loadProductReviews_update_page_state');
    reviewsLoading = true;
    updatePage(() {});
    logFirebaseEvent('loadProductReviews_backend_call');
    productReviews = await GetProductReviewsCall.call(
      page: 1,
      productId: widget!.productId,
    );

    if ((productReviews?.succeeded ?? true)) {
      logFirebaseEvent('loadProductReviews_update_page_state');
      reviewsAverageRating = ProductReviewsResponseStruct.maybeFromMap(
                  (productReviews?.jsonBody ?? ''))!
              .averageRating ??
          0;
      updatePage(() {});
      logFirebaseEvent('loadProductReviews_update_page_state');
      reviewsCount = ProductReviewsResponseStruct.maybeFromMap(
                  (productReviews?.jsonBody ?? ''))!
              .reviewCount ??
          0;
      updatePage(() {});
      logFirebaseEvent('loadProductReviews_update_page_state');
      reviewBreakdown = ProductReviewsResponseStruct.maybeFromMap(
              (productReviews?.jsonBody ?? ''))!
          .breakdown
          .toList()
          .cast<ProductReviewBreakdownStruct>();
      updatePage(() {});
      logFirebaseEvent('loadProductReviews_update_page_state');
      customerReviews = ProductReviewsResponseStruct.maybeFromMap(
              (productReviews?.jsonBody ?? ''))!
          .reviews
          .toList()
          .cast<ProductReviewStruct>();
      updatePage(() {});
      logFirebaseEvent('loadProductReviews_update_page_state');
      reviewsLoading = false;
      updatePage(() {});
    } else {
      logFirebaseEvent('loadProductReviews_update_page_state');
      reviewsLoading = false;
      updatePage(() {});
      logFirebaseEvent('loadProductReviews_show_snack_bar');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Could not load reviews. Please try again.',
            style: TextStyle(),
          ),
          duration: Duration(milliseconds: 4000),
          backgroundColor: FlutterFlowTheme.of(context).error,
        ),
      );
    }
  }

  Future onResume(BuildContext context) async {
    logFirebaseEvent('onResume_action_block');
    await loadProductReviews(context);
  }

  Future loadProductColours(BuildContext context) async {
    ApiCallResponse? productColoursResult;

    logFirebaseEvent('loadProductColours_update_page_state');
    productColoursLoading = true;
    updatePage(() {});
    logFirebaseEvent('loadProductColours_backend_call');
    productColoursResult = await GetProductColoursCall.call(
      productId: widget!.productId,
    );

    if ((productColoursResult?.succeeded ?? true)) {
      logFirebaseEvent('loadProductColours_update_page_state');
      productColours = ProductColoursResponseStruct.maybeFromMap(
              (productColoursResult?.jsonBody ?? ''))!
          .colours
          .toList()
          .cast<ProductColourStruct>();
      updatePage(() {});
      logFirebaseEvent('loadProductColours_update_page_state');
      productColoursLoading = false;
      updatePage(() {});
    } else {
      logFirebaseEvent('loadProductColours_update_page_state');
      productColoursLoading = false;
      updatePage(() {});
    }
  }

  Future loadRelatedProducts(BuildContext context) async {
    ApiCallResponse? relatedProductDetails;
    ApiCallResponse? relatedProductsResponse;

    logFirebaseEvent('loadRelatedProducts_update_page_state');
    relatedProductsLoading = true;
    updatePage(() {});
    logFirebaseEvent('loadRelatedProducts_backend_call');
    relatedProductDetails = await ProductDetailsCall.call(
      id: widget!.productId,
    );

    if ((relatedProductDetails?.succeeded ?? true)) {
      logFirebaseEvent('loadRelatedProducts_backend_call');
      relatedProductsResponse = await WooCommerceProductsCall.call(
        perPage: '8',
        exclude: '${widget!.productId?.toString()}',
        category: ProductDetailsCall.firstCategoryId(
          (relatedProductDetails?.jsonBody ?? ''),
        )?.toString(),
      );

      if ((relatedProductsResponse?.succeeded ?? true)) {
        logFirebaseEvent('loadRelatedProducts_update_page_state');
        relatedProducts = WooCommerceProductsCall.productsList(
          (relatedProductsResponse?.jsonBody ?? ''),
        )!
            .toList()
            .cast<dynamic>();
        updatePage(() {});
        logFirebaseEvent('loadRelatedProducts_update_page_state');
        relatedProductsLoading = false;
        updatePage(() {});
      } else {
        logFirebaseEvent('loadRelatedProducts_update_page_state');
        relatedProductsLoading = false;
        updatePage(() {});
      }
    } else {
      logFirebaseEvent('loadRelatedProducts_update_page_state');
      relatedProductsLoading = false;
      updatePage(() {});
    }
  }
}
