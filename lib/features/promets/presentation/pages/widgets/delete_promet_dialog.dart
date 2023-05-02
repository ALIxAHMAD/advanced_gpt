import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/util/constants/colors.dart';
import '../../cubit/promets_cubit.dart';

class DeletePrometDialog extends StatelessWidget {
  const DeletePrometDialog({
    super.key,
    required this.id,
  });

  final String id;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("Delete Promet"),
      content: const Text("Are you sure you want to delete this promet?"),
      actions: [
        ElevatedButton(
          style: ButtonStyle(
              backgroundColor: MaterialStateProperty.all(kGreenColor)),
          onPressed: () {
            BlocProvider.of<PrometsCubit>(context).deletePromet(id);
            Navigator.of(context).pop();
          },
          child: const Text("Ok"),
        )
      ],
    );
  }
}
