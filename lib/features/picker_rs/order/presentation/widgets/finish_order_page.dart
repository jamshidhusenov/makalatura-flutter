import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class FinishOrderPage extends StatelessWidget {
  const FinishOrderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff2f2f2),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: const Row(
          children: [
            Spacer(),
            Text("H047 6724 7614"),
            SizedBox(
              width: 10,
            ),
            Image(image: AssetImage("assets/icons/Badge.png")),
            Spacer(),
          ],
        ),
        backgroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Container(
              height: 100,
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: Colors.white,
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Ищем свободного курьера для ",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                  Text(
                    "ДОСТАВКИ!",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xff13B541),
                    ),
                  ),
                  Spacer(),
                  Row(
                    children: [
                      Text(
                        "Сбор продуктов закончено за:  ",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                        ),
                      ),
                      Text(
                        "03:15",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Color(0xffFF3300),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Spacer(),
            CupertinoButton(
              onPressed: () {

                context.pushReplacementNamed('PickerHomePage');
                // Navigator.pushReplacement(context,
                //     MaterialPageRoute(builder: (_) => const PickerHomePage()));
              },
              child: Container(
                height: 44,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  gradient: const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0xffff821a),
                      Color(0xffff3300),
                    ],
                  ),
                ),
                child: const Center(
                  child: Text(
                    "Выйти на главное",
                    style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                        fontFamily: "Sans",
                        color: Colors.white),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    
    );
  }
}
