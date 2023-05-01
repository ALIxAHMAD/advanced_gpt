import 'package:advanced_gpt/core/util/env/env.dart';
import 'package:advanced_gpt/features/items/data/datasources/local_datasource/hive/hive_data_source.dart';
import 'package:advanced_gpt/features/items/data/datasources/remote_datasource/dart_openai/openai_data_source.dart';
import 'package:advanced_gpt/features/items/data/models/item.dart';
import 'package:advanced_gpt/features/items/domain/repositories/items.dart';
import 'package:advanced_gpt/features/promets/data/datasources/hive/hive_data_source.dart';
import 'package:advanced_gpt/features/promets/data/models/promet.dart';
import 'package:advanced_gpt/features/promets/domain/repositories/promets.dart';
import 'package:dart_openai/openai.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'core/router/router.dart';
import 'features/categories/data/datasources/hive/data_source.dart';
import 'features/categories/data/models/category.dart';
import 'features/categories/data/repositories/category_impl.dart';
import 'features/categories/domain/repositories/category.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart' as path_provider;

import 'features/items/data/repositories/items_impl.dart';
import 'features/promets/data/repositories/promets_impl.dart';

const categoriesBoxName = 'categories';
const itemsBoxName = 'items';
const prometsBoxName = 'promets';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Path to a directory where the application may place data that is user-generated
  final applicationDocumentsDirectory =
      await path_provider.getApplicationDocumentsDirectory();
  // Initialize Hive by giving it a home directory.
  Hive.init(applicationDocumentsDirectory.path);
  // Register our adapters to hive
  Hive.registerAdapter(CategoryModelAdapter());
  Hive.registerAdapter(ItemModelAdapter());
  Hive.registerAdapter(PrometModelAdapter());
  // Open our boxes
  await Hive.openBox<CategoryModel>(categoriesBoxName);
  await Hive.openBox<ItemModel>(itemsBoxName);
  await Hive.openBox<PrometModel>(prometsBoxName);
  // load our environment variables
  await dotenv.load(fileName: ".env");
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({Key? key}) : super(key: key);

  // parse our environment variables
  final env = Env.parseConfig();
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
        RepositoryProvider<ItemsRepository>(
          create: (context) {
            OpenAI.apiKey = env.apiKey;
            return ItemsRepositoryImpl(
              remoteDataSource: OpenAIItemsDataSource(
                openAI: OpenAI.instance,
              ),
              localDataSource: HiveItemsDataSource(),
            );
          },
        ),
        RepositoryProvider<PrometsRepository>(
          create: (context) {
            return PrometsRepositoryImpl(
              dataSource: HivePrometsDataSource(),
            );
          },
        )
      ],
      // return MaterialApp with routing
      // the start page is the home page
      child: MaterialApp.router(
        routerConfig: _appRouter.config(),
        theme: ThemeData.dark(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
