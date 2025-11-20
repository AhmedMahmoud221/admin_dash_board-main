import 'package:admin_dash_board/widgets/all_expensess.dart';
import 'package:admin_dash_board/widgets/custom_drawer.dart';
import 'package:admin_dash_board/widgets/quick_invoice.dart';
import 'package:flutter/material.dart';

class DashBoardDesktopLayout extends StatelessWidget {
  const DashBoardDesktopLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: CustomDrawer()), // First Screen Drawer
        SizedBox(width: 32), // space between
        Expanded(
          flex: 2,
          child: Column(
            children: [
              SizedBox(
                height: 40,
              ),
              AllExpensess(),
              SizedBox(height: 20,),
              QuickInvoice(),
            ]
          ),
        ), // Second Screen All Expensess
      ],
    );
  }
}
