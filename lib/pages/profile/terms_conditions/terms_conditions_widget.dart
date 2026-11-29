import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/index.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'terms_conditions_model.dart';
export 'terms_conditions_model.dart';

/// FlutterFlow design settings
/// - Page name: TermsConditionsPage
/// - Background: #FFFFFF
/// - AppBar title: Terms & Conditions
/// - Section headings: Poppins, 18 px, Semi Bold, #1F3A87
/// - Body text: Poppins, 14 px, Regular, #4B5563
/// - Line height: 1.5
/// - Horizontal padding: 20 px
/// - Section spacing: 20–24 px
/// - Layout: Scaffold → AppBar → SafeArea → SingleChildScrollView → Padding →
/// Column# Terms & Conditions
///
/// **Last Updated: 19 October 2026**
///
/// Please read these Terms & Conditions carefully before using the Optic Suit
/// website or app, or placing an order.
///
/// ## 1. General
///
/// These Terms & Conditions govern your use of the Optic Suit website and app
/// and the purchase of our products. Optic Suit may update these terms from
/// time to time. Updated terms will be published on our website or app with a
/// revised date. Your rights under applicable law will not be affected by
/// these updates.
///
/// ## 2. Products & Pricing
///
/// We strive to ensure that product descriptions, specifications, images, and
/// prices are accurate. Product images are for illustration purposes, and
/// actual colours may vary slightly due to screen settings or manufacturer
/// updates.
///
/// Prices and product availability may change. Promotional offers are valid
/// only for the specified period and subject to their stated conditions.
///
/// ## 3. Orders & Payment
///
/// Placing an order indicates your intention to purchase. Orders are subject
/// to product availability and confirmation. Payments must be made using the
/// payment methods available at checkout.
///
/// - **Cash on Delivery (COD)** is available only for frame-only orders,
/// subject to delivery serviceability and availability.
/// - COD is not available for frame-and-lens orders. These orders must be
/// paid online at checkout.
/// - COD is not available for contact lens orders. Contact lens orders must
/// be paid online at checkout.
/// - Additional delivery charges may apply to certain locations. Applicable
/// charges will be shown before order confirmation.
///
/// ## 4. Shipping & Delivery
///
/// We offer shipping across India, subject to service availability. Estimated
/// delivery times may vary depending on location, courier operations,
/// weather, and other unforeseen circumstances. We will make reasonable
/// efforts to assist customers with delivery issues. Your statutory rights
/// remain unaffected.
///
/// ## 5. Returns & Exchanges
///
/// - Exchanges may be considered for damaged, defective, incorrect products,
/// or approved size/fit issues.
/// - Exchange requests must be submitted within **7 days of delivery**.
/// - Products must be unused and returned with their original packaging,
/// invoice, and accessories, where applicable.
/// - Products damaged through misuse, accidental damage, scratches, or normal
/// wear and tear may not qualify for exchange.
/// - Prescription eyewear, prescription lenses, contact lenses, and
/// customised products are not eligible for return or exchange except where
/// permitted by applicable law, or where the product is defective or
/// incorrectly supplied.
/// - If an approved exchange product costs more, the customer must pay the
/// difference.
/// - If the replacement product costs less, the difference will not be
/// refunded unless required by applicable law or agreed by Optic Suit.
/// - COD orders are not eligible for cash refunds under the standard exchange
/// policy. Any refund required by applicable law will be handled accordingly.
/// - All exchange requests are subject to verification and inspection by
/// Optic Suit.
///
/// Please contact customer support for instructions before returning a
/// product.
///
/// ## 6. Contact Lens Policy
///
/// Contact lenses are hygiene-sensitive products and are supplied in sealed,
/// original packaging. Customers should carefully verify the lens power,
/// type, quantity, and product details before placing an order.
///
/// - COD is not available for contact lens orders. Payment must be made
/// online at checkout.
/// - Contact lenses cannot be returned or exchanged once opened or unsealed,
/// except where required by applicable law or where a product is defective or
/// incorrectly supplied.
/// - Eligible issues, including damaged, defective, incorrect, or incorrectly
/// supplied power/type, must be reported within **7 days of delivery**.
/// - Keep the box, seal, packaging, invoice, and accessories intact while
/// reporting an issue.
/// - Opened, used, damaged, scratched, or contaminated contact lenses may not
/// qualify for return or exchange, subject to applicable law.
/// - Customers are responsible for providing accurate prescription/power
/// details when placing an order.
/// - Optic Suit cannot guarantee suitability where incorrect prescription
/// details have been provided by the customer.
/// - Contact lenses should be used only as advised by a qualified eye-care
/// professional and according to the manufacturer's instructions.
/// - Customers may be asked to provide photographs, packaging details, or
/// other information to help verify a reported issue.
/// - All requests are subject to verification and applicable consumer
/// protection requirements.
///
/// ## 7. Limitation of Liability
///
/// To the extent permitted by applicable law, Optic Suit is not liable for
/// indirect or consequential losses arising from the use of our website, app,
/// or products. Nothing in these terms excludes liability that cannot legally
/// be excluded or limits any consumer rights available under applicable law.
///
/// ## 8. Privacy & Data Protection
///
/// Personal information is handled in accordance with our Privacy Policy and
/// applicable data protection laws. We take reasonable measures to protect
/// customer information and support secure transactions.
///
/// ## 9. Governing Law & Disputes
///
/// These Terms & Conditions are governed by the laws of India. Disputes will
/// be handled by the competent courts or authorities having jurisdiction
/// under applicable law. Nothing in these terms removes any consumer remedies
/// available under Indian law.
///
/// ## 10. Contact Us
///
/// For questions about these Terms & Conditions, orders, delivery, returns,
/// or exchanges, please contact Optic Suit through the customer support
/// details available on our website or app.
class TermsConditionsWidget extends StatefulWidget {
  const TermsConditionsWidget({super.key});

