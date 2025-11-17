import 'package:book_store/features/home/data/models/book_model/book_model.dart';
import 'package:flutter/material.dart';
import 'package:book_store/core/widgets/customButton.dart';
import 'package:url_launcher/url_launcher.dart';

class BookAction extends StatelessWidget {
  const BookAction({super.key, required this.bookModel});
  final BookModel bookModel;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Custombutton(
            onPressed: () {},
            title: "19.99€",
            backgroundColor: Colors.white,
            textColor: Colors.black,
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(12),
              topLeft: Radius.circular(12),
            ),
          ),
        ),
        Expanded(
          child: Custombutton(
            onPressed: () async {
              Uri url = Uri.parse(bookModel.volumeInfo.infoLink ?? "");

              if (await canLaunchUrl(url)) {
                await launchUrl(url);
              }
            },
            backgroundColor: const Color(0xffEF8262),
            textColor: Colors.white,
            borderRadius: const BorderRadius.only(
              bottomRight: Radius.circular(12),
              topRight: Radius.circular(12),
            ),
            title: 'Free preview',
          ),
        ),
      ],
    );
  }
}
