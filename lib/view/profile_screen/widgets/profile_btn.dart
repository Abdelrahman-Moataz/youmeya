import 'package:youmeya/consent/consent.dart';

Widget profileBtn({Function()? onTap, String? title, IconData? icon}) {
  return InkWell(
    onTap: onTap,
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CircleAvatar(
          radius: 20,
          backgroundColor: mainColor,
          foregroundColor: Colors.grey[200],
          child: Icon(icon),
        ),
        Expanded(
          child: Text(
            title!,
            textAlign: TextAlign.start,
          ),
        ),
        const ForwardChevronIcon(),
      ],
    ),
  );
}
