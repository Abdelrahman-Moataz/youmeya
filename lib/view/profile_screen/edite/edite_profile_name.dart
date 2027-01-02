import 'package:youmeya/consent/consent.dart';
import 'package:youmeya/controllers/profile_controller.dart';

class EditeProfileName extends StatelessWidget {
  const EditeProfileName({super.key});

  @override
  Widget build(BuildContext context) {
    var controller = Get.put(ProfileController());
    return SafeArea(
        child: Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: () {
                    Get.back();
                  },
                  icon: const BackArrowIcon(color: borderColor),
                ),
                Text(
                  context.l10n.editMyName,
                  style: const TextStyle(
                    color: borderColor,
                    fontSize: 16,
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.notification_add_outlined,
                      color: whiteColor),
                )
              ],
            ),
            20.heightBox,
            Obx(
              ()=> Column(
                children: [


                  40.heightBox,
                  customTextField(
                      title: context.l10n.labelName,
                      hint: context.l10n.labelName,
                      isPass: false,
                      controller: controller.nameController),
              
                  20.heightBox,
                  controller.isLoading.value
                      ? const CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation(mainColor),
                  )
                      : SizedBox(
                      width: context.screenWidth - 60,
                      child: ourButton(
                          onPress: () async {
                            controller.isLoading(true);
              
                            // if all password matched data base
                            await controller.updateProfileName(
                              name: controller.nameController.text,
                            );
                            VxToast.show(context, msg: context.l10n.updated);
                            Get.back();
                                                    },
                          color: mainColor,
                          textColor: whiteColor,
                          title: context.l10n.save)),
                ],
              ),
            ),
          ],
        ),
      ),
    ));
  }
}