import 'package:flutter/material.dart';

class ImageTextRow extends StatelessWidget {
  final String imagePath;
  final String text;
  final double imageWidth;
  final double imageHeight;
  final TextStyle? textStyle;
  final VoidCallback? onPressed;

  const ImageTextRow({
    super.key,
    required this.imagePath,
    required this.text,
    this.imageWidth = 24,
    this.imageHeight = 24,
    this.textStyle,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: onPressed ?? () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(50),
            side: const BorderSide(color: Colors.black12),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              imagePath,
              width: imageWidth,
              height: imageHeight,
            ),
            const SizedBox(width: 8),
            Text(
              text,
              style: textStyle ??
                  const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
