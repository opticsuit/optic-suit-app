import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:page_transition/page_transition.dart';
import 'package:provider/provider.dart';
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';

import '/auth/base_auth_user_provider.dart';

import '/main.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/lat_lng.dart';
import '/flutter_flow/place.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'serialization_util.dart';

import '/index.dart';

export 'package:go_router/go_router.dart';
export 'serialization_util.dart';

const kTransitionInfoKey = '__transition_info__';

GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

class AppStateNotifier extends ChangeNotifier {
  AppStateNotifier._();

  static AppStateNotifier? _instance;
  static AppStateNotifier get instance => _instance ??= AppStateNotifier._();

  BaseAuthUser? initialUser;
  BaseAuthUser? user;
  bool showSplashImage = true;
  String? _redirectLocation;

  /// Determines whether the app will refresh and build again when a sign
  /// in or sign out happens. This is useful when the app is launched or
  /// on an unexpected logout. However, this must be turned off when we
  /// intend to sign in/out and then navigate or perform any actions after.
  /// Otherwise, this will trigger a refresh and interrupt the action(s).
  bool notifyOnAuthChange = true;

  bool get loading => user == null || showSplashImage;
  bool get loggedIn => user?.loggedIn ?? false;
  bool get initiallyLoggedIn => initialUser?.loggedIn ?? false;
  bool get shouldRedirect => loggedIn && _redirectLocation != null;

  String getRedirectLocation() => _redirectLocation!;
  bool hasRedirect() => _redirectLocation != null;
  void setRedirectLocationIfUnset(String loc) => _redirectLocation ??= loc;
  void clearRedirectLocation() => _redirectLocation = null;

  /// Mark as not needing to notify on a sign in / out when we intend
  /// to perform subsequent actions (such as navigation) afterwards.
  void updateNotifyOnAuthChange(bool notify) => notifyOnAuthChange = notify;

  void update(BaseAuthUser newUser) {
    final shouldUpdate =
        user?.uid == null || newUser.uid == null || user?.uid != newUser.uid;
    initialUser ??= newUser;
    user = newUser;
    // Refresh the app on auth change unless explicitly marked otherwise.
    // No need to update unless the user has changed.
    if (notifyOnAuthChange && shouldUpdate) {
      notifyListeners();
    }
    // Once again mark the notifier as needing to update on auth change
    // (in order to catch sign in / out events).
    updateNotifyOnAuthChange(true);
  }

  void stopShowingSplashImage() {
    showSplashImage = false;
    notifyListeners();
  }
}

