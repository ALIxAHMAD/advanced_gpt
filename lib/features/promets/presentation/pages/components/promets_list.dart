// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:advanced_gpt/features/promets/domain/entities/promet.dart';
import 'package:advanced_gpt/features/promets/presentation/cubit/promets_cubit.dart';
import 'package:advanced_gpt/features/promets/presentation/pages/widgets/update_promet_dialog.dart';

import '../../../../../core/util/constants/colors.dart';
import '../widgets/update_delete_promet_menu.dart';

class PrometsList extends StatelessWidget {
  const PrometsList({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final cubit = BlocProvider.of<PrometsCubit>(context);
    return BlocBuilder<PrometsCubit, PrometsState>(
      bloc: cubit,
      builder: (context, state) {
        return ListView.builder(
          itemCount: state.promets.promets.length,
          itemBuilder: (context, index) {
            final promet = state.promets.promets[index];
            return PrometListTile(promet: promet);
          },
        );
      },
    );
  }
}

class PrometListTile extends StatelessWidget {
  const PrometListTile({
    Key? key,
    required this.promet,
  }) : super(key: key);

  final Promet promet;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.0),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.0),
            gradient: LinearGradient(
              colors: [
                kBlackColor,
                Colors.grey[900]!,
                kBlackColor,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 16, left: 16, right: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    UpdateDeletePrometMenu(
                      promet: promet,
                    )
                  ],
                ),
                const Text(
                  'System:',
                  style: TextStyle(
                    fontSize: 16.0,
                    letterSpacing: 1.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  promet.system,
                  style: const TextStyle(
                    fontSize: 14.0,
                    letterSpacing: 1.0,
                  ),
                ),
                const SizedBox(height: 8.0),
                const Text(
                  'User:',
                  style: TextStyle(
                    fontSize: 16.0,
                    letterSpacing: 1.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  promet.user,
                  style: const TextStyle(
                    fontSize: 14.0,
                    letterSpacing: 1.0,
                  ),
                ),
                const SizedBox(height: 8.0),
                const Text(
                  'Assistant:',
                  style: TextStyle(
                    fontSize: 16.0,
                    letterSpacing: 1.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  promet.assistant,
                  style: const TextStyle(
                    fontSize: 14.0,
                    letterSpacing: 1.0,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
