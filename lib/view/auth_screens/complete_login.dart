import 'package:youmeya/consent/consent.dart';
import 'package:youmeya/view/nav_bar/nav_bar.dart';

import '../../controllers/auth_controller.dart';

class CompleteLogin extends StatefulWidget {
  const CompleteLogin({super.key});

  @override
  State<CompleteLogin> createState() => _CompleteLoginState();
}

class _CompleteLoginState extends State<CompleteLogin> {



  @override
  final _formKey = GlobalKey<FormState>();
 // Add GlobalKey<FormState>
  var controller = Get.put(AuthController());

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(18.0),
          child: Form(
            key: _formKey,
            child: ListView(
              shrinkWrap: true,
              children: [
                Column(
                  children: [
                    context.l10n.completeRegistration
                        .text
                        .fontFamily(medium)
                        .center
                        .black
                        .size(18)
                        .make(),
                    15.heightBox,
                    customTextField(
                      hint: context.l10n.yourNameHint,
                      title: context.l10n.yourName,
                      isPass: false,
                      controller: controller.nameController,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return context.l10n.enterName;
                        }
                        return null;
                      },
                    ),
                    customTextField(
                      hint: context.l10n.phoneNumberHint,
                      title: context.l10n.phoneNumber,
                      isPass: false,
                      controller: controller.phoneNumberController,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return context.l10n.enterPhone;
                        }
                        return null;
                      },
                    ),
                    customTextField(
                      hint: context.l10n.addressLabelHint,
                      title: context.l10n.addressLabel,
                      isPass: false,
                      controller: controller.addressController,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return context.l10n.enterAddressLabel;
                        }
                        return null;
                      },
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: customTextField(
                            hint: context.l10n.buildingNameHint,
                            title: context.l10n.buildingName,
                            isPass: false,
                            controller: controller.buildingNameController,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return context.l10n.enterAddressLabel;
                              }
                              return null;
                            },
                          ),
                        ),
                        10.widthBox,
                        Expanded(
                          child: customTextField(
                            hint: context.l10n.buildingNumberHint,
                            title: context.l10n.buildingNumber,
                            isPass: false,
                            controller: controller.buildingNumberController,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return context.l10n.enterAddressLabel;
                              }
                              return null;
                            },
                          ),
                        )
                      ],
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: customTextField(
                            hint: context.l10n.floorNumberHint,
                            title: context.l10n.floorNumber,
                            isPass: false,
                            controller: controller.floorNumberController,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return context.l10n.enterAddressLabel;
                              }
                              return null;
                            },
                          ),
                        ),
                        10.widthBox,
                        Expanded(
                          child: customTextField(
                            hint: context.l10n.flatNumberHint,
                            title: context.l10n.flatNumber,
                            isPass: false,
                            controller: controller.flatNumberController,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return context.l10n.enterAddressLabel;
                              }
                              return null;
                            },
                          ),
                        )
                      ],
                    ),
                    customTextField(
                      hint: context.l10n.addressDetailsHint,
                      title: context.l10n.addressDetails,
                      isPass: false,
                      controller: controller.moreDetailsController,
                      mLine: 3,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return context.l10n.enterAddressLabel;
                        }
                        return null;
                      },
                    ),
                    15.heightBox,
                    controller.isLoading(false)
                        ? const Padding(
                      padding: EdgeInsets.only(left: 150,right: 150),
                      child: CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation(mainColor),
                      ),
                    )
                        :
                    ourButton(
                        onPress: () async{
                          controller.isLoading(true);
                          if (_formKey.currentState!.validate()) {
                            _formKey.currentState!.save();

                            try {

                              await controller.storeUserLocationData(
                                address: controller.addressController.text,
                                buildingName:
                                controller.buildingNameController.text,
                                buildingNumber: controller
                                    .buildingNumberController.text,
                                floorNumber:
                                controller.floorNumberController.text,
                                flatNumber:
                                controller.flatNumberController.text,
                                moreDetails:
                                controller.moreDetailsController.text,
                              );

                             await controller
                                  .storeUserCompleteData(

                                      name: controller.nameController.text,
                                      phoneNumber:
                                          controller.phoneNumberController.text)
                                  .then((value) {
                                VxToast.show(context, msg: context.l10n.loggedIn,showTime: 6000);
                                controller.addressController.clear();
                                controller.buildingNameController.clear();
                                controller.buildingNumberController.clear();
                                controller.floorNumberController.clear();
                                controller.flatNumberController.clear();
                                controller.moreDetailsController.clear();

                                controller.isLoading(false);
                                Get.offAll(() =>  NavBar(currentIndex: 0.obs,),transition: Transition.fade);
                              });
                            } catch (e) {
                              VxToast.show(context, msg: e.toString());
                            }
                          }
                        },
                        color: mainColor,
                        textColor: whiteColor,
                        title: context.l10n.save),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
