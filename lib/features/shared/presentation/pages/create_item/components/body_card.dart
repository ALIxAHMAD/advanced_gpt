import 'package:flutter/material.dart';

import '../../../../../../core/util/constants/colors.dart';

class BodyCard extends StatelessWidget {
  const BodyCard({
    Key? key,
    required this.body,
  }) : super(key: key);
  final String body;

  @override
  Widget build(BuildContext context) {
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
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Center(
                  child: SelectableText.rich(
                    TextSpan(
                      text: body,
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
  }
}
