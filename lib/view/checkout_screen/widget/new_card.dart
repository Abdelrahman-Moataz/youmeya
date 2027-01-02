import 'package:youmeya/consent/consent.dart';

Widget newCard(
    {required BuildContext context1, required BuildContext context2}) {
  final w = MediaQuery.of(context1).size.width;
  final h = MediaQuery.of(context2).size.height;
  return Column(
    children: [
      Container(
        height: h * 0.09,
        width: w,
        decoration: const BoxDecoration(
            color: mainColor,
            border: Border(
              top: BorderSide(color: borderColor),
              right: BorderSide(color: borderColor),
              left: BorderSide(color: borderColor),
            ),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(30),
              topRight: Radius.circular(30),
            )),
        child: Align(
          alignment: AlignmentDirectional.centerStart,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              context1.l10n.orderDetailsTitle,
              style: const TextStyle(
                  fontSize: 18, color: whiteColor, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
      Container(
        height: h * 0.09,
        width: w,
        decoration: const BoxDecoration(
          color: whiteColor,
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(30),
            bottomRight: Radius.circular(30),
          ),
          border: Border(
            bottom: BorderSide(color: borderColor),
            right: BorderSide(color: borderColor),
            left: BorderSide(color: borderColor),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Row(
                children: [
                  Text(
                    context1.l10n.serviceLabel,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(
                    width: w * 0.37,
                  ),
                  Text(
                    localizedServiceName(context1.l10n, 'Dry Clean & Iron'),
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              Row(
                children: [
                  Text(context1.l10n.numberOfItemsLabel,
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  SizedBox(
                    width: w * 0.22,
                  ),
                  Text(context1.l10n.numberOfItems(1),
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
            ],
          ),
        ),
      ),
    ],
  );
}
