import 'package:auto_route/auto_route.dart';

import '../../features/shared/presentation/pages/home/home.dart';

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
