import 'package:flutter/material.dart';

import '../../../widgets/custom_btn.dart';

class Welcome extends StatelessWidget {
  final String? image;
  final String? title;
  final String mainImage;
  final String? description;
  final Widget? extraWidget;
  final Widget navigationWidget;
  final String btnText;
  final bool isFilled;

  const Welcome({
    super.key,
    required this.mainImage,
    this.title,
    this.image,
    this.description,
    this.extraWidget,
    required this.isFilled,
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
              title.toString(),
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
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 15),
                child: extraWidget ?? extraWidget,
              ),
            ),

            // Padding(
            //   padding: const EdgeInsets.symmetric(vertical: 15),
            //   child:SizedBox(child: extraWidget?? const SizedBox.shrink())  ,
            // ),
            CustomBtn(
              btnText:isFilled? btnText:"",
              handleBtn: isFilled
                  ? () {
                      Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                              builder: (context) => navigationWidget));
                    }
                  : null,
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
