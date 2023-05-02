import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/util/constants/colors.dart';
import '../../cubit/item_cubit.dart';

class ItemBodyCard extends StatelessWidget {
  const ItemBodyCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ItemCubit, ItemState>(
      bloc: BlocProvider.of<ItemCubit>(context),
      builder: (context, state) {
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Card(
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
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Center(
                      child: SelectableText.rich(
                        TextSpan(
                          text: state.item.body,
                          style: const TextStyle(
                            fontWeight: FontWeight.w300,
                            fontSize: 17,
                            letterSpacing: 1.2,
                            height: 1.3,
                          ),
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
