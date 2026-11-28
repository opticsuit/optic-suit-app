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

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textFieldTextController?.dispose();
  }
}
