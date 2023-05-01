import 'package:auto_route/auto_route.dart';
import 'package:advanced_gpt/core/router/router.gr.dart';

// @MaterialAutoRouter(
//   replaceInRouteName: 'Page|Screen,Route',
//   routes: <AutoRoute>[
//     CustomRoute(
//       page: HomePage,
//       initial: true,
//       transitionsBuilder: TransitionsBuilders.noTransition,
//     ),
//     CustomRoute(
//       page: CreateItemPage,
//       transitionsBuilder: TransitionsBuilders.noTransition,
//     )
//   ],
// )
// class $AppRouter {}

@AutoRouterConfig(replaceInRouteName: 'Page|Screen,Route')
class AppRouter extends $AppRouter {
  @override
  List<AutoRoute> get routes => [
        /// routes go here
        AutoRoute(
          page: HomeRoute.page,
          initial: true,
        ),
        AutoRoute(
          page: CreateItemRoute.page,
        ),
        AutoRoute(
          page: ItemRoute.page,
        ),
        AutoRoute(
          page: PrometsRoute.page,
        ),
      ];
}
