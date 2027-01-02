import 'package:youmeya/consent/consent.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 20, right: 20),
            child: Column(
              children: [
                20.heightBox,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                        onPressed: () {
                          Get.back();
                        },
                        icon: const BackArrowIcon()),
                    Text(context.l10n.aboutTitle,
                        style: const TextStyle(fontWeight: FontWeight.bold),),
                  Text("            "),
                  ],
                ),
                10.heightBox,
                Text(context.l10n.aboutIntro),
                10.heightBox,
                Text(context.l10n.aboutMissionTitle,
                  style: const TextStyle(fontWeight: FontWeight.bold),),
                10.heightBox,
                Text(context.l10n.aboutMission),
                10.heightBox,
                Text(context.l10n.aboutWhyTitle,
                  style: const TextStyle(fontWeight: FontWeight.bold),),
                10.heightBox,
                Text(context.l10n.aboutWhy),
                10.heightBox,
                Text(context.l10n.aboutContactTitle,
                  style: const TextStyle(fontWeight: FontWeight.bold),),
                10.heightBox,

                Text(context.l10n.aboutContactBody),
                20.heightBox,
                Text(context.l10n.aboutEmail),
                20.heightBox,
                Text(context.l10n.aboutThanks),

              ],
            ),
          ),
        ],
      ),
    );
  }
}
