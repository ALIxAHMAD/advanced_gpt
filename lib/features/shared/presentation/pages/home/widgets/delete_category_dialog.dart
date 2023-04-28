// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../core/util/constants/colors.dart';
import '../../../../../categories/domain/entities/category.dart';
import '../../../cubit/home/home_cubit.dart';

class DeleteCategoryDialog extends StatelessWidget {
  const DeleteCategoryDialog({
    Key? key,
    required this.category,
  }) : super(key: key);
  final Category category;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text("Delete ${category.name}"),
      content: Text(
        "Are you sure you want to delete '${category.name}'\n this will delete all of it's items as well",
      ),
      actions: [
        ElevatedButton(
          style: ButtonStyle(
              backgroundColor: MaterialStateProperty.all(kGreenColor)),
          onPressed: () {
            BlocProvider.of<HomeCubit>(context).deleteCategory(category.id);
            Navigator.of(context).pop();
          },
          child: const Text("Ok"),
        )
      ],
    );
  }
}
