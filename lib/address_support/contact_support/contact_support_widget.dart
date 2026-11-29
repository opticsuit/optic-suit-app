import '/components/contact_row_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'contact_support_model.dart';
export 'contact_support_model.dart';

/// # AL-FARABI E-COMMERCE APP
/// ## Contact Support Page – Detailed Design Plan
///
/// ### 1.
///
/// Page Overview
///
/// - Page Name: ContactSupportPage
/// - Platform: FlutterFlow Mobile App
/// - Design Style: Clean, Minimal, Modern E-commerce UI
/// - Font Family: Poppins
/// - Primary Color: #1F3A87
/// - Light Theme: #E9EFEA
/// - Page Background: #F0F0F0
/// - Card Background: #FFFFFF
/// - Primary Text: #222222
/// - Secondary Text: #777777
/// - Border Color: #D9DEE7
///
/// ### 2. Page Layout
///
/// - Widget: Scaffold
/// - Background Color: #F0F0F0
/// - Body: SingleChildScrollView
/// - Scroll Direction: Vertical
/// - Horizontal Padding: 20 px
/// - Top Padding: 20 px
/// - Bottom Padding: 24 px
/// - Content Alignment: Center
/// - Avoid unnecessary empty space.
/// - Ensure the page is responsive on different mobile screen sizes.
///
/// ### 3. AppBar Component
///
/// Widget: AppBar
///
/// - Height: 56 px
/// - Background Color: #E9EFEA
/// - Elevation: 0
/// - Leading Icon: arrow_back_ios_new
/// - Icon Size: 22 px
/// - Icon Color: #1F3A87
/// - Title: Contact Support
/// - Font Family: Poppins
/// - Font Size: 20 px
/// - Font Weight: SemiBold (600)
/// - Title Color: #1F3A87
/// - Title Alignment: Left
/// - Back Action: Navigate back to the previous page.
///
/// ### 4. Introduction / Welcome Card
///
/// Create a white rounded card below the AppBar.
///
/// Container:
/// - Width: Full available width
/// - Height: Auto
/// - Background Color: #FFFFFF
/// - Border Radius: 16 px
/// - Border: None
/// - Padding: 20 px
/// - Alignment: Center
/// - Bottom Spacing: 20 px
///
/// Headset Icon:
/// - Icon Name: headset
/// - Size: 36 px
/// - Color: #1F3A87
/// - Icon Container: 72 × 72 px
/// - Icon Container Background: #E9EFEA
/// - Icon Container Radius: 36 px
/// - Alignment: Center
///
/// Heading:
/// - Text: How can we help you?
/// - Font Family: Poppins
/// - Font Size: 18 px
/// - Font Weight: SemiBold (600)
/// - Color: #222222
/// - Alignment: Center
/// - Top Spacing: 12 px
///
/// Description:
/// - Text: Choose a contact method and our support team will assist you.
/// - Font Size: 13 px
/// - Font Weight: Regular (400)
/// - Color: #777777
/// - Text Alignment: Center
/// - Line Height: 1.4
/// - Top Spacing: 6 px
///
/// ### 5. Contact Options Section
///
/// Section Heading:
/// - Text: Contact Us
/// - Font Size: 18 px
/// - Font Weight: SemiBold
/// - Color: #1F3A87
/// - Font Family: Poppins
/// - Bottom Spacing: 12 px
///
/// Create one white container with three contact rows.
///
/// Contact Container:
/// - Width: Full available width
/// - Height: Auto
/// - Background Color: #FFFFFF
/// - Border Radius: 16 px
/// - Padding: 12 px
/// - Border: None
///
/// Each Contact Row:
/// - Width: Full
/// - Minimum Height: 72 px
/// - Layout: Row
/// - Cross Axis Alignment: Center
/// - Horizontal Gap: 12 px
/// - Padding: 8 px
/// - Background: #FFFFFF
///
/// Icon Container:
/// - Width: 48 px
/// - Height: 48 px
/// - Border Radius: 12 px
/// - Background Color: #E9EFEA
/// - Icon Size: 24 px
/// - Icon Color: #1F3A87
/// - Alignment: Center
///
/// Text Column:
/// - Main Text Font Size: 14 px
/// - Main Text Font Weight: Medium (500)
/// - Main Text Color: #222222
/// - Description Font Size: 12 px
/// - Description Font Weight: Regular (400)
/// - Description Color: #777777
/// - Main Text to Description Gap: 4 px
///
/// Trailing Icon:
/// - Icon Name: chevron_right
/// - Size: 20 px
/// - Color: #819B98
///
/// Spacing Between Rows:
/// - 8 px
///
/// Add a Divider between rows:
/// - Color: #E5E7EB
/// - Height: 1 px
/// - Left and Right Spacing: 8 px
///
/// ### 6. WhatsApp Support Component
///
/// Row Title:
/// - Text: WhatsApp Support
///
/// Description:
/// - Text: Chat with our support team
///
/// Leading Icon:
/// - Icon Name: message_circle
/// - Size: 24 px
/// - Color: #1F3A87
/// - Background: #E9EFEA
///
/// Trailing Icon:
/// - Icon Name: chevron_right
/// - Size: 20 px
///
/// Interaction:
/// - Entire row must be clickable.
/// - Configure an Open URL action using the official support WhatsApp link.
/// - Use the verified support phone number in international format.
/// - Example URL format: https://wa.me/COUNTRYCODENUMBER
/// - Replace the placeholder with the actual verified number before enabling
/// the action.
/// - Do not use a personal number without authorization.
///
/// ### 7. Call Us Component
///
/// Row Title:
/// - Text: Call Us
///
/// Description:
/// - Text: Speak directly with our support team
///
/// Leading Icon:
/// - Icon Name: phone
/// - Size: 24 px
/// - Color: #1F3A87
/// - Background: #E9EFEA
///
/// Trailing Icon:
/// - Icon Name: chevron_right
/// - Size: 20 px
///
/// Interaction:
/// - Entire row must be clickable.
/// - Configure an Open URL action using the tel: scheme.
/// - Example format: tel:+COUNTRYCODEPHONENUMBER
/// - Replace the placeholder with the verified official support number.
/// - Open the device dialer when the user taps this row.
///
/// ### 8. Email Support Component
///
/// Row Title:
/// - Text: Email Support
///
/// Description:
/// - Text: Send us your questions by email
///
/// Leading Icon:
/// - Icon Name: mail
/// - Size: 24 px
/// - Color: #1F3A87
/// - Background: #E9EFEA
///
/// Trailing Icon:
/// - Icon Name: chevron_right
/// - Size: 20 px
///
/// Interaction:
/// - Entire row must be clickable.
/// - Configure an Open URL action using the mailto: scheme.
/// - Example format: mailto:support@example.com
/// - Replace the example with the verified official support email.
/// - Open the user's default email application.
///
/// ### 9. Support Availability Section (Optional)
///
/// Add this component only when the business has confirmed its support hours.
///
/// Container:
/// - Width: Full available width
/// - Background Color: #FFFFFF
/// - Border Radius: 12 px
/// - Padding: 16 px
/// - Top Spacing: 16 px
///
/// Icon:
/// - Icon Name: clock
/// - Size: 22 px
/// - Color: #1F3A87
///
/// Heading:
/// - Text: Support Hours
/// - Font Size: 15 px
/// - Font Weight: SemiBold
/// - Color: #222222
///
/// Supporting Text:
/// - Display the verified business support days and hours.
/// - Font Size: 13 px
/// - Color: #777777
///
/// Do not display invented working hours or claim 24/7 availability.
///
/// ### 10. Bottom Information Text
///
/// Text:
/// Need help with an order? Keep your order ID ready when contacting our
/// support team.
///
/// - Font Family: Poppins
/// - Font Size: 12 px
/// - Font Weight: Regular
/// - Text Color: #777777
/// - Text Alignment: Center
/// - Line Height: 1.4
/// - Top Spacing: 20 px
/// - Bottom Spacing: 12 px
///
/// ### 11. Complete Widget Tree
///
/// Scaffold
/// - AppBar
///   - Back Icon
///   - Text: Contact Support
/// - SingleChildScrollView
///   - Padding: 20 px
///   - Column
///     - Welcome Card
///       - Icon Container
///         - Headset Icon
///       - Text: How can we help you?
///       - Text: Description
///     - Text: Contact Us
///     - Contact Options Container
///       - WhatsApp Support Row
///       - Divider
///       - Call Us Row
///       - Divider
///       - Email Support Row
///     - Optional Support Hours Card
///     - Bottom Information Text
///
/// ### 12. Navigation and Functionality
///
/// - Back Icon: Navigate to the previous page.
/// - WhatsApp Row: Open official support WhatsApp chat.
/// - Call Row: Open the phone dialer with the official support number.
/// - Email Row: Open the default email application with the official support
/// email.
/// - Support Hours: Display verified business hours only.
/// - Contact methods should work only after their real destination details
/// are configured.
/// - Show a helpful fallback message if a contact application cannot be
/// opened.
/// - Ensure the page remains scrollable on small screens.
///
/// ### 13. Final Design Checklist
///
/// - Consistent AL-Farabi color theme.
/// - Same font family and typography as other app pages.
/// - Equal icon container sizes.
/// - Consistent spacing between contact rows.
/// - Clearly visible clickable areas.
/// - No duplicate FAQ section.
/// - No fake contact numbers or email addresses.
/// - Responsive layout with no overflow.
/// - Test WhatsApp, Call, Email and Back actions before marking the page
/// complete.lutterFlow Design Specifications
/// Component	Properties
/// Page Background	#F0F0F0
/// AppBar	Height 56 px, white background
/// Page Padding	20 px left and right
/// Welcome Card	Full width, padding 20 px, radius 16 px
/// Headset Icon	60 × 60 px white circle, icon color #1F3A87
/// Contact Card	White background, radius 12 px, border #E0E4E8
/// Contact Row	Minimum height 76 px, horizontal layout
/// Contact Icon Container	46 × 46 px, background #E9EFEA, radius 10 px
/// Main Heading	Poppins, 18 px, SemiBold, #1F3A87
/// Row Title	Poppins, 15 px, Medium, #222222
/// Description	Poppins, 12–13 px, Regular, #777777
/// Bottom Info Card	Background #E9EFEA, padding 14 px, radius 10 px
/// 2. Widget Tree
/// ContactSupportPage
///
///  AppBar — Back Arrow + Title
///  SingleChildScrollView
/// • Welcome Support Card
/// • Contact Us Heading
/// • Contact Options Container
/// – WhatsApp Support Row
/// – Call Us Row
/// – Email Support Row
///
/// • Order Help Information Card3. Button Actions
/// - WhatsApp Support: Open the official support WhatsApp chat.
/// - Call Us: Open the phone dialer with the support number.
/// - Email Support: Open the email app with the support email address.
/// - Back Arrow: Navigate back to the Help & Support page.
class ContactSupportWidget extends StatefulWidget {
  const ContactSupportWidget({
    super.key,
    this.topic,
    this.orderNumber,
  });

