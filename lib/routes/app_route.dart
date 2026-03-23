import 'package:auto_route/auto_route.dart';
import 'package:chipper/features/home/presentation/screens/personal_info_screen.dart';
import 'package:flutter/material.dart';

import '../features/authentication/presentation/screens/add_address_screen.dart';
import '../features/authentication/presentation/screens/complete_profile_screen.dart';
import '../features/authentication/presentation/screens/forgot_password_screen.dart';
import '../features/authentication/presentation/screens/login_screen.dart';
import '../features/authentication/presentation/screens/otp_screen.dart';
import '../features/authentication/presentation/screens/register_screen.dart';
import '../features/home/presentation/screens/home_screen.dart';
import '../features/home/presentation/screens/notifications_screen.dart';
import '../features/home/presentation/screens/search_screen.dart';
import '../features/home/presentation/screens/settings_screen.dart';
import '../features/home/presentation/screens/explore_screen.dart';
import '../features/home/presentation/screens/explore_by_genre_screen.dart';
import '../features/home/presentation/screens/ebook_details_screen.dart';
import '../features/home/presentation/screens/payment_method_screen.dart';
import '../features/home/presentation/screens/ebook_reader_screen.dart';
import '../features/dashboard/presentation/screens/dashboard_screen.dart';
import '../features/splash/presentation/screens/splash_screen.dart';
import '../features/onboarding/presentation/screens/welcome_screen.dart';
import '../features/home/presentation/screens/genre_screen.dart';

part 'app_route.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Screen,Route')
class AppRouter extends RootStackRouter {
  @override
  RouteType get defaultRouteType => const RouteType.material();

  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: SplashRoute.page, initial: true),
    AutoRoute(page: LoginRoute.page),
    AutoRoute(page: RegisterRoute.page),
    AutoRoute(page: ForgotPasswordRoute.page),
    AutoRoute(page: OtpRoute.page),
    AutoRoute(page: CompleteProfileRoute.page),
    AutoRoute(page: AddAddressRoute.page),
    AutoRoute(page: HomeRoute.page),
    AutoRoute(page: DashboardRoute.page),
    AutoRoute(page: NotificationsRoute.page),
    AutoRoute(page: SearchRoute.page),
    AutoRoute(page: SettingsRoute.page),
    AutoRoute(page: ExploreRoute.page),
    AutoRoute(page: EbookDetailsRoute.page),
    AutoRoute(page: PaymentMethodRoute.page),
    AutoRoute(page: EbookReaderRoute.page),
    AutoRoute(page: PersonalInfoRoute.page),
    AutoRoute(page: ExploreByGenreRoute.page),
    AutoRoute(page: WelcomeRoute.page),
    AutoRoute(page: GenreRoute.page),
  ];
}
