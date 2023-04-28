import 'package:advanced_gpt/features/shared/presentation/pages/home/home.dart';
import 'package:auto_route/auto_route.dart';

@MaterialAutoRouter(
  replaceInRouteName: 'Page|Screen,Route',
  routes: <AutoRoute>[
    CustomRoute(
      page: HomePage,
      initial: true,
      transitionsBuilder: TransitionsBuilders.noTransition,
    ),
  ],
)
class $AppRouter {}
