import 'package:youmeya/consent/consent.dart';
import 'package:youmeya/view/saved_addresses/saved_addresses_screen.dart';

import '../../controllers/auth_controller.dart';

final _formKey = GlobalKey<FormState>(); // Add GlobalKey<FormState>
var controller = Get.put(AuthController());

class AddNewAdress extends StatelessWidget {
  const AddNewAdress({super.key});

  @override
  Widget build(BuildContext context) {


    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text(context.l10n.addNewAddress),
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(18.0),
          child: Form(
            key: _formKey,
            child: ListView(
              shrinkWrap: true,
              children: [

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
                ourButton(
                    onPress: () {
                      if (_formKey.currentState!.validate()) {
                        _formKey.currentState!.save();
                        controller.isLoading(true);
                        try {

                          controller.storeUserLocationData(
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
                          )
                              .then((value) {
                            controller.addressController.clear();
                            controller.buildingNumberController.clear();
                            controller.buildingNameController.clear();
                            controller.floorNumberController.clear();
                            controller.flatNumberController.clear();
                            controller.moreDetailsController.clear();

                            VxToast.show(context, msg: context.l10n.savedSuccessfully);
                            Get.offAll(() => const savedAddresses());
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
          ),
        ),
      ),
    );
  }
}
