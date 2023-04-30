import '../../../../../../core/util/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../cubit/home/home_cubit.dart';
import 'add_update_category_dialog.dart';

class AddCategoryButton extends StatelessWidget {
  const AddCategoryButton({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final cubit = BlocProvider.of<HomeCubit>(context);
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: InkWell(
        onTap: () {
          showDialog(
            context: context,
            builder: (context) {
              Widget dialog = const AddUpdateCategoryDialog();
              return BlocProvider<HomeCubit>.value(
                value: cubit,
                child: dialog,
              );
            },
          );
        },
        child: Card(
          color: kGreyColor,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: const [
                Icon(Icons.add),
                Flexible(
                  child: Text("Add Category"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
