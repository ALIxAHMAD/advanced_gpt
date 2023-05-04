import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../core/util/constants/colors.dart';
import '../../../cubit/create_item/create_item_cubit.dart';

class ChosePrometDialog extends StatelessWidget {
  const ChosePrometDialog({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final cubit = BlocProvider.of<CreateItemCubit>(context);
    return Dialog(
      elevation: 0,
      backgroundColor: Colors.transparent,
      child: SizedBox(
        width: 500,
        child: cubit.state.promets.promets.isEmpty
            ? Padding(
                padding: const EdgeInsets.all(8.0),
                child: InkWell(
                  onTap: () {
                    Navigator.of(context).pop();
                  },
                  child: const Center(
                      child: Text(
                    "No promets are created",
                    style: TextStyle(
                      fontSize: 25,
                    ),
                  )),
                ),
              )
            : ListView.builder(
                shrinkWrap: true,
                itemCount: cubit.state.promets.promets.length,
                itemBuilder: (context, index) {
                  final promet = cubit.state.promets.promets[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: InkWell(
                      onTap: () {
                        cubit.chosePromet(promet.id);
                        Navigator.of(context).pop();
                      },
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
                                kGreyColor!,
                                Colors.grey[900]!,
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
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
                    ),
                  );
                },
              ),
      ),
    );
  }
}