GoRouter createRouter(AppStateNotifier appStateNotifier) => GoRouter(
      initialLocation: '/',
      debugLogDiagnostics: true,
      refreshListenable: appStateNotifier,
      navigatorKey: appNavigatorKey,
      errorBuilder: (context, state) =>
          appStateNotifier.loggedIn ? NavBarPage() : SplashWidget(),
      routes: [
        FFRoute(
          name: '_initialize',
          path: '/',
          builder: (context, _) =>
              appStateNotifier.loggedIn ? NavBarPage() : SplashWidget(),
          routes: [
            FFRoute(
              name: SplashWidget.routeName,
              path: SplashWidget.routePath,
              builder: (context, params) => SplashWidget(),
            ),
            FFRoute(
              name: SignInWidget.routeName,
              path: SignInWidget.routePath,
              builder: (context, params) => SignInWidget(
                redirectTo: params.getParam(
                  'redirectTo',
                  ParamType.String,
                ),
              ),
            ),
            FFRoute(
              name: OnboardingSlideshowWidget.routeName,
              path: OnboardingSlideshowWidget.routePath,
              builder: (context, params) => OnboardingSlideshowWidget(),
            ),
            FFRoute(
              name: OnboardingCreateAccountWidget.routeName,
              path: OnboardingCreateAccountWidget.routePath,
              builder: (context, params) => OnboardingCreateAccountWidget(
                email: params.getParam(
                  'email',
                  ParamType.String,
                ),
              ),
            ),
            FFRoute(
                name: ProfileWidget.routeName,
                path: ProfileWidget.routePath,
                requireAuth: true,
                builder: (context, params) => params.isEmpty
                    ? NavBarPage(initialPage: 'Profile')
                    : NavBarPage(
                        initialPage: 'Profile',
                        page: ProfileWidget(),
                      )),
            FFRoute(
              name: EditProfileWidget.routeName,
              path: EditProfileWidget.routePath,
              requireAuth: true,
              builder: (context, params) => EditProfileWidget(),
            ),
            FFRoute(
              name: ChekoutPageWidget.routeName,
              path: ChekoutPageWidget.routePath,
              builder: (context, params) => ChekoutPageWidget(),
            ),
            FFRoute(
              name: ChekoutWidget.routeName,
              path: ChekoutWidget.routePath,
              builder: (context, params) => ChekoutWidget(),
            ),
            FFRoute(
              name: CartPageWidget.routeName,
              path: CartPageWidget.routePath,
              builder: (context, params) => CartPageWidget(),
            ),
            FFRoute(
              name: OrderTrackingPageWidget.routeName,
              path: OrderTrackingPageWidget.routePath,
              builder: (context, params) => OrderTrackingPageWidget(),
            ),
            FFRoute(
                name: ShopWidget.routeName,
                path: ShopWidget.routePath,
                builder: (context, params) => params.isEmpty
                    ? NavBarPage(initialPage: 'Shop')
                    : NavBarPage(
                        initialPage: 'Shop',
                        page: ShopWidget(),
                      )),
            FFRoute(
              name: MyOrdersPageWidget.routeName,
              path: MyOrdersPageWidget.routePath,
              builder: (context, params) => MyOrdersPageWidget(),
            ),
            FFRoute(
              name: MyeyetestbookingWidget.routeName,
              path: MyeyetestbookingWidget.routePath,
              builder: (context, params) => MyeyetestbookingWidget(),
            ),
            FFRoute(
              name: BookeyetestpageWidget.routeName,
              path: BookeyetestpageWidget.routePath,
              builder: (context, params) => BookeyetestpageWidget(),
            ),
            FFRoute(
              name: HelpSupporWidget.routeName,
              path: HelpSupporWidget.routePath,
              builder: (context, params) => HelpSupporWidget(),
            ),
            FFRoute(
              name: ContactSupportWidget.routeName,
              path: ContactSupportWidget.routePath,
              builder: (context, params) => ContactSupportWidget(
                topic: params.getParam(
                  'topic',
                  ParamType.String,
                ),
                orderNumber: params.getParam(
                  'orderNumber',
                  ParamType.String,
                ),
              ),
            ),
            FFRoute(
              name: OffersWalletWidget.routeName,
              path: OffersWalletWidget.routePath,
              builder: (context, params) => OffersWalletWidget(),
            ),
            FFRoute(
              name: NotificationsWidget.routeName,
              path: NotificationsWidget.routePath,
              builder: (context, params) => NotificationsWidget(),
            ),
            FFRoute(
              name: SettingsWidget.routeName,
              path: SettingsWidget.routePath,
              builder: (context, params) => SettingsWidget(),
            ),
            FFRoute(
              name: OrderSuccessWidget.routeName,
              path: OrderSuccessWidget.routePath,
              builder: (context, params) => OrderSuccessWidget(
                orderId: params.getParam(
                  'orderId',
                  ParamType.String,
                ),
                orderTotal: params.getParam(
                  'orderTotal',
                  ParamType.String,
                ),
                paymentMethod: params.getParam(
                  'paymentMethod',
                  ParamType.String,
                ),
                orderDate: params.getParam(
                  'orderDate',
                  ParamType.String,
                ),
                itemSubtotal: params.getParam(
                  'itemSubtotal',
                  ParamType.String,
                ),
              ),
            ),
            FFRoute(
              name: PrivacyPolicyWidget.routeName,
              path: PrivacyPolicyWidget.routePath,
              builder: (context, params) => PrivacyPolicyWidget(),
            ),
            FFRoute(
              name: TermsConditionsWidget.routeName,
              path: TermsConditionsWidget.routePath,
              builder: (context, params) => TermsConditionsWidget(),
            ),
            FFRoute(
              name: ShippingDeliveryWidget.routeName,
              path: ShippingDeliveryWidget.routePath,
              builder: (context, params) => ShippingDeliveryWidget(),
            ),
            FFRoute(
              name: PersonalInformationEditPageWidget.routeName,
              path: PersonalInformationEditPageWidget.routePath,
              builder: (context, params) => PersonalInformationEditPageWidget(),
            ),
            FFRoute(
              name: LanguageWidget.routeName,
              path: LanguageWidget.routePath,
              builder: (context, params) => LanguageWidget(),
            ),
            FFRoute(
              name: SearchWidget.routeName,
              path: SearchWidget.routePath,
              builder: (context, params) => SearchWidget(),
            ),
            FFRoute(
              name: DeleteAccountPageWidget.routeName,
              path: DeleteAccountPageWidget.routePath,
              builder: (context, params) => DeleteAccountPageWidget(),
            ),
            FFRoute(
              name: ProductDetailsWidget.routeName,
              path: ProductDetailsWidget.routePath,
              builder: (context, params) => ProductDetailsWidget(
                productId: params.getParam(
                  'productId',
                  ParamType.int,
                ),
              ),
            ),
            FFRoute(
              name: SelectLensPageWidget.routeName,
              path: SelectLensPageWidget.routePath,
              builder: (context, params) => SelectLensPageWidget(
                productId: params.getParam(
                  'productId',
                  ParamType.int,
                ),
                brand: params.getParam(
                  'brand',
                  ParamType.String,
                ),
                quantity: params.getParam(
                  'quantity',
                  ParamType.int,
                ),
                buyNow: params.getParam(
                  'buyNow',
                  ParamType.bool,
                ),
              ),
            ),
            FFRoute(
                name: MyCartPageWidget.routeName,
                path: MyCartPageWidget.routePath,
                builder: (context, params) => params.isEmpty
                    ? NavBarPage(initialPage: 'MyCartPage')
                    : NavBarPage(
                        initialPage: 'MyCartPage',
                        page: MyCartPageWidget(),
                      )),
            FFRoute(
              name: WishlistPageWidget.routeName,
              path: WishlistPageWidget.routePath,
              builder: (context, params) => WishlistPageWidget(),
            ),
            FFRoute(
                name: ProductCategoryWidget.routeName,
                path: ProductCategoryWidget.routePath,
                builder: (context, params) => params.isEmpty
                    ? NavBarPage(initialPage: 'ProductCategory')
                    : NavBarPage(
                        initialPage: 'ProductCategory',
                        page: ProductCategoryWidget(),
                      )),
            FFRoute(
              name: AddNewAddressNewWidget.routeName,
              path: AddNewAddressNewWidget.routePath,
              builder: (context, params) => AddNewAddressNewWidget(
                address: params.getParam(
                  'address',
                  ParamType.DataStruct,
                  isList: false,
                  structBuilder: AddressDataStruct.fromSerializableMap,
                ),
                addressId: params.getParam(
                  'addressId',
                  ParamType.String,
                ),
                returnToCheckout: params.getParam(
                  'returnToCheckout',
                  ParamType.bool,
                ),
              ),
            ),
            FFRoute(
              name: SavedAddressWidget.routeName,
              path: SavedAddressWidget.routePath,
              builder: (context, params) => SavedAddressWidget(
                returnToCheckout: params.getParam(
                  'returnToCheckout',
                  ParamType.bool,
                ),
              ),
            ),
            FFRoute(
                name: OrderDetailsPageWidget.routeName,
                path: OrderDetailsPageWidget.routePath,
                builder: (context, params) => NavBarPage(
                      initialPage: '',
                      page: OrderDetailsPageWidget(
                        order: params.getParam(
                          'order',
                          ParamType.DataStruct,
                          isList: false,
                          structBuilder: WooOrderStruct.fromSerializableMap,
                        ),
                      ),
                    )),
            FFRoute(
                name: MyOrdersNewWidget.routeName,
                path: MyOrdersNewWidget.routePath,
                builder: (context, params) => NavBarPage(
                      initialPage: '',
                      page: MyOrdersNewWidget(),
                    )),
            FFRoute(
              name: ReturnsExchangePolicyPageWidget.routeName,
              path: ReturnsExchangePolicyPageWidget.routePath,
              builder: (context, params) => ReturnsExchangePolicyPageWidget(),
            ),
            FFRoute(
              name: WriteReviewPageWidget.routeName,
              path: WriteReviewPageWidget.routePath,
              builder: (context, params) => WriteReviewPageWidget(
                productId: params.getParam(
                  'productId',
                  ParamType.int,
                ),
                productName: params.getParam(
                  'productName',
                  ParamType.String,
                ),
                productImage: params.getParam(
                  'productImage',
                  ParamType.String,
                ),
              ),
            ),
            FFRoute(
              name: OpticSuitNewHomePageWidget.routeName,
              path: OpticSuitNewHomePageWidget.routePath,
              builder: (context, params) => params.isEmpty
                  ? NavBarPage(initialPage: 'OpticSuitNewHomePage')
                  : OpticSuitNewHomePageWidget(),
            ),
            FFRoute(
              name: HelpTopicPageWidget.routeName,
              path: HelpTopicPageWidget.routePath,
              builder: (context, params) => HelpTopicPageWidget(
                topicName: params.getParam(
                  'topicName',
                  ParamType.String,
                ),
                selectedQuestion: params.getParam(
                  'selectedQuestion',
                  ParamType.String,
                ),
                questionText: params.getParam(
                  'questionText',
                  ParamType.String,
                ),
              ),
            ),
            FFRoute(
              name: OrderHelpPageWidget.routeName,
              path: OrderHelpPageWidget.routePath,
              builder: (context, params) => OrderHelpPageWidget(
                order: params.getParam(
                  'order',
                  ParamType.DataStruct,
                  isList: false,
                  structBuilder: WooOrderStruct.fromSerializableMap,
                ),
              ),
            ),
            FFRoute(
              name: ChangePasswordWidget.routeName,
              path: ChangePasswordWidget.routePath,
              builder: (context, params) => ChangePasswordWidget(),
            ),
            FFRoute(
              name: ForgotPasswordWidget.routeName,
              path: ForgotPasswordWidget.routePath,
              builder: (context, params) => ForgotPasswordWidget(),
            )
          ].map((r) => r.toRoute(appStateNotifier)).toList(),
        ),
      ].map((r) => r.toRoute(appStateNotifier)).toList(),
    );

