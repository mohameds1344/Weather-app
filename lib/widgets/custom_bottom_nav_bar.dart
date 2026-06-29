import 'dart:ui';

import 'package:flutter/material.dart';

class customBottomWidget extends StatelessWidget {
  const customBottomWidget({
    super.key,
    required this.selectedIndex,
    required this.onItemTapped,
  });

  final int selectedIndex;
  final ValueChanged<int> onItemTapped;

  Widget buildItem(String out,String fill, int index) {
    bool isSelected = selectedIndex == index;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(25),
        onTap: () {
          onItemTapped(index);
        },
        child:Container(
          
          padding: EdgeInsets.all(10),
          
          child: Image.asset(
            isSelected ? fill : out,
            width: 60,
            height: 40,
            color: isSelected ? Colors.white : Colors.white54,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5, left: 15, right: 15),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(25),
        
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20,sigmaY: 20),
          child: Container(
            height: 60,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.14),
              borderRadius: BorderRadius.circular(25),
             border: Border.all(
              color: Colors.white.withOpacity(0.2),
             )
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                buildItem("assets/home_out.png","assets/home_fill.png", 0),
                buildItem("assets/search_out.png","assets/search_fill.png", 1),
                buildItem("assets/menu.png","assets/menu.png", 2),
          
              ],
            ),
          ),
        ),
      ),
    );
  }
}
