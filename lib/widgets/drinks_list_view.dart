import 'package:coffee_app/models/drinks_data.dart';
import 'package:coffee_app/pages/drink_details.dart';
import 'package:coffee_app/widgets/drink_card.dart';
import 'package:flutter/material.dart';

class DrinksListView extends StatefulWidget {
  const DrinksListView({super.key});

  @override
  State<DrinksListView> createState() => _DrinksListViewState();
}

class _DrinksListViewState extends State<DrinksListView> {
  ScrollController controller = ScrollController();
  

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      controller: controller,
      scrollDirection: Axis.vertical,
      itemCount: drinks.length,
      itemBuilder: (context, index) {
        return AnimatedBuilder(
          animation: controller,
          builder: (context, child) {
            double offset = 0;
            if (controller.hasClients) {
              offset = controller.offset / 100 - index;
            }
            offset = offset.clamp(0, 1);
            return Transform.scale(
              scale: 1 - (offset * 0.2),
              child: GestureDetector(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (c) => DrinkDetails(index:index)),
                ),
                child: DrinkCard(drink: drinks[index]),
              ),
            );
          },
        );
      },
    );
  }
}
