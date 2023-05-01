// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:advanced_gpt/features/promets/domain/entities/promet.dart';

import '../../../../../core/util/constants/colors.dart';
import '../../cubit/promets_cubit.dart';

class UpdatePrometDialog extends StatelessWidget {
  const UpdatePrometDialog({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final cubit = BlocProvider.of<PrometsCubit>(context);
    final state = cubit.state;
    return AlertDialog(
      title: const Text("Update Promet"),
      content: Form(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: SizedBox(
                  width: 300,
                  child: TextFormField(
                    initialValue: state.prometToUpdate.system,
                    maxLines: null,
                    onChanged: (value) {
                      cubit.onUpdatePrometChange(system: value);
                    },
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
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: SizedBox(
                  width: 300,
                  child: TextFormField(
                    initialValue: state.prometToUpdate.user,
                    maxLines: null,
                    onChanged: (value) {
                      cubit.onUpdatePrometChange(user: value);
                    },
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
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: SizedBox(
                  width: 300,
                  child: TextFormField(
                    initialValue: state.prometToUpdate.assistant,
                    maxLines: null,
                    onChanged: (value) {
                      cubit.onUpdatePrometChange(assistant: value);
                    },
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
              ),
            ],
          ),
        ),
      ),
      actions: [
        ElevatedButton(
          style: ButtonStyle(
              backgroundColor: MaterialStateProperty.all(kGreenColor)),
          onPressed: () {
            cubit.updatePromet();
            Navigator.of(context).pop();
          },
          child: const Text("Ok"),
        )
      ],
    );
  }
}
