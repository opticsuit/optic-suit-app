import '/backend/api_requests/api_calls.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'chekout_widget.dart' show ChekoutWidget;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ChekoutModel extends FlutterFlowModel<ChekoutWidget> {
  ///  Local state fields for this page.

  String? selectedAddressId = '';

  bool? loadingAddress = true;

  bool? hasShippingAddress = false;

  String? deliveryName = '';

  String? deliveryPhone = '';

  String? deliveryStreet = '';

  String? deliveryAddress2 = '';

  String? deliveryCityStatePin = '';

  String? deliveryCountry = '';

  String? deliveryCountryCode = '';

  String? deliveryCity = '';

  String? deliveryState = '';

  String? deliveryPostcode = '';

  String? deliveryAddressError = '';

  String? customerEmail = '';

  bool? loadingCustomerProfile = true;

  String? customerProfileError = '';

  bool? loadingCart = true;

  bool? cartFailed = false;

  List<dynamic> cartItems = [];
  void addToCartItems(dynamic item) => cartItems.add(item);
  void removeFromCartItems(dynamic item) => cartItems.remove(item);
  void removeAtIndexFromCartItems(int index) => cartItems.removeAt(index);
  void insertAtIndexInCartItems(int index, dynamic item) =>
      cartItems.insert(index, item);
  void updateCartItemsAtIndex(int index, Function(dynamic) updateFn) =>
      cartItems[index] = updateFn(cartItems[index]);

  bool? loadingTotals = true;

  bool? totalsFailed = false;

  bool? totalsLoaded = false;

  String? totalsErrorMessage = '';

  bool? placingOrder = false;

  bool? orderPlaced = false;

  String? selectedPaymentMethod = 'cod';

  String? codOrderResponse = '';

  String? placedOrderNumber = '';

  String? checkoutFailureMessage = '';

  String? checkoutTotalSnapshot = '';

  String? checkoutPaymentMethod = '';

  String? cartSubtotal = '0.00';

  String? cartDiscount = '0.00';

  String? cartShipping = '0.00';

  String? cartCodCharge = '30.00';

  String? cartTax = '0.00';

  bool? hasTax = false;

  String? cartTotal = '0.00';

  String? currencySymbol = '₹';

  bool? onlinePaymentRequired = false;

  bool? waitingForPayment = false;

  bool? paymentNotCompleted = false;

  String? onlineOrderResponse = '';

  String? onlineOrderId = '';

  String? onlineRedirectUrl = '';

  bool? verifyingPayment = false;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Custom Action - getWooJwt] action in Chekout widget.
  String? checkoutAddressJwt;
  // Stores action output result for [Backend Call - API (WooGetProfile)] action in Chekout widget.
  ApiCallResponse? checkoutCustomerProfile;
  // Stores action output result for [Backend Call - API (GetShippingAddress)] action in Chekout widget.
  ApiCallResponse? checkoutShippingAddress;
  // Stores action output result for [Backend Call - API (GetCart)] action in Chekout widget.
  ApiCallResponse? checkoutCart;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textFieldTextController;
  String? Function(BuildContext, String?)? textFieldTextControllerValidator;
  // Stores action output result for [Custom Action - wooPlaceCodOrder] action in Button widget.
  String? codCheckoutResult;
  // Stores action output result for [Custom Action - wooPlaceOnlineOrder] action in Button widget.
  String? onlineCheckoutResult;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textFieldTextController?.dispose();
  }

  /// Action blocks.
  Future onResume(BuildContext context) async {
    if (waitingForPayment! && (onlineOrderId != '')) {
      logFirebaseEvent('onResume_action_block');
      await verifyOnlinePayment(context);
    }
  }

  Future openOnlinePayment(BuildContext context) async {
    bool? paymentBrowserOpened;

    logFirebaseEvent('openOnlinePayment_custom_action');
    paymentBrowserOpened = await actions.openSupportLink(
      context,
      onlineRedirectUrl!,
    );
    logFirebaseEvent('openOnlinePayment_update_page_state');
    waitingForPayment = true;
    updatePage(() {});
    logFirebaseEvent('openOnlinePayment_update_page_state');
    paymentNotCompleted = false;
    updatePage(() {});
  }

  Future verifyOnlinePayment(BuildContext context) async {
    String? onlineVerifyJwt;
    ApiCallResponse? onlineVerifyProfile;
    ApiCallResponse? onlineVerifyOrders;

    if (verifyingPayment! || (onlineOrderId == '')) {
      return;
    }
    logFirebaseEvent('verifyOnlinePayment_update_page_state');
    verifyingPayment = true;
    updatePage(() {});
    logFirebaseEvent('verifyOnlinePayment_custom_action');
    onlineVerifyJwt = await actions.getWooJwt(
      context,
    );
    if ((onlineVerifyJwt == null || onlineVerifyJwt == '') ||
        (onlineVerifyJwt == '')) {
      logFirebaseEvent('verifyOnlinePayment_update_page_state');
      verifyingPayment = false;
      updatePage(() {});
      logFirebaseEvent('verifyOnlinePayment_show_snack_bar');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Unable to verify payment. Please sign in and try again.',
            style: TextStyle(),
          ),
          duration: Duration(milliseconds: 4000),
        ),
      );
      return;
    }
    logFirebaseEvent('verifyOnlinePayment_backend_call');
    onlineVerifyProfile = await WooGetProfileCall.call(
      token: onlineVerifyJwt,
    );

    if ((onlineVerifyProfile?.succeeded ?? true)) {
      if (((int a0, int a1) {
        return a0 != 200 || (a1 != null) != true;
      }(
          (onlineVerifyProfile?.statusCode ?? 200),
          WooGetProfileCall.customerId(
            (onlineVerifyProfile?.jsonBody ?? ''),
          )!))!) {
        logFirebaseEvent('verifyOnlinePayment_update_page_state');
        verifyingPayment = false;
        updatePage(() {});
        logFirebaseEvent('verifyOnlinePayment_show_snack_bar');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Unable to verify payment. Please try again.',
              style: TextStyle(),
            ),
            duration: Duration(milliseconds: 4000),
          ),
        );
        return;
      }
      logFirebaseEvent('verifyOnlinePayment_backend_call');
      onlineVerifyOrders = await GetOrdersCall.call(
        token: onlineVerifyJwt,
        customerId: WooGetProfileCall.customerId(
          (onlineVerifyProfile?.jsonBody ?? ''),
        ),
      );

      if ((onlineVerifyOrders?.succeeded ?? true)) {
        logFirebaseEvent('verifyOnlinePayment_update_page_state');
        verifyingPayment = false;
        updatePage(() {});
        if (functions.wooOnlineOrderPaid(
            ((onlineVerifyOrders?.jsonBody ?? '')
                    .toList()
                    .map<WooOrderStruct?>(WooOrderStruct.maybeFromMap)
                    .toList() as Iterable<WooOrderStruct?>)
                .withoutNulls
                ?.toList(),
            onlineOrderId!)) {
          logFirebaseEvent('verifyOnlinePayment_update_app_state');
          FFAppState().cartBadgeCount = 0;
          updatePage(() {});
          logFirebaseEvent('verifyOnlinePayment_update_app_state');
          FFAppState().cartToken = '';
          updatePage(() {});
          logFirebaseEvent('verifyOnlinePayment_custom_action');
          await actions.clearWooCartToken(
            context,
          );
          logFirebaseEvent('verifyOnlinePayment_navigate_to');

          context.pushNamed(
            OrderSuccessWidget.routeName,
            queryParameters: {
              'orderId': serializeParam(
                onlineOrderId,
                ParamType.String,
              ),
              'orderTotal': serializeParam(
                checkoutTotalSnapshot,
                ParamType.String,
              ),
              'paymentMethod': serializeParam(
                'Razorpay',
                ParamType.String,
              ),
              'orderDate': serializeParam(
                dateTimeFormat(
                  "yMMMd",
                  getCurrentTimestamp,
                  locale: FFLocalizations.of(context).languageCode,
                ),
                ParamType.String,
              ),
              'itemSubtotal': serializeParam(
                functions.formatCheckoutMajorPrice(
                    cartSubtotal, currencySymbol),
                ParamType.String,
              ),
            }.withoutNulls,
          );
        } else {
          logFirebaseEvent('verifyOnlinePayment_update_page_state');
          waitingForPayment = false;
          updatePage(() {});
          logFirebaseEvent('verifyOnlinePayment_update_page_state');
          paymentNotCompleted = true;
          updatePage(() {});
        }
      } else {
        logFirebaseEvent('verifyOnlinePayment_update_page_state');
        verifyingPayment = false;
        updatePage(() {});
        logFirebaseEvent('verifyOnlinePayment_show_snack_bar');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Unable to verify payment. Please try again.',
              style: TextStyle(),
            ),
            duration: Duration(milliseconds: 4000),
          ),
        );
      }
    } else {
      logFirebaseEvent('verifyOnlinePayment_update_page_state');
      verifyingPayment = false;
      updatePage(() {});
      logFirebaseEvent('verifyOnlinePayment_show_snack_bar');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Unable to verify payment. Please try again.',
            style: TextStyle(),
          ),
          duration: Duration(milliseconds: 4000),
        ),
      );
    }
  }
}
