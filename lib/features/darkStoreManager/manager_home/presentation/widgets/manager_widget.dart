import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:makalatura/core/theme/app_colors.dart';
import 'package:makalatura/core/theme/app_text_styles.dart';

class ManagerCardWidget extends StatelessWidget {
  final String title;
  final String iconPath;
  final List<AboutCards> listAboutCards;

  const ManagerCardWidget({
    super.key,
    required this.title,
    required this.iconPath,
    required this.listAboutCards,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 160.h,
      width: MediaQuery.of(context).size.width - 32,
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
      color: AppColors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Image(width: 24, height: 24, image: AssetImage(iconPath)),
              const SizedBox(width: 5),
              Text(title, style: AppTextStyles.s14cTPfw500),
            ],
          ),
          Row(
            children: [
              const Expanded(flex: 1, child: SizedBox()),
              Expanded(
                flex: 3,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      for (int i = 0; i < listAboutCards.length; i++)
                        Row(
                          children: [
                            Text(
                              listAboutCards[i].title,
                              style: AppTextStyles.s12cTPfw500,
                            ),
                            const Spacer(),
                            Text(
                              listAboutCards[i].count.toString(),
                              style: TextStyle(
                                color: listAboutCards[i].color == 'g'
                                    ? Colors.green
                                    : listAboutCards[i].color == 'y'
                                    ? const Color(0xffEEBA00)
                                    : Colors.redAccent,
                                fontSize: 13,
                                fontFamily: "VeloSans",
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 10),
        ],
      ),
    );
  }
}

///
class AboutCards {
  final String title;
  final String count;
  final String color;

  AboutCards({required this.title, required this.count, required this.color});
}