  static String routeName = 'TermsConditions';
  static String routePath = 'terms-and-conditions';

  @override
  State<TermsConditionsWidget> createState() => _TermsConditionsWidgetState();
}

class _TermsConditionsWidgetState extends State<TermsConditionsWidget> {
  late TermsConditionsModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TermsConditionsModel());

    logFirebaseEvent('screen_view',
        parameters: {'screen_name': 'TermsConditions'});
    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          automaticallyImplyLeading: true,
          leading: FlutterFlowIconButton(
            buttonSize: 40.0,
            icon: Icon(
              Icons.arrow_back,
              color: Color(0xFF0F172A),
              size: 24.0,
            ),
            onPressed: () async {
              logFirebaseEvent('TERMS_CONDITIONS_PAGE_IconButton_ON_TAP');
              logFirebaseEvent('IconButton_navigate_back');
              context.safePop();
            },
          ),
          title: Text(
            'Terms & Conditions',
            style: TextStyle(
              color: Color(0xFF0F172A),
              fontWeight: FontWeight.w600,
              fontSize: 17.0,
            ),
          ),
          actions: [],
          centerTitle: false,
          elevation: 0.0,
        ),
        body: SafeArea(
          top: true,
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: SingleChildScrollView(
              primary: false,
              child: Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 0.0),
                    child: Text(
                      '1. General',
                      style: FlutterFlowTheme.of(context).titleSmall.override(
                            font: GoogleFonts.inter(
                              fontWeight: FontWeight.bold,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .titleSmall
                                  .fontStyle,
                            ),
                            color: Color(0xFF0F172A),
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.bold,
                            fontStyle: FlutterFlowTheme.of(context)
                                .titleSmall
                                .fontStyle,
                          ),
                    ),
                  ),
                  Text(
                    'These Terms & Conditions govern your use of the Optic Suit website and the purchase of our products. Optic Suit reserves the right to update these Terms & Conditions at any time without prior notice. Any changes become effective immediately upon publication on this website.',
                    style: FlutterFlowTheme.of(context).labelLarge.override(
                          font: GoogleFonts.inter(
                            fontWeight: FlutterFlowTheme.of(context)
                                .labelLarge
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .labelLarge
                                .fontStyle,
                          ),
                          color: Color(0xFF5B6475),
                          letterSpacing: 0.0,
                          fontWeight: FlutterFlowTheme.of(context)
                              .labelLarge
                              .fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).labelLarge.fontStyle,
                          lineHeight: 1.6,
                        ),
                  ),
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 0.0),
                    child: Text(
                      '2. Products & Pricing',
                      style: FlutterFlowTheme.of(context).titleSmall.override(
                            font: GoogleFonts.inter(
                              fontWeight: FontWeight.bold,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .titleSmall
                                  .fontStyle,
                            ),
                            color: Color(0xFF0F172A),
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.bold,
                            fontStyle: FlutterFlowTheme.of(context)
                                .titleSmall
                                .fontStyle,
                          ),
                    ),
                  ),
                  Text(
                    'We strive to ensure that all product descriptions, specifications, images and prices are accurate. Product images are for illustration purposes only and actual colours may vary slightly due to screen settings or manufacturer updates.\nPrices are subject to change without prior notice. Promotional offers are valid only for the specified period. Product availability is subject to stock.',
                    style: FlutterFlowTheme.of(context).labelLarge.override(
                          font: GoogleFonts.inter(
                            fontWeight: FlutterFlowTheme.of(context)
                                .labelLarge
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .labelLarge
                                .fontStyle,
                          ),
                          color: Color(0xFF5B6475),
                          letterSpacing: 0.0,
                          fontWeight: FlutterFlowTheme.of(context)
                              .labelLarge
                              .fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).labelLarge.fontStyle,
                          lineHeight: 1.6,
                        ),
                  ),
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 0.0),
                    child: Text(
                      '3. Orders & Payment',
                      style: FlutterFlowTheme.of(context).titleSmall.override(
                            font: GoogleFonts.inter(
                              fontWeight: FontWeight.bold,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .titleSmall
                                  .fontStyle,
                            ),
                            color: Color(0xFF0F172A),
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.bold,
                            fontStyle: FlutterFlowTheme.of(context)
                                .titleSmall
                                .fontStyle,
                          ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(8.0, 0.0, 0.0, 0.0),
                    child: Text(
                      'Placing an order confirms your intent to purchase. Orders are accepted subject to product availability. Payments must be completed using the secure payment methods available at checkout.\n• Cash on Delivery (COD) is available only for frame-only orders, subject to serviceability and availability in the customer\'s location.\n• COD is not available for orders that include lenses along with a frame. Frame + Lens orders must be paid online at the time of placing the order.\n• COD is not available for contact lens orders. Contact lens orders must be paid online at the time of placing the order.\n• Additional delivery charges may apply for certain locations. Any applicable charges will be displayed before order confirmation.',
                      style: FlutterFlowTheme.of(context).labelLarge.override(
                            font: GoogleFonts.inter(
                              fontWeight: FlutterFlowTheme.of(context)
                                  .labelLarge
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .labelLarge
                                  .fontStyle,
                            ),
                            color: Color(0xFF5B6475),
                            letterSpacing: 0.0,
                            fontWeight: FlutterFlowTheme.of(context)
                                .labelLarge
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .labelLarge
                                .fontStyle,
                            lineHeight: 1.6,
                          ),
                    ),
                  ),
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 0.0),
                    child: Text(
                      '4. Shipping & Delivery',
                      style: FlutterFlowTheme.of(context).titleSmall.override(
                            font: GoogleFonts.inter(
                              fontWeight: FontWeight.bold,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .titleSmall
                                  .fontStyle,
                            ),
                            color: Color(0xFF0F172A),
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.bold,
                            fontStyle: FlutterFlowTheme.of(context)
                                .titleSmall
                                .fontStyle,
                          ),
                    ),
                  ),
                  Text(
                    'We offer shipping across India. Estimated delivery times may vary depending on your location, courier services, or unforeseen circumstances. Optic Suit is not responsible for delays caused by third-party courier partners, natural disasters, or other unavoidable events.',
                    style: FlutterFlowTheme.of(context).labelLarge.override(
                          font: GoogleFonts.inter(
                            fontWeight: FlutterFlowTheme.of(context)
                                .labelLarge
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .labelLarge
                                .fontStyle,
                          ),
                          color: Color(0xFF5B6475),
                          letterSpacing: 0.0,
                          fontWeight: FlutterFlowTheme.of(context)
                              .labelLarge
                              .fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).labelLarge.fontStyle,
                          lineHeight: 1.6,
                        ),
                  ),
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 0.0),
                    child: Text(
                      '5. Returns & Exchanges',
                      style: FlutterFlowTheme.of(context).titleSmall.override(
                            font: GoogleFonts.inter(
                              fontWeight: FontWeight.bold,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .titleSmall
                                  .fontStyle,
                            ),
                            color: Color(0xFF0F172A),
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.bold,
                            fontStyle: FlutterFlowTheme.of(context)
                                .titleSmall
                                .fontStyle,
                          ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(8.0, 0.0, 0.0, 0.0),
                    child: Text(
                      '• Exchange is available only for damaged, defective, incorrect products or approved size/fit issues.\n• Exchange requests must be made within 7 days of delivery.\n• Products must be unused and returned with original packaging, invoice and accessories.\n• Products damaged due to misuse, scratches, accidental damage or normal wear & tear are not eligible for exchange.\n• Prescription eyewear, prescription lenses, contact lenses and customised products are not eligible for exchange unless defective or delivered incorrectly.\n• If the exchange product is of higher value, the customer must pay the difference.\n• No refund will be provided if the exchanged product is of lower value.\n• Cash refunds are not available for Cash on Delivery (COD) orders.\n• All exchange requests are subject to product inspection and approval by Optic Suit.',
                      style: FlutterFlowTheme.of(context).labelLarge.override(
                            font: GoogleFonts.inter(
                              fontWeight: FlutterFlowTheme.of(context)
                                  .labelLarge
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .labelLarge
                                  .fontStyle,
                            ),
                            color: Color(0xFF5B6475),
                            letterSpacing: 0.0,
                            fontWeight: FlutterFlowTheme.of(context)
                                .labelLarge
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .labelLarge
                                .fontStyle,
                            lineHeight: 1.6,
                          ),
                    ),
                  ),
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 0.0),
                    child: Text(
                      '6. Contact Lens',
                      style: FlutterFlowTheme.of(context).titleSmall.override(
                            font: GoogleFonts.inter(
                              fontWeight: FontWeight.bold,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .titleSmall
                                  .fontStyle,
                            ),
                            color: Color(0xFF0F172A),
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.bold,
                            fontStyle: FlutterFlowTheme.of(context)
                                .titleSmall
                                .fontStyle,
                          ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(8.0, 0.0, 0.0, 0.0),
                    child: Text(
                      'Contact lenses are hygiene-sensitive products and are supplied only in sealed, original packaging. Customers are advised to check the lens power, type, quantity and product details carefully before placing an order.\n• Cash on Delivery (COD) is not available for contact lens orders. Contact lens orders must be paid online at the time of placing the order.\n• Contact lenses are not eligible for return or exchange once the package has been opened or the seal has been broken.\n• Returns or exchanges may be considered only if the product is damaged, defective, incorrect or delivered in a different power/type than ordered.\n• Any issue with the product must be reported within 7 days of delivery.\n• The contact lens box, seal, packaging, invoice and other accessories must be kept intact for an eligible return or exchange.\n• Opened, used, damaged, scratched or contaminated contact lenses are not eligible for return or exchange.\n• Customers are responsible for providing the correct prescription/power and other required lens details while placing the order.\n• Optic Suit is not responsible for incorrect prescription details entered or provided by the customer.\n• Customers should use contact lenses only as advised by a qualified eye-care professional and follow the manufacturer\'s usage and care instructions.\n• For any defective or incorrect contact lens product, customers may be required to provide photographs, packaging details or other information for verification.\n• All contact lens return or exchange requests are subject to inspection and approval by Optic Suit.',
                      style: FlutterFlowTheme.of(context).labelLarge.override(
                            font: GoogleFonts.inter(
                              fontWeight: FlutterFlowTheme.of(context)
                                  .labelLarge
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .labelLarge
                                  .fontStyle,
                            ),
                            color: Color(0xFF5B6475),
                            letterSpacing: 0.0,
                            fontWeight: FlutterFlowTheme.of(context)
                                .labelLarge
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .labelLarge
                                .fontStyle,
                            lineHeight: 1.6,
                          ),
                    ),
                  ),
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 0.0),
                    child: Text(
                      '7. Limitation of Liability',
                      style: FlutterFlowTheme.of(context).titleSmall.override(
                            font: GoogleFonts.inter(
                              fontWeight: FontWeight.bold,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .titleSmall
                                  .fontStyle,
                            ),
                            color: Color(0xFF0F172A),
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.bold,
                            fontStyle: FlutterFlowTheme.of(context)
                                .titleSmall
                                .fontStyle,
                          ),
                    ),
                  ),
                  Text(
                    'Optic Suit shall not be liable for any indirect, incidental, special or consequential damages arising from the use of our website or products. Our maximum liability shall not exceed the purchase price of the product.',
                    style: FlutterFlowTheme.of(context).labelLarge.override(
                          font: GoogleFonts.inter(
                            fontWeight: FlutterFlowTheme.of(context)
                                .labelLarge
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .labelLarge
                                .fontStyle,
                          ),
                          color: Color(0xFF5B6475),
                          letterSpacing: 0.0,
                          fontWeight: FlutterFlowTheme.of(context)
                              .labelLarge
                              .fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).labelLarge.fontStyle,
                          lineHeight: 1.6,
                        ),
                  ),
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 0.0),
                    child: Text(
                      '8. Privacy & Data Protection',
                      style: FlutterFlowTheme.of(context).titleSmall.override(
                            font: GoogleFonts.inter(
                              fontWeight: FontWeight.bold,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .titleSmall
                                  .fontStyle,
                            ),
                            color: Color(0xFF0F172A),
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.bold,
                            fontStyle: FlutterFlowTheme.of(context)
                                .titleSmall
                                .fontStyle,
                          ),
                    ),
                  ),
                  InkWell(
                    splashColor: Colors.transparent,
                    focusColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    onTap: () async {
                      logFirebaseEvent('TERMS_CONDITIONS_PAGE_RichText_ON_TAP');
                      logFirebaseEvent('RichText_navigate_to');

                      context.pushNamed(PrivacyPolicyWidget.routeName);
                    },
                    child: RichText(
                      textScaler: MediaQuery.of(context).textScaler,
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text:
                                'Your personal information is handled in accordance with our ',
                            style: TextStyle(),
                          ),
                          TextSpan(
                            text: 'Privacy Policy',
                            style: TextStyle(
                              color: Color(0xFF1E3A8A),
                              decoration: TextDecoration.underline,
                            ),
                          ),
                          TextSpan(
                            text:
                                '. We are committed to protecting customer data and ensuring secure online transactions.',
                            style: TextStyle(),
                          )
                        ],
                        style: FlutterFlowTheme.of(context).labelLarge.override(
                              font: GoogleFonts.inter(
                                fontWeight: FlutterFlowTheme.of(context)
                                    .labelLarge
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .labelLarge
                                    .fontStyle,
                              ),
                              color: Color(0xFF5B6475),
                              letterSpacing: 0.0,
                              fontWeight: FlutterFlowTheme.of(context)
                                  .labelLarge
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .labelLarge
                                  .fontStyle,
                              lineHeight: 1.6,
                            ),
                      ),
                    ),
                  ),
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 0.0),
                    child: Text(
                      '9. Governing Law',
                      style: FlutterFlowTheme.of(context).titleSmall.override(
                            font: GoogleFonts.inter(
                              fontWeight: FontWeight.bold,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .titleSmall
                                  .fontStyle,
                            ),
                            color: Color(0xFF0F172A),
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.bold,
                            fontStyle: FlutterFlowTheme.of(context)
                                .titleSmall
                                .fontStyle,
                          ),
                    ),
                  ),
                  Text(
                    'These Terms & Conditions shall be governed by the laws of India. Any disputes shall be subject to the exclusive jurisdiction of the competent courts in India.',
                    style: FlutterFlowTheme.of(context).labelLarge.override(
                          font: GoogleFonts.inter(
                            fontWeight: FlutterFlowTheme.of(context)
                                .labelLarge
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .labelLarge
                                .fontStyle,
                          ),
                          color: Color(0xFF5B6475),
                          letterSpacing: 0.0,
                          fontWeight: FlutterFlowTheme.of(context)
                              .labelLarge
                              .fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).labelLarge.fontStyle,
                          lineHeight: 1.6,
                        ),
                  ),
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 0.0),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Color(0xFFE8EEFB),
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(16.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              'Contact Us',
                              style: FlutterFlowTheme.of(context)
                                  .titleSmall
                                  .override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FontWeight.bold,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontStyle,
                                    ),
                                    color: Color(0xFF0F172A),
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.bold,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                  ),
                            ),
                            InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                logFirebaseEvent(
                                    'TERMS_CONDITIONS_PAGE_Text_ON_TAP');
                                logFirebaseEvent('Text_custom_action');
                                await actions.openSupportLink(
                                  context,
                                  'tel:+919847822555',
                                );
                              },
                              child: Text(
                                '+91 9847822555',
                                style: FlutterFlowTheme.of(context)
                                    .labelLarge
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .labelLarge
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .labelLarge
                                            .fontStyle,
                                      ),
                                      color: Color(0xFF1E3A8A),
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .labelLarge
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelLarge
                                          .fontStyle,
                                    ),
                              ),
                            ),
                            InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                logFirebaseEvent(
                                    'TERMS_CONDITIONS_PAGE_Text_ON_TAP');
                                logFirebaseEvent('Text_custom_action');
                                await actions.openSupportLink(
                                  context,
                                  'mailto:support@opticsuit.com',
                                );
                              },
                              child: Text(
                                'support@opticsuit.com',
                                style: FlutterFlowTheme.of(context)
                                    .labelLarge
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .labelLarge
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .labelLarge
                                            .fontStyle,
                                      ),
                                      color: Color(0xFF1E3A8A),
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .labelLarge
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelLarge
                                          .fontStyle,
                                    ),
                              ),
                            ),
                          ].divide(SizedBox(height: 8.0)),
                        ),
                      ),
                    ),
                  ),
                ].divide(SizedBox(height: 8.0)),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
