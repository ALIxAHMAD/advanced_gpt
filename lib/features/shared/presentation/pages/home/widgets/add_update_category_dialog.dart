// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:advanced_gpt/core/util/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:advanced_gpt/features/shared/presentation/cubit/home/home_cubit.dart';

class AddUpdateCategoryDialog extends StatelessWidget {
  const AddUpdateCategoryDialog({
    Key? key,
    this.id,
  }) : super(key: key);
  final String? id;

  @override
  Widget build(BuildContext context) {
    final controller = TextEditingController();
    return AlertDialog(
      title: id != null
          ? const Text("Update Category")
          : const Text("Add Category"),
      content: SizedBox(
        width: 300,
        child: TextFormField(
          maxLines: null,
          controller: controller,
          decoration: InputDecoration(
            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: kGreyColor!, width: 2),
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: kGreyColor!, width: 2),
            ),
            hintText: "Enter Name",
          ),
          cursorColor: kGreenColor,
        ),
      ),
      actions: [
        ElevatedButton(
          style: ButtonStyle(
              backgroundColor: MaterialStateProperty.all(kGreenColor)),
          onPressed: () {
            id != null
                ? BlocProvider.of<HomeCubit>(context)
                    .updateCategory(controller.text, id!)
                : BlocProvider.of<HomeCubit>(context).createCategory(
                    controller.text,
                  );
            Navigator.of(context).pop();
          },
          child: const Text("Ok"),
        )
      ],
    );
  }
}
