// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'app_route.dart';

/// generated route for
/// [AddAddressScreen]
class AddAddressRoute extends PageRouteInfo<void> {
  const AddAddressRoute({List<PageRouteInfo>? children})
    : super(AddAddressRoute.name, initialChildren: children);

  static const String name = 'AddAddressRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const AddAddressScreen();
    },
  );
}

/// generated route for
/// [CompleteProfileScreen]
class CompleteProfileRoute extends PageRouteInfo<void> {
  const CompleteProfileRoute({List<PageRouteInfo>? children})
    : super(CompleteProfileRoute.name, initialChildren: children);

  static const String name = 'CompleteProfileRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const CompleteProfileScreen();
    },
  );
}

/// generated route for
/// [DashboardScreen]
class DashboardRoute extends PageRouteInfo<void> {
  const DashboardRoute({List<PageRouteInfo>? children})
    : super(DashboardRoute.name, initialChildren: children);

  static const String name = 'DashboardRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const DashboardScreen();
    },
  );
}

/// generated route for
/// [EbookDetailsScreen]
class EbookDetailsRoute extends PageRouteInfo<EbookDetailsRouteArgs> {
  EbookDetailsRoute({
    Key? key,
    required String title,
    required String author,
    required double rating,
    required String price,
    List<PageRouteInfo>? children,
  }) : super(
         EbookDetailsRoute.name,
         args: EbookDetailsRouteArgs(
           key: key,
           title: title,
           author: author,
           rating: rating,
           price: price,
         ),
         initialChildren: children,
       );

  static const String name = 'EbookDetailsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<EbookDetailsRouteArgs>();
      return EbookDetailsScreen(
        key: args.key,
        title: args.title,
        author: args.author,
        rating: args.rating,
        price: args.price,
      );
    },
  );
}

class EbookDetailsRouteArgs {
  const EbookDetailsRouteArgs({
    this.key,
    required this.title,
    required this.author,
    required this.rating,
    required this.price,
  });

  final Key? key;

  final String title;

  final String author;

  final double rating;

  final String price;

  @override
  String toString() {
    return 'EbookDetailsRouteArgs{key: $key, title: $title, author: $author, rating: $rating, price: $price}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! EbookDetailsRouteArgs) return false;
    return key == other.key &&
        title == other.title &&
        author == other.author &&
        rating == other.rating &&
        price == other.price;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      title.hashCode ^
      author.hashCode ^
      rating.hashCode ^
      price.hashCode;
}

/// generated route for
/// [EbookReaderScreen]
class EbookReaderRoute extends PageRouteInfo<EbookReaderRouteArgs> {
  EbookReaderRoute({
    Key? key,
    required String title,
    List<PageRouteInfo>? children,
  }) : super(
         EbookReaderRoute.name,
         args: EbookReaderRouteArgs(key: key, title: title),
         initialChildren: children,
       );

  static const String name = 'EbookReaderRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<EbookReaderRouteArgs>();
      return EbookReaderScreen(key: args.key, title: args.title);
    },
  );
}

class EbookReaderRouteArgs {
  const EbookReaderRouteArgs({this.key, required this.title});

  final Key? key;

  final String title;

  @override
  String toString() {
    return 'EbookReaderRouteArgs{key: $key, title: $title}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! EbookReaderRouteArgs) return false;
    return key == other.key && title == other.title;
  }

  @override
  int get hashCode => key.hashCode ^ title.hashCode;
}

/// generated route for
/// [ExploreByGenreScreen]
class ExploreByGenreRoute extends PageRouteInfo<void> {
  const ExploreByGenreRoute({List<PageRouteInfo>? children})
    : super(ExploreByGenreRoute.name, initialChildren: children);

  static const String name = 'ExploreByGenreRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ExploreByGenreScreen();
    },
  );
}

/// generated route for
/// [ExploreScreen]
class ExploreRoute extends PageRouteInfo<void> {
  const ExploreRoute({List<PageRouteInfo>? children})
    : super(ExploreRoute.name, initialChildren: children);

  static const String name = 'ExploreRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ExploreScreen();
    },
  );
}

/// generated route for
/// [ForgotPasswordScreen]
class ForgotPasswordRoute extends PageRouteInfo<void> {
  const ForgotPasswordRoute({List<PageRouteInfo>? children})
    : super(ForgotPasswordRoute.name, initialChildren: children);

  static const String name = 'ForgotPasswordRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ForgotPasswordScreen();
    },
  );
}

/// generated route for
/// [GenreScreen]
class GenreRoute extends PageRouteInfo<GenreRouteArgs> {
  GenreRoute({
    Key? key,
    required String genreName,
    List<PageRouteInfo>? children,
  }) : super(
         GenreRoute.name,
         args: GenreRouteArgs(key: key, genreName: genreName),
         initialChildren: children,
       );

  static const String name = 'GenreRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<GenreRouteArgs>();
      return GenreScreen(key: args.key, genreName: args.genreName);
    },
  );
}

