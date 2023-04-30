// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:advanced_gpt/features/items/domain/repositories/items.dart';
import 'package:advanced_gpt/features/shared/presentation/cubit/create_item/create_item_cubit.dart';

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
    return Scaffold(
      appBar: AppBar(
        title: Text("Create Item"),
      ),
    );
  }
}
