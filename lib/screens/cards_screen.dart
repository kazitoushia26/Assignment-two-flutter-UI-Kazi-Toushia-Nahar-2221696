import 'package:flutter/material.dart';

class CardsScreen extends StatelessWidget {
  const CardsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'Cards Page',
        style: Theme.of(context).textTheme.headlineSmall,
      ),
    );
  }
}
