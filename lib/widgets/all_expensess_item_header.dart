import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class AllExpensessItemHeader extends StatelessWidget {
  const AllExpensessItemHeader({super.key, required this.image, this.imageBackground, this.imageColor});

  final String image;
  final Color? imageBackground, imageColor;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(8),
          width: 60,
          height: 60,
          decoration: ShapeDecoration(
            color: imageBackground ?? const Color(0XFFFAFAFA),
            shape: OvalBorder(),
            ),
            child: SvgPicture.asset(image, 
            colorFilter: imageColor != null 
            ? ColorFilter.mode(imageColor!, BlendMode.srcIn)
            : null,
            ),
        ),
        Expanded(child: SizedBox()),
        Transform.rotate(
            angle: -1.57079633 * 2,
            child: Icon(
              Icons.arrow_back_ios_new_outlined,
              color: imageColor == null ? Color(0XFF064061) : Colors.white,
          ),
        ),
      ],
    );
  }
}