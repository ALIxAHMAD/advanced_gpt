import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../core/util/constants/colors.dart';
import '../../../cubit/create_item/create_item_cubit.dart';

class CreateItemForm extends StatelessWidget {
  const CreateItemForm({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final cubit = BlocProvider.of<CreateItemCubit>(context);
    return BlocBuilder<CreateItemCubit, CreateItemState>(
      bloc: cubit,
      builder: (context, state) {
        return Form(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: TextFormField(
                  key: Key(state.promet.system),
                  initialValue: state.promet.system,
                  maxLines: null,
                  onChanged: cubit.systemOnChange,
                  cursorColor: kGreenColor,
                  decoration: const InputDecoration(
                    hintText: "System",
                    focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey, width: 2),
                    ),
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: TextFormField(
                  key: Key(state.promet.user),
                  initialValue: state.promet.user,
                  maxLines: null,
                  onChanged: cubit.userOnChange,
                  cursorColor: kGreenColor,
                  decoration: const InputDecoration(
                    hintText: "User",
                    focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey, width: 2),
                    ),
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: TextFormField(
                  key: Key(state.assistant),
                  initialValue: state.assistant,
                  maxLines: null,
                  onChanged: cubit.assistantOnChange,
                  cursorColor: kGreenColor,
                  decoration: const InputDecoration(
                    hintText: "Assistant",
                    focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey, width: 2),
                    ),
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
