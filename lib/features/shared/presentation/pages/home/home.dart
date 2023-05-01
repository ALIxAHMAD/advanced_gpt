import 'package:advanced_gpt/core/router/router.gr.dart';
import 'package:advanced_gpt/core/util/widgets/error_dialog.dart';
import 'package:advanced_gpt/features/items/data/repositories/items_impl.dart';
import 'package:advanced_gpt/features/items/domain/repositories/items.dart';
import 'package:advanced_gpt/features/shared/presentation/pages/home/components/items_grid.dart';
import 'package:auto_route/auto_route.dart';

import '../../../../../core/util/constants/colors.dart';
import '../../../../categories/domain/repositories/category.dart';
import '../../cubit/home/home_cubit.dart';
import 'components/categories_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

@RoutePage()
class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final HomeCubit cubit;
  @override
  void initState() {
    super.initState();
    cubit = HomeCubit(
      itemsRepository: RepositoryProvider.of<ItemsRepository>(context),
      categoriesRepository:
          RepositoryProvider.of<CategoriesRepository>(context),
    );
    cubit.init();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<HomeCubit>(
      create: (context) => cubit,
      child: const HomeScreenWeb(),
    );
  }
}

class HomeScreenWeb extends StatelessWidget {
  const HomeScreenWeb({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final cubit = BlocProvider.of<HomeCubit>(context);
    return BlocConsumer<HomeCubit, HomeState>(
      bloc: cubit,
      listener: (context, state) {
        if (state.errorMessage != "") {
          showDialog(
            context: context,
            builder: (context) {
              return ErrorDialog(message: state.errorMessage);
            },
          );
          cubit.clearErrorMessage();
        }
      },
      builder: (context, state) {
        return Scaffold(
          floatingActionButton: IconButton(
            tooltip: "Promets",
            onPressed: () {
              AutoRouter.of(context).replaceAll([const PrometsRoute()]);
            },
            icon: const Icon(Icons.list_sharp),
          ),
          floatingActionButtonLocation: FloatingActionButtonLocation.endTop,
          body: Row(
            children: [
              Expanded(
                child: Container(
                  color: Theme.of(context).primaryColorDark,
                  child: const CategoriesList(),
                ),
              ),
              Expanded(
                flex: 5,
                child: Container(
                  child: state.selectedCategoryId == ""
                      ? Container()
                      : const ItemsGrid(),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