  final String? topic;
  final String? orderNumber;

  static String routeName = 'ContactSupport';
  static String routePath = 'contactSupport';

  @override
  State<ContactSupportWidget> createState() => _ContactSupportWidgetState();
}

class _ContactSupportWidgetState extends State<ContactSupportWidget> {
  late ContactSupportModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ContactSupportModel());

    logFirebaseEvent('screen_view',
        parameters: {'screen_name': 'ContactSupport'});
    _model.subjectInputTextController ??= TextEditingController();
    _model.subjectInputFocusNode ??= FocusNode();

    _model.messageInputTextController ??= TextEditingController();
    _model.messageInputFocusNode ??= FocusNode();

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
        backgroundColor: Color(0xFFF5F7FA),
        appBar: AppBar(
          backgroundColor: Colors.white,
          automaticallyImplyLeading: false,
          leading: FlutterFlowIconButton(
            buttonSize: 40.0,
            icon: Icon(
              Icons.chevron_left,
              color: Color(0xFF1F3A87),
              size: 22.0,
            ),
            onPressed: () async {
              logFirebaseEvent('CONTACT_SUPPORT_PAGE_IconButton_ON_TAP');
              logFirebaseEvent('IconButton_navigate_back');
              context.safePop();
            },
          ),
          title: Text(
            'Contact Support',
            style: FlutterFlowTheme.of(context).titleLarge.override(
                  font: GoogleFonts.inter(
                    fontWeight:
                        FlutterFlowTheme.of(context).titleLarge.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).titleLarge.fontStyle,
                  ),
                  color: Color(0xFF222222),
                  letterSpacing: 0.0,
                  fontWeight:
                      FlutterFlowTheme.of(context).titleLarge.fontWeight,
                  fontStyle: FlutterFlowTheme.of(context).titleLarge.fontStyle,
                ),
          ),
          actions: [],
          centerTitle: false,
          elevation: 0.0,
        ),
        body: SafeArea(
          top: true,
          child: ListView(
            padding: EdgeInsets.zero,
            primary: false,
            children: [
              Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: Color(0xFFEAF0FF),
                        borderRadius: BorderRadius.circular(18.0),
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(20.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment:
                              (FFMainAxisAlignment.start).flutterValue,
                          crossAxisAlignment:
                              (FFCrossAxisAlignment.center).flutterValue,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Container(
                              width: 56.0,
                              height: 56.0,
                              decoration: BoxDecoration(
                                color: Color(0xFF1F3A87),
                                borderRadius: BorderRadius.circular(9999.0),
                              ),
                              alignment: AlignmentDirectional(0.0, 0.0),
                              child: Icon(
                                Icons.headset_mic_rounded,
                                color: Colors.white,
                                size: 28.0,
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Column(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    (FFMainAxisAlignment.start).flutterValue,
                                crossAxisAlignment:
                                    (FFCrossAxisAlignment.start).flutterValue,
                                textBaseline: TextBaseline.alphabetic,
                                children: [
                                  Text(
                                    (widget!.orderNumber != null &&
                                                widget!.orderNumber != '') &&
                                            (widget!.orderNumber != '')
                                        ? 'Order #${widget!.orderNumber}'
                                        : 'We\'re Here to Help!',
                                    style: FlutterFlowTheme.of(context)
                                        .titleMedium
                                        .override(
                                          font: GoogleFonts.inter(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .titleMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleMedium
                                                    .fontStyle,
                                          ),
                                          color: Color(0xFF222222),
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .titleMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .titleMedium
                                                  .fontStyle,
                                        ),
                                  ),
                                  Text(
                                    'Our support team is ready to assist you with your eyewear needs.',
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.inter(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                          color: Color(0xFF606B7A),
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                          lineHeight: 1.4,
                                        ),
                                  ),
                                ].divide(SizedBox(height: 7.0)),
                              ),
                            ),
                          ].divide(SizedBox(width: 16.0)),
                        ),
                      ),
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          (widget!.topic != null && widget!.topic != '') &&
                                  (widget!.topic != '')
                              ? widget!.topic!
                              : 'Get in Touch',
                          style:
                              FlutterFlowTheme.of(context).titleMedium.override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .titleMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleMedium
                                          .fontStyle,
                                    ),
                                    color: Color(0xFF222222),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .titleMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleMedium
                                        .fontStyle,
                                  ),
                        ),
                        Form(
                          key: _model.formKey,
                          autovalidateMode: AutovalidateMode.disabled,
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment:
                                (FFMainAxisAlignment.start).flutterValue,
                            crossAxisAlignment:
                                (FFCrossAxisAlignment.center).flutterValue,
                            textBaseline: TextBaseline.alphabetic,
                            children: [
                              TextFormField(
                                controller: _model.subjectInputTextController,
                                focusNode: _model.subjectInputFocusNode,
                                obscureText: false,
                                decoration: InputDecoration(
                                  labelText: 'Subject',
                                  hintText: 'How can we help?',
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: Color(0x00000000),
                                      width: 1.0,
                                    ),
                                    borderRadius: const BorderRadius.only(
                                      topLeft: Radius.circular(4.0),
                                      topRight: Radius.circular(4.0),
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: Color(0x00000000),
                                      width: 1.0,
                                    ),
                                    borderRadius: const BorderRadius.only(
                                      topLeft: Radius.circular(4.0),
                                      topRight: Radius.circular(4.0),
                                    ),
                                  ),
                                  errorBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: Color(0x00000000),
                                      width: 1.0,
                                    ),
                                    borderRadius: const BorderRadius.only(
                                      topLeft: Radius.circular(4.0),
                                      topRight: Radius.circular(4.0),
                                    ),
                                  ),
                                  focusedErrorBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: Color(0x00000000),
                                      width: 1.0,
                                    ),
                                    borderRadius: const BorderRadius.only(
                                      topLeft: Radius.circular(4.0),
                                      topRight: Radius.circular(4.0),
                                    ),
                                  ),
                                  filled: true,
                                ),
                                style: TextStyle(),
                                maxLines: null,
                                validator: _model
                                    .subjectInputTextControllerValidator
                                    .asValidator(context),
                              ),
                              TextFormField(
                                controller: _model.messageInputTextController,
                                focusNode: _model.messageInputFocusNode,
                                obscureText: false,
                                decoration: InputDecoration(
                                  labelText: 'Message',
                                  hintText: 'Describe how we can help',
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: Color(0x00000000),
                                      width: 1.0,
                                    ),
                                    borderRadius: const BorderRadius.only(
                                      topLeft: Radius.circular(4.0),
                                      topRight: Radius.circular(4.0),
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: Color(0x00000000),
                                      width: 1.0,
                                    ),
                                    borderRadius: const BorderRadius.only(
                                      topLeft: Radius.circular(4.0),
                                      topRight: Radius.circular(4.0),
                                    ),
                                  ),
                                  errorBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: Color(0x00000000),
                                      width: 1.0,
                                    ),
                                    borderRadius: const BorderRadius.only(
                                      topLeft: Radius.circular(4.0),
                                      topRight: Radius.circular(4.0),
                                    ),
                                  ),
                                  focusedErrorBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: Color(0x00000000),
                                      width: 1.0,
                                    ),
                                    borderRadius: const BorderRadius.only(
                                      topLeft: Radius.circular(4.0),
                                      topRight: Radius.circular(4.0),
                                    ),
                                  ),
                                  filled: true,
                                ),
                                style: TextStyle(),
                                maxLines: 6,
                                minLines: 4,
                                validator: _model
                                    .messageInputTextControllerValidator
                                    .asValidator(context),
                              ),
                              FFButtonWidget(
                                onPressed: () async {
                                  logFirebaseEvent(
                                      'CONTACT_SUPPORT_PAGE_Button_ON_TAP');
                                  logFirebaseEvent('Button_validate_form');
                                  if (_model.formKey.currentState == null ||
                                      !_model.formKey.currentState!
                                          .validate()) {
                                    return;
                                  }
                                  logFirebaseEvent('Button_update_page_state');
                                  _model.emailLink = functions.supportEmailUrl(
                                      valueOrDefault<String>(
                                        widget!.topic,
                                        'Support',
                                      ),
                                      _model.subjectInputTextController.text,
                                      valueOrDefault<String>(
                                        widget!.orderNumber,
                                        'N/A',
                                      ),
                                      _model.messageInputTextController.text);
                                  safeSetState(() {});
                                  logFirebaseEvent('Button_custom_action');
                                  await actions.openSupportLink(
                                    context,
                                    _model.emailLink!,
                                  );
                                },
                                text: 'Submit',
                                options: FFButtonOptions(
                                  width: double.infinity,
                                  height: 48.0,
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 0.0),
                                  iconPadding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 0.0),
                                  color: FlutterFlowTheme.of(context).lensBlue,
                                  textStyle: TextStyle(
                                    color: Colors.white,
                                  ),
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                              ),
                              FFButtonWidget(
                                onPressed: () async {
                                  logFirebaseEvent(
                                      'CONTACT_SUPPORT_PAGE_Button_ON_TAP');
                                  logFirebaseEvent('Button_validate_form');
                                  if (_model.formKey.currentState == null ||
                                      !_model.formKey.currentState!
                                          .validate()) {
                                    return;
                                  }
                                  logFirebaseEvent('Button_update_page_state');
                                  _model.whatsAppLink =
                                      functions.supportWhatsAppUrl(
                                          valueOrDefault<String>(
                                            widget!.topic,
                                            'Support',
                                          ),
                                          _model
                                              .subjectInputTextController.text,
                                          valueOrDefault<String>(
                                            widget!.orderNumber,
                                            'N/A',
                                          ),
                                          _model
                                              .messageInputTextController.text);
                                  safeSetState(() {});
                                  logFirebaseEvent('Button_custom_action');
                                  await actions.openSupportLink(
                                    context,
                                    _model.whatsAppLink!,
                                  );
                                },
                                text: 'Send on WhatsApp',
                                options: FFButtonOptions(
                                  width: double.infinity,
                                  height: 48.0,
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 0.0),
                                  iconPadding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 0.0),
                                  color: Colors.transparent,
                                  textStyle: TextStyle(
                                    color:
                                        FlutterFlowTheme.of(context).lensBlue,
                                  ),
                                  elevation: 0.0,
                                  borderSide: BorderSide(
                                    color:
                                        FlutterFlowTheme.of(context).lensBlue,
                                    width: 1.0,
                                  ),
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                              ),
                            ].divide(SizedBox(height: 12.0)),
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            boxShadow: [
                              FlutterFlowTheme.of(context).designToken.shadow.sm
                            ],
                            borderRadius: BorderRadius.circular(14.0),
                            border: Border.all(
                              color: Color(0xFFE6EAF0),
                              width: 1.0,
                            ),
                          ),
                          child: wrapWithModel(
                            model: _model.contactRowModel1,
                            updateCallback: () => safeSetState(() {}),
                            child: ContactRowWidget(
                              icon: FaIcon(
                                FaIconData(const IconData(
                                    /* whatsappSquare */ 0xf40c,
                                    fontFamily: 'FontAwesomeBrands',
                                    fontPackage: 'font_awesome_flutter')),
                                color: Color(0xFF248A55),
                                size: 24.0,
                              ),
                              title: 'WhatsApp Support',
                              subtitle: 'Chat with our support team',
                              isLast: true,
                            ),
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(
                                blurRadius: 10.0,
                                color: Color(0x0D172B4D),
                                offset: Offset(
                                  0.0,
                                  3.0,
                                ),
                              )
                            ],
                            borderRadius: BorderRadius.circular(14.0),
                            border: Border.all(
                              color: Color(0xFFE6EAF0),
                              width: 1.0,
                            ),
                          ),
                          child: wrapWithModel(
                            model: _model.contactRowModel2,
                            updateCallback: () => safeSetState(() {}),
                            child: ContactRowWidget(
                              icon: Icon(
                                Icons.phone_rounded,
                                color: Color(0xFF1F3A87),
                                size: 24.0,
                              ),
                              title: 'Call Us',
                              subtitle: 'Speak directly with our support team',
                              isLast: true,
                            ),
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(
                                blurRadius: 10.0,
                                color: Color(0x0D172B4D),
                                offset: Offset(
                                  0.0,
                                  3.0,
                                ),
                              )
                            ],
                            borderRadius: BorderRadius.circular(14.0),
                            border: Border.all(
                              color: Color(0xFFE6EAF0),
                              width: 1.0,
                            ),
                          ),
                          child: wrapWithModel(
                            model: _model.contactRowModel3,
                            updateCallback: () => safeSetState(() {}),
                            child: ContactRowWidget(
                              icon: Icon(
                                Icons.mail_rounded,
                                color: Color(0xFF1F3A87),
                                size: 24.0,
                              ),
                              title: 'Email Support',
                              subtitle: 'Send us your questions by email',
                              isLast: true,
                            ),
                          ),
                        ),
                      ].divide(SizedBox(height: 12.0)),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: Color(0xFFE9EFEA),
                        borderRadius: BorderRadius.circular(14.0),
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(16.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment:
                              (FFMainAxisAlignment.start).flutterValue,
                          crossAxisAlignment:
                              (FFCrossAxisAlignment.center).flutterValue,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Container(
                              width: 44.0,
                              height: 44.0,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(9999.0),
                              ),
                              alignment: AlignmentDirectional(0.0, 0.0),
                              child: Icon(
                                Icons.schedule_rounded,
                                color: Color(0xFF2E7D4F),
                                size: 22.0,
                              ),
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment:
                                  (FFMainAxisAlignment.start).flutterValue,
                              crossAxisAlignment:
                                  (FFCrossAxisAlignment.start).flutterValue,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                Text(
                                  'Support Hours',
                                  style: FlutterFlowTheme.of(context)
                                      .bodyLarge
                                      .override(
                                        font: GoogleFonts.inter(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyLarge
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyLarge
                                                  .fontStyle,
                                        ),
                                        color: Color(0xFF222222),
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyLarge
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyLarge
                                            .fontStyle,
                                      ),
                                ),
                                Text(
                                  'Monday – Friday',
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        font: GoogleFonts.inter(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                        color: Color(0xFF606B63),
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                ),
                                Text(
                                  '9:00 AM – 6:00 PM',
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        font: GoogleFonts.inter(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                        color: Color(0xFF606B63),
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                ),
                              ].divide(SizedBox(height: 5.0)),
                            ),
                          ].divide(SizedBox(width: 14.0)),
                        ),
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12.0),
                        border: Border.all(
                          color: Color(0xFFE6EAF0),
                          width: 1.0,
                        ),
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(14.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment:
                              (FFMainAxisAlignment.start).flutterValue,
                          crossAxisAlignment:
                              (FFCrossAxisAlignment.start).flutterValue,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Icon(
                              Icons.info_outline_rounded,
                              color: Color(0xFF1F3A87),
                              size: 20.0,
                            ),
                            Expanded(
                              child: Text(
                                'Need help with an order? Keep your order ID ready when contacting our support team.',
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                      color: Color(0xFF606B7A),
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                      lineHeight: 1.4,
                                    ),
                              ),
                            ),
                          ].divide(SizedBox(width: 10.0)),
                        ),
                      ),
                    ),
                  ].divide(SizedBox(height: 20.0)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