extension NavParamExtensions on Map<String, String?> {
  Map<String, String> get withoutNulls => Map.fromEntries(
        entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
}

extension NavigationExtensions on BuildContext {
  void goNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : goNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void pushNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : pushNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void safePop() {
    // If there is only one route on the stack, navigate to the initial
    // page instead of popping.
    if (canPop()) {
      pop();
    } else {
      go('/');
    }
  }
}

extension GoRouterExtensions on GoRouter {
  AppStateNotifier get appState => AppStateNotifier.instance;
  void prepareAuthEvent([bool ignoreRedirect = false]) =>
      appState.hasRedirect() && !ignoreRedirect
          ? null
          : appState.updateNotifyOnAuthChange(false);
  bool shouldRedirect(bool ignoreRedirect) =>
      !ignoreRedirect && appState.hasRedirect();
  void clearRedirectLocation() => appState.clearRedirectLocation();
  void setRedirectLocationIfUnset(String location) =>
      appState.updateNotifyOnAuthChange(false);
}

extension _GoRouterStateExtensions on GoRouterState {
  Map<String, dynamic> get extraMap =>
      extra != null ? extra as Map<String, dynamic> : {};
  Map<String, dynamic> get allParams => <String, dynamic>{}
    ..addAll(pathParameters)
    ..addAll(uri.queryParameters)
    ..addAll(extraMap);
  TransitionInfo get transitionInfo => extraMap.containsKey(kTransitionInfoKey)
      ? extraMap[kTransitionInfoKey] as TransitionInfo
      : TransitionInfo.appDefault();
}

class FFParameters {
  FFParameters(this.state, [this.asyncParams = const {}]);

