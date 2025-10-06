import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:makalatura/core/theme/app_colors.dart';
import 'package:makalatura/core/theme/app_text_styles.dart';

class DateTimeTimerWidget extends StatefulWidget {
  final DateTime targetTime;
  final bool greenColor;
  const DateTimeTimerWidget({
    super.key,
    required this.targetTime,
    this.greenColor = false,
  });

  @override
  // ignore: library_private_types_in_public_api
  _DateTimeTimerWidgetState createState() => _DateTimeTimerWidgetState();
}

class _DateTimeTimerWidgetState extends State<DateTimeTimerWidget> {
  late Timer _timer;
  Duration _remainingTime = Duration.zero;
  bool _isAscending = false;

  @override
  void initState() {
    super.initState();
    if (widget.targetTime.isAfter(DateTime.now())) {
      _isAscending = true;
      _remainingTime = widget.targetTime.difference(DateTime.now());
    } else {
      _isAscending = false;
      _remainingTime = DateTime.now().difference(widget.targetTime);
    }
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_isAscending) {
          _remainingTime -= const Duration(seconds: 1);
          if (_remainingTime.isNegative) {
            _remainingTime = Duration.zero;
            _isAscending = false;
            setState(() {});
          }
        } else {
          _remainingTime += const Duration(seconds: 1);
        }
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 20.h,
      padding: EdgeInsets.symmetric(horizontal: 5.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: (_isAscending || widget.greenColor)
            ? AppColors.textGreen
            : AppColors.red,
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Center(
          child: Text(
            _remainingTime.inHours == 0
                ? "${(_remainingTime.inMinutes % 60).toString().padLeft(2, '0')}:${(_remainingTime.inSeconds % 60).toString().padLeft(2, '0')}"
                : "${((_remainingTime.inHours % 24).toString().padLeft(2, '0'))}:${(_remainingTime.inMinutes % 60).toString().padLeft(2, '0')}:${(_remainingTime.inSeconds % 60).toString().padLeft(2, '0')}",
            style: AppTextStyles.s10HourStyle,
          ),
        ),
      ),
    );
  }
}
