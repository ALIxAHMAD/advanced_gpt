import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/util/widgets/error_dialog.dart';
import '../../domain/repositories/promets.dart';
import '../cubit/promets_cubit.dart';
import 'components/promets_bar.dart';
import 'components/promets_list.dart';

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
