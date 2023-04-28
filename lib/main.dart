import 'features/categories/data/datasources/hive/data_source.dart';
import 'features/categories/data/models/category.dart';
import 'features/categories/data/repositories/category_impl.dart';
import 'features/categories/domain/repositories/category.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart' as path_provider;

import 'core/router/router.gr.dart';

const categoriesBoxName = 'categories';

void main() async {
  // Path to a directory where the application may place data that is user-generated
  final applicationDocumentsDirectory =
      await path_provider.getApplicationDocumentsDirectory();
  // Initialize Hive by giving it a home directory.
  Hive.init(applicationDocumentsDirectory.path);
  // Register our category model adapter to hive
  Hive.registerAdapter(CategoryModelAdapter());
  // Open the categories box
  await Hive.openBox<CategoryModel>(categoriesBoxName);
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({Key? key}) : super(key: key);

  // auto_route for routing
  final _appRouter = AppRouter();
  @override
  Widget build(BuildContext context) {
    // provider for repositories to read later for bloc in pages
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<CategoriesRepository>(
          create: (context) {
            return CategoriesRepositoryImpl(
              dataSource: HiveCategoriesDataSource(),
            );
          },
        ),
      ],
      // return MaterialApp with routing
      // the start page is the home page
      child: MaterialApp.router(
        routerDelegate: _appRouter.delegate(),
        routeInformationParser: _appRouter.defaultRouteParser(),
        theme: ThemeData.dark(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
