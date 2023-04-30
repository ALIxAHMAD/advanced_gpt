import 'package:flutter/material.dart';

import '../../../../../../core/util/constants/colors.dart';
import '../widgets/create_item_actions_menu.dart';
import '../widgets/create_item_fom.dart';

class CreateItemCard extends StatelessWidget {
  const CreateItemCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Card(
        color: kGreyColor,
        child: Row(
          children: const [
            Expanded(
              flex: 4,
              child: CreateItemForm(),
            ),
            Expanded(
              child: CreateItemActionsMenu(),
            ),
          ],
        ),
      ),
    );
  }
}
