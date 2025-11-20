import 'package:admin_dash_board/models/all_expensess_item_model.dart';
import 'package:admin_dash_board/utils/app_styles.dart';
import 'package:admin_dash_board/widgets/all_expensess_item_header.dart';
import 'package:flutter/material.dart';

class InActiveAllExpensessItem extends StatelessWidget {
  const InActiveAllExpensessItem({
    super.key,
    required this.itemModel,
  });

  final AllExpensessItemModel itemModel;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: ShapeDecoration(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          side: const BorderSide(width: 1, color: Color(0xFFF1F1F1),),
          borderRadius: BorderRadiusGeometry.circular(12),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AllExpensessItemHeader(image: itemModel.image,),
    
          SizedBox(height: 34),
    
          Text(
            itemModel.title,
            style: AppStyles.styleMedium16,
          ),
    
          SizedBox(height: 8),
    
           Text(
            itemModel.date,
            style: AppStyles.styleRegular14,
          ),
    
          SizedBox(height: 16),
    
           Text(
            itemModel.price,
            style: AppStyles.styleSemiBold24,
          )
        ],
      ),
    );
  }
}






class ActiveAllExpensessItem extends StatelessWidget {
  const ActiveAllExpensessItem({
    super.key,
    required this.itemModel,
  });

  final AllExpensessItemModel itemModel;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: ShapeDecoration(
        color: Color(0xFF4DB7F2),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(12),
        ) 
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AllExpensessItemHeader(
            image: itemModel.image,
            imageColor: Colors.white,
            imageBackground: Colors.white.withOpacity(0.1),
            ),
    
          SizedBox(height: 34),
    
          Text(
            itemModel.title,
            style: AppStyles.styleMedium16.copyWith(
              color: Colors.white,
            )
          ),
    
          SizedBox(height: 8),
    
           Text(
            itemModel.date,
            style: AppStyles.styleRegular14.copyWith(
              color: Color(0xFFFAFAFA),
            )
          ),
    
          SizedBox(height: 16),
    
           Text(
            itemModel.price,
            style: AppStyles.styleSemiBold24.copyWith(
              color: Colors.white,
            )
          )
        ],
      ),
    );
  }
}


