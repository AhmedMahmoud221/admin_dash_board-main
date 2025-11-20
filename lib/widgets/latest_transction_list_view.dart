import 'package:admin_dash_board/models/user_info_model.dart';
import 'package:admin_dash_board/utils/app_images.dart';
import 'package:admin_dash_board/widgets/user_info_list_tile.dart';
import 'package:flutter/material.dart';

class LatestTransctionListView extends StatelessWidget {
  const LatestTransctionListView({super.key});

  static const items = [
    UserInfoModel(image: Assets.imagesMadrani, title: 'Madrani Andi', subTitle: 'Madraniandi20@gmail.com'),
    UserInfoModel(image: Assets.imagesJosua, title: 'Madrani Andi', subTitle: 'Madraniandi20@gmail.com'),
    UserInfoModel(image: Assets.imagesMadrani, title: 'Madrani Andi', subTitle: 'Madraniandi20@gmail.com'),
  ];
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: items
          .map((e) => 
            IntrinsicWidth(
              child: UserInfoListTile(userInfoModel: e)))
              .toList(),
      ),
    );

    // return SizedBox(            
    //   height: 80,
    //   child: ListView.builder(
    //     scrollDirection: Axis.horizontal,
    //     itemCount: items.length,
    //     itemBuilder: (context, index) {
    //       return IntrinsicWidth(
    //         child: UserInfoListTile(
    //           userInfoModel: items[index],
    //         ),
    //       );
    //     }
    //   ),
    // );
  }
}