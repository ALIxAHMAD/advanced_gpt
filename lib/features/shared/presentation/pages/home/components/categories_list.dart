// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:advanced_gpt/core/util/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:advanced_gpt/features/categories/domain/entities/category.dart';
import 'package:advanced_gpt/features/shared/presentation/cubit/home/home_cubit.dart';

import '../widgets/add_category_button.dart';
import '../widgets/update_delete_category_menu.dart';

class CategoriesList extends StatelessWidget {
  const CategoriesList({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      bloc: BlocProvider.of<HomeCubit>(context),
      builder: (context, state) {
        return ListView.builder(
          itemCount: state.categories.categories.length + 1,
          itemBuilder: (context, index) {
            if (index == 0) {
              return const AddCategoryButton();
            }
            final category = state.categories.categories[index - 1];
            return CategoryListTile(
              category: category,
              index: index,
              selected: index == state.selectedCategoryIndex,
            );
          },
        );
      },
    );
  }
}

class CategoryListTile extends StatelessWidget {
  const CategoryListTile({
    Key? key,
    required this.category,
    required this.selected,
    required this.index,
  }) : super(key: key);

  final Category category;
  final bool selected;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Container(
        color: selected ? kGreyColor : kBlackColor,
        child: ListTile(
          onTap: () {
            BlocProvider.of<HomeCubit>(context).selectCategory(index);
          },
          title: Text(
            category.name,
            style: const TextStyle(),
          ),
          selectedTileColor: Theme.of(context).focusColor,
          tileColor: Theme.of(context).cardColor,
          trailing: UpdateDeleteCategoryMenu(
            category: category,
          ),
        ),
      ),
    );
  }
}
