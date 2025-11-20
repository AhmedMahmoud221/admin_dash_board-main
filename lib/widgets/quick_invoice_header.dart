import 'package:admin_dash_board/utils/app_styles.dart';
import 'package:flutter/material.dart';

class QuickInvoiceHeader extends StatelessWidget {
  const QuickInvoiceHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text('Quick Invoice',
        style: AppStyles.styleSemiBold20,
        ),
        
        Spacer(),

        Container(
          width: 48,
          height: 48,
          decoration: ShapeDecoration(
            shape:OvalBorder(),
            color: Color(0xFFFAFAFA), 
          ),
          child: Icon(
            Icons.add,
            color: Color(0xff4EB7F2),
          ),
        )
      ],
    );
  }
}