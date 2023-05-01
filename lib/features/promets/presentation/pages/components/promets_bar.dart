import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/router/router.gr.dart';
import '../../cubit/promets_cubit.dart';
import '../widgets/create_promet_dialog.dart';
import '../widgets/update_promet_dialog.dart';

class PrometsBar extends StatelessWidget {
  const PrometsBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final cubit = BlocProvider.of<PrometsCubit>(context);
    return Padding(
      padding: const EdgeInsets.only(
        left: 16,
        right: 16,
        top: 16,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            "Promets",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
              letterSpacing: 1.2,
            ),
          ),
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.home),
                onPressed: () {
                  AutoRouter.of(context).replaceAll([const HomeRoute()]);
                },
              ),
              IconButton(
                icon: const Icon(Icons.add),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) {
                      Widget dialog = const CreatePrometDialog();
                      return BlocProvider<PrometsCubit>.value(
                        value: cubit,
                        child: dialog,
                      );
                    },
                  );
                },
              ),
            ],
          )
        ],
      ),
    );
  }
}