class GenreRouteArgs {
  const GenreRouteArgs({this.key, required this.genreName});

  final Key? key;

  final String genreName;

  @override
  String toString() {
    return 'GenreRouteArgs{key: $key, genreName: $genreName}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! GenreRouteArgs) return false;
    return key == other.key && genreName == other.genreName;
  }

  @override
  int get hashCode => key.hashCode ^ genreName.hashCode;
}

/// generated route for
/// [HomeScreen]
class HomeRoute extends PageRouteInfo<void> {
  const HomeRoute({List<PageRouteInfo>? children})
    : super(HomeRoute.name, initialChildren: children);

  static const String name = 'HomeRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const HomeScreen();
    },
  );
}

/// generated route for
/// [LoginScreen]
class LoginRoute extends PageRouteInfo<void> {
  const LoginRoute({List<PageRouteInfo>? children})
    : super(LoginRoute.name, initialChildren: children);

  static const String name = 'LoginRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const LoginScreen();
    },
  );
}

/// generated route for
/// [NotificationsScreen]
class NotificationsRoute extends PageRouteInfo<void> {
  const NotificationsRoute({List<PageRouteInfo>? children})
    : super(NotificationsRoute.name, initialChildren: children);

  static const String name = 'NotificationsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const NotificationsScreen();
    },
  );
}

/// generated route for
/// [OtpScreen]
class OtpRoute extends PageRouteInfo<void> {
  const OtpRoute({List<PageRouteInfo>? children})
    : super(OtpRoute.name, initialChildren: children);

  static const String name = 'OtpRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const OtpScreen();
    },
  );
}

/// generated route for
/// [PaymentMethodScreen]
class PaymentMethodRoute extends PageRouteInfo<PaymentMethodRouteArgs> {
  PaymentMethodRoute({
    Key? key,
    required String title,
    required String author,
    required double rating,
    required String price,
    List<PageRouteInfo>? children,
  }) : super(
         PaymentMethodRoute.name,
         args: PaymentMethodRouteArgs(
           key: key,
           title: title,
           author: author,
           rating: rating,
           price: price,
         ),
         initialChildren: children,
       );

  static const String name = 'PaymentMethodRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PaymentMethodRouteArgs>();
      return PaymentMethodScreen(
        key: args.key,
        title: args.title,
        author: args.author,
        rating: args.rating,
        price: args.price,
      );
    },
  );
}

class PaymentMethodRouteArgs {
  const PaymentMethodRouteArgs({
    this.key,
    required this.title,
    required this.author,
    required this.rating,
    required this.price,
  });

  final Key? key;

  final String title;

  final String author;

  final double rating;

  final String price;

  @override
  String toString() {
    return 'PaymentMethodRouteArgs{key: $key, title: $title, author: $author, rating: $rating, price: $price}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PaymentMethodRouteArgs) return false;
    return key == other.key &&
        title == other.title &&
        author == other.author &&
        rating == other.rating &&
        price == other.price;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      title.hashCode ^
      author.hashCode ^
      rating.hashCode ^
      price.hashCode;
}

/// generated route for
/// [PersonalInfoScreen]
class PersonalInfoRoute extends PageRouteInfo<void> {
  const PersonalInfoRoute({List<PageRouteInfo>? children})
    : super(PersonalInfoRoute.name, initialChildren: children);

  static const String name = 'PersonalInfoRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const PersonalInfoScreen();
    },
  );
}

/// generated route for
/// [RegisterScreen]
class RegisterRoute extends PageRouteInfo<void> {
  const RegisterRoute({List<PageRouteInfo>? children})
    : super(RegisterRoute.name, initialChildren: children);

  static const String name = 'RegisterRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const RegisterScreen();
    },
  );
}

/// generated route for
/// [SearchScreen]
class SearchRoute extends PageRouteInfo<void> {
  const SearchRoute({List<PageRouteInfo>? children})
    : super(SearchRoute.name, initialChildren: children);

  static const String name = 'SearchRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SearchScreen();
    },
  );
}

/// generated route for
/// [SettingsScreen]
class SettingsRoute extends PageRouteInfo<void> {
  const SettingsRoute({List<PageRouteInfo>? children})
    : super(SettingsRoute.name, initialChildren: children);

  static const String name = 'SettingsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SettingsScreen();
    },
  );
}

/// generated route for
/// [SplashScreen]
class SplashRoute extends PageRouteInfo<void> {
  const SplashRoute({List<PageRouteInfo>? children})
    : super(SplashRoute.name, initialChildren: children);

  static const String name = 'SplashRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SplashScreen();
    },
  );
}

/// generated route for
/// [WelcomeScreen]
class WelcomeRoute extends PageRouteInfo<void> {
  const WelcomeRoute({List<PageRouteInfo>? children})
    : super(WelcomeRoute.name, initialChildren: children);

  static const String name = 'WelcomeRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const WelcomeScreen();
    },
  );
}
