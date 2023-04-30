import 'package:flutter/material.dart';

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
        child: Container(
          color: Colors.grey[900],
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
