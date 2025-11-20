import 'package:admin_dash_board/widgets/custom_button.dart';
import 'package:admin_dash_board/widgets/title_text_field.dart';
import 'package:flutter/material.dart';

class QuickInvoiceForm extends StatelessWidget {
  const QuickInvoiceForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: TitleTextField(title: 'Customer Name', hint: 'Type Customer Name')),
            SizedBox(width: 16,),
            Expanded(child: TitleTextField(title: 'Customer Email', hint: 'Type Customer Email')),
          ],
        ),

        SizedBox(height: 24,),

        Row(
          children: [
            Expanded(child: TitleTextField(title: 'Item Name', hint: 'Type Item Name')),
            SizedBox(width: 16,),
            Expanded(child: TitleTextField(title: 'Item Mount', hint: 'Type Item Mount')),
          ],
        ),
      
        SizedBox(height: 24,),

        Row(
          children: [
            Expanded(child: CustomButton(
              textColor: const Color(0xFF4DB7F2),
              backgroundColor: Colors.transparent,
            )),
            SizedBox(width: 24,),
            Expanded(child: CustomButton()),
          ],
        )
      ],
    );
  }
}
