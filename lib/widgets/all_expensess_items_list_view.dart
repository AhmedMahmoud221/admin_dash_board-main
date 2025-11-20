import 'package:admin_dash_board/models/all_expensess_item_model.dart';
import 'package:admin_dash_board/utils/app_images.dart';
import 'package:admin_dash_board/widgets/all_expensess_item.dart';
import 'package:flutter/material.dart';

class AllExpensessItemsListView extends StatefulWidget {
  const AllExpensessItemsListView({super.key});

  @override
  State<AllExpensessItemsListView> createState() => _AllExpensessItemsListViewState();
}

class _AllExpensessItemsListViewState extends State<AllExpensessItemsListView> {
  final items = [
    AllExpensessItemModel(
      image: Assets.imagesExpenses, 
      title: 'Balance', 
      date: 'April 2022', 
      price: r'$20,129',
      ),
      AllExpensessItemModel(
      image: Assets.imagesExpenses, 
      title: 'Income', 
      date: 'April 2022', 
      price: r'$20,129',
      ),
      AllExpensessItemModel(
      image: Assets.imagesExpenses, 
      title: 'Expenses', 
      date: 'April 2022', 
      price: r'$20,129',
      ),
  ];

  int selectedIndex = 0 ;

  @override
  Widget build(BuildContext context) {
    return Row(
      // children: items.map((e) => Expanded(child: AllExpensessItem(itemModel: e))).toList(),
      children: items.asMap().entries.map((e)  // we used asMap Because it allows me to use padding 
      {
        int index = e.key;
        var item = e.value;

        if (index == 1 ) {
          return Expanded(
            child: GestureDetector(
              onTap: () {
                updateIndex(index);
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                child: AllExpensessItem(
                  isSelected: selectedIndex == index,
                  itemModel: item,
                ),
              ),
            ),
          );
        } else {
          return Expanded(
            child: GestureDetector(
               onTap: () {
                updateIndex(index);
              },
              child: AllExpensessItem(
                itemModel: item,
                isSelected: selectedIndex == index,
              ),
            ),
          );
        }
      }).toList(),
    );

  }
  
  void updateIndex(int index) {
    setState(() {
      selectedIndex = index;
    });
  }
}


