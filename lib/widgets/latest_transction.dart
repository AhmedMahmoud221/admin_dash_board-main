import 'package:admin_dash_board/utils/app_styles.dart';
import 'package:admin_dash_board/widgets/latest_transction_list_view.dart';
import 'package:flutter/material.dart';

class LatesTransction extends StatelessWidget {
  const LatesTransction({super.key});
 
  @override 
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Lates Transaction',
        style: AppStyles.styleMedium16,
        ),

        SizedBox(height: 16,),

        LatestTransctionListView(),
      ],
    );
  }
}

