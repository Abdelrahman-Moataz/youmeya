import 'package:youmeya/consent/consent.dart';

/// One service tile on the home screen.
///
/// The six service pictures have their English names drawn into the artwork
/// itself, so a translated label alone would stay hidden behind the picture.
/// In Arabic the tile shows the translated name in a strip along the bottom,
/// which also covers the English word in the picture; in English the artwork
/// already carries the name and nothing extra is drawn.
Widget homeWidget(
    {Function()? onTap,
    String? title,
    String? img,
    double? h,
    double? w,
    Color? color,
    bool showLabel = false}) {
  return InkWell(
    onTap: onTap,
    child: Container(
      height: h,
      width: w,
      decoration: BoxDecoration(
          //color: color!,
          borderRadius: BorderRadius.circular(20),
          border: const Border(
            top: BorderSide(color: borderColor),
            bottom: BorderSide(color: borderColor),
            left: BorderSide(color: borderColor),
            right: BorderSide(color: borderColor),
          )),
      child: Stack(
        children: [
          Image.asset(img!, fit: BoxFit.fill, width: w! * 2.0),
          if (showLabel)
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                width: double.infinity,
                color: mainColor.withOpacity(0.95),
                padding:
                    const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
                child: Text(
                  title!,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: whiteColor,
                    fontFamily: interThin,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
        ],
      ),
    ),
  );
}
