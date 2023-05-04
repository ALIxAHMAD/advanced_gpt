import 'package:advanced_gpt/core/util/constants/colors.dart';
import 'package:advanced_gpt/features/promets/domain/repositories/promets.dart';
import 'package:advanced_gpt/features/promets/presentation/cubit/promets_cubit.dart';
import 'package:advanced_gpt/features/promets/presentation/pages/components/promets_list.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/router/router.gr.dart';
import '../../../../core/util/widgets/error_dialog.dart';
import 'components/promets_bar.dart';
import 'widgets/update_promet_dialog.dart';

@RoutePage()
class PrometsPage extends StatefulWidget {
  const PrometsPage({super.key});

  @override
  State<PrometsPage> createState() => _PrometsPageState();
}

class _PrometsPageState extends State<PrometsPage> {
  late final PrometsCubit cubit;
  @override
  void initState() {
    super.initState();
    cubit = PrometsCubit(
      repository: RepositoryProvider.of<PrometsRepository>(context),
    );
    cubit.init();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<PrometsCubit>(
      create: (context) => cubit,
      child: const PrometsScreenWeb(),
    );
  }
}

class PrometsScreenWeb extends StatelessWidget {
  const PrometsScreenWeb({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final cubit = BlocProvider.of<PrometsCubit>(context);
    return BlocConsumer<PrometsCubit, PrometsState>(
      bloc: cubit,
      listener: (context, state) {
        if (state.errorMessage != "") {
          showDialog(
            context: context,
            builder: (context) {
              return ErrorDialog(message: state.errorMessage);
            },
          );
          cubit.clearErrorMessage();
        }
      },
      builder: (context, state) {
        return Scaffold(
          body: Row(
            children: [
              const Spacer(),
              Expanded(
                flex: 3,
                child: Column(
                  children: [
                    const PrometsBar(),
                    state.promets.promets.isEmpty
                        ? const Padding(
                            padding: EdgeInsets.symmetric(vertical: 8.0),
                            child: Center(
                              child: Text(
                                "No promets are created",
                                style: TextStyle(
                                  fontSize: 25,
                                ),
                              ),
                            ),
                          )
                        : const Expanded(
                            child: PrometsList(),
                          ),
                  ],
                ),
              ),
              const Spacer(),
            ],
          ),
        );
      },
    );
  }
}
