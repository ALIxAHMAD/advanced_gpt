import 'package:advanced_gpt/features/shared/presentation/cubit/create_item/create_item_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../core/util/constants/colors.dart';

class AddTitleDialog extends StatelessWidget {
  const AddTitleDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = BlocProvider.of<CreateItemCubit>(context);
    return AlertDialog(
      title: const Text("Add Title"),
      content: TextFormField(
        onChanged: cubit.titleOnChange,
        decoration: InputDecoration(
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: kGreyColor!, width: 2),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: kGreyColor!, width: 2),
          ),
          hintText: "Enter title",
        ),
        cursorColor: kGreenColor,
      ),
      actions: [
        ElevatedButton(
          style: ButtonStyle(
              backgroundColor: MaterialStateProperty.all(kGreenColor)),
          onPressed: () {
            cubit.createItem();
            Navigator.of(context).pop();
          },
          child: const Text("Create"),
        )
      ],
    );
  }
}
