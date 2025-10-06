import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_holo_date_picker/flutter_holo_date_picker.dart';
import 'package:makalatura/core/utils/image_zoom_dialog_util.dart';
import 'package:makalatura/features/receiving/receiving_purchase/presentation/manager/receiving_purchase_bloc.dart';

class ReceivingProductWidget extends StatefulWidget {
  final int id;
  final String title;
  final String image;
  final int count;

  const ReceivingProductWidget({
    super.key,
    required this.id,
    required this.title,
    required this.image,
    required this.count,
  });

  @override
  State<ReceivingProductWidget> createState() => _ReceivingProductWidgetState();
}

class _ReceivingProductWidgetState extends State<ReceivingProductWidget> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        //Navigator.push(context,
        //    MaterialPageRoute(builder: (_) => const InfoProductPage()));
      },
      child: Container(
        height: 83,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          boxShadow: const [
            BoxShadow(
              color: Color(0x1A7090B0),
              offset: Offset(0, 6),
              blurRadius: 8,
              spreadRadius: 0,
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: MediaQuery.of(context).size.width - 162,
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (context) =>
                            ImageZoomDialog(image: widget.image),
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: const Color(0xfff7f7f7),
                      ),
                      width: 48,
                      child: Image(image: NetworkImage(widget.image)),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.title,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: Color(0xff252A31),
                        ),
                      ),
                      const Spacer(),
                      const Text(
                        "8 990 сум",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Color(0xffFF831B),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Spacer(),
            SizedBox(
              width: 120,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    height: 22,
                    width: 60,
                    decoration: const BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(8),
                        bottomLeft: Radius.circular(8),
                      ),
                    ),
                    child: Center(
                      child: Text(
                        "# ${widget.id}",
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      const Text(
                        "Количество :",
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                          color: Colors.black,
                        ),
                      ),
                      Text(
                        "  ${widget.count}",
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 9),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BottomSheetInvoice extends StatefulWidget {
  const BottomSheetInvoice({super.key});

  @override
  State<BottomSheetInvoice> createState() => _BottomSheetInvoiceState();
}

class _BottomSheetInvoiceState extends State<BottomSheetInvoice> {
  DateTime? datePicked;
  String datestr = "введите дату";

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 350,
      width: MediaQuery.of(context).size.width,
      decoration: const BoxDecoration(
        color: Colors.white, // Set your desired height

        borderRadius: BorderRadius.only(
          topRight: Radius.circular(20),
          topLeft: Radius.circular(20),
        ),
      ),
      child: StatefulBuilder(
        builder: (BuildContext context, StateSetter stateSetter) {
          return BlocConsumer<ReceivingPurchaseBloc, ReceivingPurchaseState>(
            listener: (context, state) {},
            builder: (context, state) {
              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(
                      top: 16,
                      left: 16,
                      right: 16,
                    ),
                    child: Row(
                      children: [
                        const Text(
                          "Совершить покупку",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const Spacer(),
                        GestureDetector(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: const Icon(CupertinoIcons.xmark),
                        ),
                      ],
                    ),
                  ),
                  const Divider(),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        GestureDetector(
                          onTap: () async {
                            datePicked = await DatePicker.showSimpleDatePicker(
                              context,
                              // initialDate: DateTime(2020),
                              titleText: "Выберите дату",
                              firstDate: DateTime(2024),
                              lastDate: DateTime(2025),
                              backgroundColor: const Color(0xffff821a),
                              textColor: Colors.white,
                              dateFormat: "dd-MMMM-yyyy",
                              locale: DateTimePickerLocale.ru,
                              looping: true,
                              confirmText: "Oк",
                              cancelText: "Oтменить",
                            );
                            setState(() {
                              datestr =
                                  "${datePicked?.day.toString().padLeft(2, "0")}.${datePicked?.month.toString().padLeft(2, '0')}.${datePicked?.year}";
                            });
                          },
                          child: Container(
                            height: 30,
                            width: 100,
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: (datestr == "введите дату")
                                    ? Colors.red
                                    : Colors.black,
                                width: 1,
                              ),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Center(
                              child: Text(
                                datestr,
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: (datestr == "введите дату")
                                      ? Colors.red
                                      : Colors.black,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}
