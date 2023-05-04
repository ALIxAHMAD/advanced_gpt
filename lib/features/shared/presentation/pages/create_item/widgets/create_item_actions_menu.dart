import 'package:advanced_gpt/features/shared/presentation/pages/create_item/widgets/add_title_dialog.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../core/router/router.gr.dart';
import '../../../../../../core/util/constants/colors.dart';
import '../../../cubit/create_item/create_item_cubit.dart';
import 'chose_promet_dialog.dart';

class CreateItemActionsMenu extends StatelessWidget {
  const CreateItemActionsMenu({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final cubit = BlocProvider.of<CreateItemCubit>(context);
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8, right: 8, bottom: 4),
          child: GestureDetector(
            onTap: () {
              cubit.getBodyCompletionStream();
            },
            child: Card(
              color: kBlackColor,
              child: Padding(
                padding: const EdgeInsets.all(4.0),
                child: Row(
                  children: const [
                    Padding(
                      padding: EdgeInsets.only(right: 8.0),
                      child: Icon(Icons.send),
                    ),
                    Flexible(
                      child: Text("Send"),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 8, right: 8, bottom: 4),
          child: GestureDetector(
            onTap: () {
              if (cubit.state.body == "") {
                return;
              }
              showDialog(
                context: context,
                builder: (context) {
                  Widget dialog = const AddTitleDialog();
                  return BlocProvider<CreateItemCubit>.value(
                    value: cubit,
                    child: dialog,
                  );
                },
              );
            },
            child: Card(
              color: kBlackColor,
              child: Padding(
                padding: const EdgeInsets.all(4.0),
                child: Row(
                  children: const [
                    Padding(
                      padding: EdgeInsets.only(right: 8.0),
                      child: Icon(Icons.save),
                    ),
                    Flexible(
                      child: Text("Save"),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 8, right: 8, bottom: 4),
          child: GestureDetector(
            onTap: () {
              cubit.choosingPromet();
              showDialog(
                context: context,
                builder: (context) {
                  Widget dialog = const ChosePrometDialog();
                  return BlocProvider.value(
                    value: cubit,
                    child: dialog,
                  );
                },
              );
            },
            child: Card(
              color: kBlackColor,
              child: Padding(
                padding: const EdgeInsets.all(4.0),
                child: Row(
                  children: const [
                    Padding(
                      padding: EdgeInsets.only(right: 8.0),
                      child: Icon(Icons.list),
                    ),
                    Flexible(
                      child: Text("Use Promet"),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 8, right: 8, bottom: 4),
          child: GestureDetector(
            onTap: () {
              AutoRouter.of(context).replaceAll([const HomeRoute()]);
            },
            child: Card(
              color: kBlackColor,
              child: Padding(
                padding: const EdgeInsets.all(4.0),
                child: Row(
                  children: const [
                    Padding(
                      padding: EdgeInsets.only(right: 8.0),
                      child: Icon(Icons.home),
                    ),
                    Flexible(
                      child: Text("Cancel"),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
