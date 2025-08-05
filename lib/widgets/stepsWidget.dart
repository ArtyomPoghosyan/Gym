import 'package:flutter/material.dart';

import '../../../configs/strings/strings.dart';
import '../../../widgets/custom_btn.dart';

class Welcome extends StatelessWidget {
  final String? image;
  final String title;
  final String mainImage;
  final String? description;
  final Widget? extraWidget;
  final Widget navigationWidget;
  final String btnText;

  const Welcome({
    super.key,
    required this.mainImage,
    required this.title,
    this.image,
    this.description,
    this.extraWidget,
    required this.navigationWidget,
    required this.btnText,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            // Center(
            //   child: Image.asset(
            //     "https://cdn-exercisedb.vercel.app/api/v1/images/GrO65fd.gif",
            //     height: 200,
            //     width: 200,
            //     fit: BoxFit.cover,
            //   ),
            // ),
            SizedBox(
              height: 230,
              child: Center(
                child: Image.asset(
                  mainImage,
                ),
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            image != null
                ? Image.asset(
                    color: Colors.white,
                    image!,
                    height: 50,
                  )
                : const SizedBox.shrink(),
            image != null
                ? const SizedBox(
                    height: 20,
                  )
                : const SizedBox.shrink(),
            Text(
              title,
              style: const TextStyle(
                  fontSize: 22,
                  color: Colors.green,
                  fontWeight: FontWeight.w500),
            ),
            description != null
                ? Padding(
                    padding:
                        const EdgeInsets.only(top: 20, left: 20, right: 20),
                    child: Text(
                      description!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Colors.white),
                    ),
                  )
                : const SizedBox.shrink(),
            Expanded(
              child:  Padding(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  child:
                      extraWidget ?? extraWidget,
                ),
              ),

            // Padding(
            //   padding: const EdgeInsets.symmetric(vertical: 15),
            //   child:SizedBox(child: extraWidget?? const SizedBox.shrink())  ,
            // ),
            CustomBtn(
              btnText: btnText,
              handleBtn: () {
                Navigator.pushReplacement(context,
                    MaterialPageRoute(builder: (context) => navigationWidget));
              },
            ),
            const SizedBox(
              height: 30,
            )
          ],
        ),
      ),
    );
  }
}