  final GoRouterState state;
  final Map<String, Future<dynamic> Function(String)> asyncParams;

  Map<String, dynamic> futureParamValues = {};

  // Parameters are empty if the params map is empty or if the only parameter
  // present is the special extra parameter reserved for the transition info.
  bool get isEmpty =>
      state.allParams.isEmpty ||
      (state.allParams.length == 1 &&
          state.extraMap.containsKey(kTransitionInfoKey));
  bool isAsyncParam(MapEntry<String, dynamic> param) =>
      asyncParams.containsKey(param.key) && param.value is String;
  bool get hasFutures => state.allParams.entries.any(isAsyncParam);
  Future<bool> completeFutures() => Future.wait(
        state.allParams.entries.where(isAsyncParam).map(
          (param) async {
            final doc = await asyncParams[param.key]!(param.value)
                .onError((_, __) => null);
            if (doc != null) {
              futureParamValues[param.key] = doc;
              return true;
            }
            return false;
          },
        ),
      ).onError((_, __) => [false]).then((v) => v.every((e) => e));

  dynamic getParam<T>(
    String paramName,
    ParamType type, {
    bool isList = false,
    List<String>? collectionNamePath,
    StructBuilder<T>? structBuilder,
  }) {
    if (futureParamValues.containsKey(paramName)) {
      return futureParamValues[paramName];
    }
    if (!state.allParams.containsKey(paramName)) {
      return null;
    }
    final param = state.allParams[paramName];
    // Got parameter from `extras`, so just directly return it.
    if (param is! String) {
      return param;
    }
    // Return serialized value.
    return deserializeParam<T>(
      param,
      type,
      isList,
      collectionNamePath: collectionNamePath,
      structBuilder: structBuilder,
    );
  }
}

class FFRoute {
  const FFRoute({
    required this.name,
    required this.path,
    required this.builder,
    this.requireAuth = false,
    this.asyncParams = const {},
    this.routes = const [],
  });

