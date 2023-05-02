import 'package:advanced_gpt/features/promets/presentation/pages/components/promets_list.dart';
import 'package:advanced_gpt/features/promets/presentation/pages/widgets/delete_promet_dialog.dart';
import 'package:advanced_gpt/features/promets/presentation/pages/widgets/update_promet_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/promet.dart';
import '../../cubit/promets_cubit.dart';

class UpdateDeletePrometMenu extends StatelessWidget {
  const UpdateDeletePrometMenu({
    Key? key,
    required this.promet,
  }) : super(key: key);
  final Promet promet;

  @override
  Widget build(BuildContext context) {
    final cubit = BlocProvider.of<PrometsCubit>(context);
    return PopupMenuButton(
      tooltip: '',
      itemBuilder: (context) {
        return [
          PopupMenuItem(
            onTap: () {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                cubit.selectPrometToUpdate(promet.id);
                showDialog(
                  context: context,
                  builder: (context) {
                    Widget dialog = const UpdatePrometDialog();
                    return BlocProvider<PrometsCubit>.value(
                      value: cubit,
                      child: dialog,
                    );
                  },
                );
              });
            },
            child: const Text("Update"),
          ),
          PopupMenuItem(
            onTap: () {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                showDialog(
                  context: context,
                  builder: (context) {
                    Widget dialog = DeletePrometDialog(id: promet.id);
                    return BlocProvider<PrometsCubit>.value(
                      value: cubit,
                      child: dialog,
                    );
                  },
                );
              });
            },
            child: const Text("Delete"),
          ),
        ];
      },
    );
  }
}
