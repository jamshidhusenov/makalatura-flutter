import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class FinishPurchasePage extends StatelessWidget {
  const FinishPurchasePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      backgroundColor: const Color(0xfff2f2f2),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Spacer(),

            const Image(
              image: AssetImage(
                "assets/icons/Successicon.png",
              ),
            ),
            
            const Text(
              "Заказ “H047 6724 7614” принят!",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),
            const Text(
              "Заказ было успешно принято",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: Color(0xff8F8F8F),
              ),
            ),
            const Spacer(),
            CupertinoButton(
              onPressed: () {
                context.pushReplacementNamed('ReceivingHomePage');

                // Navigator.pushReplacement(
                //   context,
                //   MaterialPageRoute(
                //     builder: (_) => const ReceivingHomePage(),
                //   ),
                // );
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