  final String name;
  final String path;
  final bool requireAuth;
  final Map<String, Future<dynamic> Function(String)> asyncParams;
  final Widget Function(BuildContext, FFParameters) builder;
  final List<GoRoute> routes;

  GoRoute toRoute(AppStateNotifier appStateNotifier) => GoRoute(
        name: name,
        path: path,
        redirect: (context, state) {
          if (appStateNotifier.shouldRedirect) {
            final redirectLocation = appStateNotifier.getRedirectLocation();
            appStateNotifier.clearRedirectLocation();
            return redirectLocation;
          }

          if (requireAuth && !appStateNotifier.loggedIn) {
            appStateNotifier.setRedirectLocationIfUnset(state.uri.toString());
            return '/splash';
          }
          return null;
        },
        pageBuilder: (context, state) {
          fixStatusBarOniOS16AndBelow(context);
          final ffParams = FFParameters(state, asyncParams);
          final page = ffParams.hasFutures
              ? FutureBuilder(
                  future: ffParams.completeFutures(),
                  builder: (context, _) => builder(context, ffParams),
                )
              : builder(context, ffParams);
          final child = appStateNotifier.loading
              ? Container(
                  color: Colors.transparent,
                  child: Image.asset(
                    'assets/images/logo_optic.png',
                    fit: BoxFit.contain,
                  ),
                )
              : page;

          final transitionInfo = state.transitionInfo;
          return transitionInfo.hasTransition
              ? CustomTransitionPage(
                  key: state.pageKey,
                  name: state.name,
                  child: child,
                  transitionDuration: transitionInfo.duration,
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) =>
                          PageTransition(
                    type: transitionInfo.transitionType,
                    duration: transitionInfo.duration,
                    reverseDuration: transitionInfo.duration,
                    alignment: transitionInfo.alignment,
                    curve: transitionInfo.transitionType ==
                            PageTransitionType.scale
                        ? const Interval(0.0, 0.5)
                        : Curves.linear,
                    child: child,
                  ).buildTransitions(
                    context,
                    animation,
                    secondaryAnimation,
                    child,
                  ),
                )
              : MaterialPage(
                  key: state.pageKey, name: state.name, child: child);
        },
        routes: routes,
      );
}

class TransitionInfo {
  const TransitionInfo({
    required this.hasTransition,
    this.transitionType = PageTransitionType.fade,
    this.duration = const Duration(milliseconds: 300),
    this.alignment,
  });

  final bool hasTransition;
  final PageTransitionType transitionType;
  final Duration duration;
  final Alignment? alignment;

  static TransitionInfo appDefault() => TransitionInfo(hasTransition: false);
}

class RootPageContext {
  const RootPageContext(this.isRootPage, [this.errorRoute]);
  final bool isRootPage;
  final String? errorRoute;

  static bool isInactiveRootPage(BuildContext context) {
    final rootPageContext = context.read<RootPageContext?>();
    final isRootPage = rootPageContext?.isRootPage ?? false;
    final location = GoRouterState.of(context).uri.toString();
    return isRootPage &&
        location != '/' &&
        location != rootPageContext?.errorRoute;
  }

  static Widget wrap(Widget child, {String? errorRoute}) => Provider.value(
        value: RootPageContext(true, errorRoute),
        child: child,
      );
}

extension GoRouterLocationExtension on GoRouter {
  String getCurrentLocation() {
    final RouteMatch lastMatch = routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
        ? lastMatch.matches
        : routerDelegate.currentConfiguration;
    return matchList.uri.toString();
  }
}
