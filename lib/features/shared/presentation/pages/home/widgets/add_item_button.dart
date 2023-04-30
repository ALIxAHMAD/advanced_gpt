import 'package:advanced_gpt/core/router/router.gr.dart';
import 'package:advanced_gpt/features/shared/presentation/cubit/home/home_cubit.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../core/util/constants/colors.dart';

class AddItemButton extends StatelessWidget {
  const AddItemButton({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final state = BlocProvider.of<HomeCubit>(context).state;
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: InkWell(
        onTap: () {
          AutoRouter.of(context).replaceAll([
            CreateItemRoute(
              categoryId: state.selectedCategoryId,
            )
          ]);
        },
        child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
              color: kGreyColor, borderRadius: BorderRadius.circular(15)),
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}
