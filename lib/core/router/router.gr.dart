// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:advanced_gpt/features/shared/presentation/pages/create_item/create_item.dart'
    as _i2;
import 'package:advanced_gpt/features/shared/presentation/pages/home/home.dart'
    as _i1;
import 'package:auto_route/auto_route.dart' as _i3;
import 'package:flutter/material.dart' as _i4;

abstract class $AppRouter extends _i3.RootStackRouter {
  $AppRouter({super.navigatorKey});

  @override
  final Map<String, _i3.PageFactory> pagesMap = {
    HomeRoute.name: (routeData) {
      return _i3.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i1.HomePage(),
      );
    },
    CreateItemRoute.name: (routeData) {
      final args = routeData.argsAs<CreateItemRouteArgs>();
      return _i3.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: _i2.CreateItemPage(
          key: args.key,
          categoryId: args.categoryId,
        ),
      );
    },
  };
}

/// generated route for
/// [_i1.HomePage]
class HomeRoute extends _i3.PageRouteInfo<void> {
  const HomeRoute({List<_i3.PageRouteInfo>? children})
      : super(
          HomeRoute.name,
          initialChildren: children,
        );

  static const String name = 'HomeRoute';

  static const _i3.PageInfo<void> page = _i3.PageInfo<void>(name);
}

/// generated route for
/// [_i2.CreateItemPage]
class CreateItemRoute extends _i3.PageRouteInfo<CreateItemRouteArgs> {
  CreateItemRoute({
    _i4.Key? key,
    required String categoryId,
    List<_i3.PageRouteInfo>? children,
  }) : super(
          CreateItemRoute.name,
          args: CreateItemRouteArgs(
            key: key,
            categoryId: categoryId,
          ),
          initialChildren: children,
        );

  static const String name = 'CreateItemRoute';

  static const _i3.PageInfo<CreateItemRouteArgs> page =
      _i3.PageInfo<CreateItemRouteArgs>(name);
}

class CreateItemRouteArgs {
  const CreateItemRouteArgs({
    this.key,
    required this.categoryId,
  });

  final _i4.Key? key;

  final String categoryId;

  @override
  String toString() {
    return 'CreateItemRouteArgs{key: $key, categoryId: $categoryId}';
  }
}
