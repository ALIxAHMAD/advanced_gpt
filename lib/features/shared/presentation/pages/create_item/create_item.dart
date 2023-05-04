// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:advanced_gpt/features/promets/domain/repositories/promets.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:advanced_gpt/core/router/router.gr.dart';
import 'package:advanced_gpt/core/util/constants/colors.dart';
import 'package:advanced_gpt/features/items/domain/repositories/items.dart';
import 'package:advanced_gpt/features/shared/presentation/cubit/create_item/create_item_cubit.dart';

import 'components/body_card.dart';
import 'components/create_item_card.dart';
import 'widgets/error_card.dart';

@RoutePage()
class CreateItemPage extends StatefulWidget {
  const CreateItemPage({
    Key? key,
    required this.categoryId,
  }) : super(key: key);
  final String categoryId;

  @override
  State<CreateItemPage> createState() => _CreateItemPageState();
}

class _CreateItemPageState extends State<CreateItemPage> {
  late final CreateItemCubit cubit;
  @override
  void initState() {
    super.initState();
    cubit = CreateItemCubit(
      itemsRepository: RepositoryProvider.of<ItemsRepository>(context),
      prometsRepository: RepositoryProvider.of<PrometsRepository>(context),
    );
    cubit.init(widget.categoryId);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<CreateItemCubit>(
      create: (context) => cubit,
      child: const CreateItemScreenWeb(),
    );
  }
}

class CreateItemScreenWeb extends StatelessWidget {
  const CreateItemScreenWeb({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final cubit = BlocProvider.of<CreateItemCubit>(context);
    return BlocConsumer<CreateItemCubit, CreateItemState>(
      bloc: cubit,
      listener: (context, state) {
        if (state.itemId != "") {
          AutoRouter.of(context).replaceAll([const HomeRoute()]);
        }
      },
      builder: (context, state) {
        return Scaffold(
          body: Row(
            children: [
              const Spacer(),
              Expanded(
                flex: 3,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      const CreateItemCard(),
                      if (state.errorMessage != "")
                        ErrorCard(
                          errorMessage: state.errorMessage,
                        ),
                      if (state.isGenerating) const GeneratingIndicator(),
                      if (state.body != "" && !state.isLoading)
                        BodyCard(body: state.body),
                      if (state.isLoading) const LoadingIndicator(),
                    ],
                  ),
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

class GeneratingIndicator extends StatelessWidget {
  const GeneratingIndicator({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 200,
      child: LinearProgressIndicator(
        color: kGreenColor,
      ),
    );
  }
}

class LoadingIndicator extends StatelessWidget {
  const LoadingIndicator({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(19.0),
      child: Center(
          child: CircularProgressIndicator(
        color: kGreenColor,
      )),
    );
  }
}
