import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kliply/const/image_const.dart';

class CurrentCoins extends StatelessWidget {
  const CurrentCoins({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: .all(width: 1.5, color: Color(0xFFB8860B)),
        borderRadius: .circular(20),
      ),
      child: Padding(
        padding: .symmetric(horizontal: 10.w, vertical: 5.h),
        child: Row(
          crossAxisAlignment: .center,
          mainAxisAlignment: .center,
          children: [
            Image.asset(ImageConst.coin, width: 18.w),
            SizedBox(width: 5.w),
            Text('10'),
          ],
        ),
      ),
    );
  }
}
