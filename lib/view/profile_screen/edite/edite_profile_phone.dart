import 'package:youmeya/consent/consent.dart';
import 'package:youmeya/controllers/profile_controller.dart';


class EditeProfilePhone extends StatelessWidget {
  const EditeProfilePhone({super.key});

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
                      context.l10n.editMyPhone,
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
                          title: context.l10n.phoneNumber,
                          hint: context.l10n.phoneNumber,
                          isPass: false,
                          controller: controller.phoneNumberController),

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
                                await controller.updateProfile(

                                  phoneNumber: controller.phoneNumberController.text,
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