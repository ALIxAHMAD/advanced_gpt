import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/util/constants/colors.dart';
import '../../cubit/promets_cubit.dart';

class CreatePrometDialog extends StatelessWidget {
  const CreatePrometDialog({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final cubit = BlocProvider.of<PrometsCubit>(context);
    return AlertDialog(
      title: const Text("Add Promet"),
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
                    maxLines: null,
                    onChanged: (value) {
                      cubit.newPrometOnChange(system: value);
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
                    maxLines: null,
                    onChanged: (value) {
                      cubit.newPrometOnChange(user: value);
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
                    maxLines: null,
                    onChanged: (value) {
                      cubit.newPrometOnChange(assistant: value);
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
            cubit.createPromet();
            Navigator.of(context).pop();
          },
          child: const Text("Ok"),
        )
      ],
    );
  }
}
