import '/components/optic_suit_best_sellers/optic_suit_best_sellers_widget.dart';
import '/components/optic_suit_customer_reviews/optic_suit_customer_reviews_widget.dart';
import '/components/optic_suit_home_header/optic_suit_home_header_widget.dart';
import '/components/optic_suit_new_arrivals/optic_suit_new_arrivals_widget.dart';
import '/components/optic_suit_promo_carousel/optic_suit_promo_carousel_widget.dart';
import '/components/optic_suit_recommended_for_you/optic_suit_recommended_for_you_widget.dart';
import '/components/optic_suit_shop_by_brand/optic_suit_shop_by_brand_widget.dart';
import '/components/optic_suit_shop_by_category/optic_suit_shop_by_category_widget.dart';
import '/components/optic_suit_why_choose_us/optic_suit_why_choose_us_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'optic_suit_new_home_page_widget.dart' show OpticSuitNewHomePageWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class OpticSuitNewHomePageModel
    extends FlutterFlowModel<OpticSuitNewHomePageWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for OpticSuitHomeHeader.
  late OpticSuitHomeHeaderModel opticSuitHomeHeaderModel;
  // Model for OpticSuitPromoCarousel.
  late OpticSuitPromoCarouselModel opticSuitPromoCarouselModel;
  // Model for OpticSuitShopByCategory.
  late OpticSuitShopByCategoryModel opticSuitShopByCategoryModel;
  // Model for OpticSuitShopByBrand.
  late OpticSuitShopByBrandModel opticSuitShopByBrandModel;
  // Model for OpticSuitRecommendedForYou.
  late OpticSuitRecommendedForYouModel opticSuitRecommendedForYouModel;
  // Model for OpticSuitNewArrivals.
  late OpticSuitNewArrivalsModel opticSuitNewArrivalsModel;
  // Model for OpticSuitBestSellers.
  late OpticSuitBestSellersModel opticSuitBestSellersModel;
  // Model for OpticSuitCustomerReviews.
  late OpticSuitCustomerReviewsModel opticSuitCustomerReviewsModel;
  // Model for OpticSuitWhyChooseUs.
  late OpticSuitWhyChooseUsModel opticSuitWhyChooseUsModel;

  @override
  void initState(BuildContext context) {
    opticSuitHomeHeaderModel =
        createModel(context, () => OpticSuitHomeHeaderModel());
    opticSuitPromoCarouselModel =
        createModel(context, () => OpticSuitPromoCarouselModel());
    opticSuitShopByCategoryModel =
        createModel(context, () => OpticSuitShopByCategoryModel());
    opticSuitShopByBrandModel =
        createModel(context, () => OpticSuitShopByBrandModel());
    opticSuitRecommendedForYouModel =
        createModel(context, () => OpticSuitRecommendedForYouModel());
    opticSuitNewArrivalsModel =
        createModel(context, () => OpticSuitNewArrivalsModel());
    opticSuitBestSellersModel =
        createModel(context, () => OpticSuitBestSellersModel());
    opticSuitCustomerReviewsModel =
        createModel(context, () => OpticSuitCustomerReviewsModel());
    opticSuitWhyChooseUsModel =
        createModel(context, () => OpticSuitWhyChooseUsModel());
  }

  @override
  void dispose() {
    opticSuitHomeHeaderModel.dispose();
    opticSuitPromoCarouselModel.dispose();
    opticSuitShopByCategoryModel.dispose();
    opticSuitShopByBrandModel.dispose();
    opticSuitRecommendedForYouModel.dispose();
    opticSuitNewArrivalsModel.dispose();
    opticSuitBestSellersModel.dispose();
    opticSuitCustomerReviewsModel.dispose();
    opticSuitWhyChooseUsModel.dispose();
  }
}
