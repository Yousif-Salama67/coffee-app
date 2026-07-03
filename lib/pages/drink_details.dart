import 'package:flutter/material.dart';
import 'package:coffee_app/models/drinks_data.dart';

class DrinkDetails extends StatefulWidget {
    const DrinkDetails({
    super.key,
    required this.index,
  });
final int index;
  @override
  State<DrinkDetails> createState() => _DrinkDetailsState();
}

class _DrinkDetailsState extends State<DrinkDetails> {
  late final PageController _controller;
  double _currentPage = 0;
  bool isIced = false;
  int nomOfItems = 1;
  List<double> drinksIconSize = [22, 30, 35, 40];
  List<String> drinksSize = ["Small", "Meduim", "Large", "X Large"];

  @override
  void initState() {
     _currentPage = widget.index.toDouble();
     _controller = PageController(
    viewportFraction: 0.5,
    initialPage: widget.index,
  );
    _controller.addListener(() {
      setState(() {
        _currentPage = _controller.page ?? 1;
      });
    });
    super.initState();
  }

  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Positioned(
            top: 48,
            left: 20,
            right: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      drinks[_currentPage.round()].name,
                      style: TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      "${drinks[_currentPage.round()].cups} ${drinks[_currentPage.round()].desc}",
                      style: TextStyle(
                        color: Colors.grey.shade700,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                Text(
                  drinks[_currentPage.round()].price,
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
              ],
            ),
          ),

          Positioned(
            top: -50,
            bottom: 0,
            left: 0,
            right: 0,
            child: PageView.builder(
              controller: _controller,
              scrollDirection: Axis.horizontal,
              itemCount: drinks.length,
              itemBuilder: (context, index) {
                final scale = 1 - (_currentPage - index).abs() * 1;
                final translateY = (_currentPage - index).abs() * 90;
                return Transform.translate(
                  offset: Offset(0, translateY),
                  child: Transform.scale(
                    scale: scale.clamp(0.5, 1.0),
                    child: Stack(
                      children: [
                        Positioned(
                          bottom: 300,
                          right: 0,
                          left: 0,
                          child: Image(
                            image: AssetImage("assets/drinks/shadow.png"),
                          ),
                        ),
                        Image(
                          image: AssetImage(drinks[index].image),
                          height: 900,
                          fit: BoxFit.contain,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          Positioned(
            bottom: 130,
            left: 20,
            right: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(4, ((index) {
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedIndex = index;
                    });
                  },
                  child: Column(
                    children: [
                      Container(
                        width: 55,
                        height: 55,
                        decoration: BoxDecoration(
                          color: selectedIndex == index
                              ? Colors.orange
                              : Colors.white,
                          shape: BoxShape.circle,
                          border: Border.all(width: 1, color: Colors.black87),
                        ),
                        child: Icon(
                          Icons.local_drink_outlined,
                          size: drinksIconSize[index],
                          color: selectedIndex == index
                              ? Colors.white
                              : Colors.black54,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        drinksSize[index],
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                );
              })),
            ),
          ),

          Positioned(
            bottom: 50,
            left: 20,
            right: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 165,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 7),
                    child: Center(
                      child: Stack(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    isIced = false;
                                  });
                                },
                                child: Container(
                                  width: 75,
                                  height: 41,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(25),
                                    color: isIced
                                        ? Colors.transparent
                                        : Colors.white,
                                    boxShadow: isIced
                                        ? null
                                        : [
                                            BoxShadow(
                                              color: Colors.black12,
                                              blurRadius: 1,
                                              spreadRadius: 3,
                                            ),
                                          ],
                                  ),
                                  child: Center(
                                    child: Text(
                                      "Hot",
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.w600,
                                        letterSpacing: 1,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    isIced = true;
                                  });
                                },
                                child: Container(
                                  width: 75,
                                  height: 41,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(25),
                                    color: isIced
                                        ? Colors.white
                                        : Colors.transparent,
                                    boxShadow: isIced
                                        ? [
                                            BoxShadow(
                                              color: Colors.black12,
                                              blurRadius: 1,
                                              spreadRadius: 3,
                                            ),
                                          ]
                                        : null,
                                  ),
                                  child: Center(
                                    child: Text(
                                      "Iced",
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.w600,
                                        letterSpacing: 1,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Container(
                  width: 165,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(25),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 10,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              if (nomOfItems == 1) {
                                return;
                              }
                              nomOfItems--;
                            });
                          },
                          child: Text(
                            "-",
                            style: TextStyle(
                              fontSize: 33,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        Text(
                          nomOfItems.toString(),
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              nomOfItems++;
                            });
                          },
                          child: Text(
                            "+",
                            style: TextStyle(
                              fontSize: 25,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
