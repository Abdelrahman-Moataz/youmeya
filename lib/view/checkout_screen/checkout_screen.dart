import 'package:youmeya/consent/consent.dart';
import 'package:flutter/cupertino.dart';
import 'package:intl/intl.dart';
import 'package:youmeya/view/checkout_screen/widget/cashorvisa.dart';
import 'package:youmeya/view/checkout_screen/widget/day-container.dart';
import 'package:youmeya/view/checkout_screen/widget/list_of_items.dart';
import '../../controllers/card_controller.dart';
import '../../controllers/product_controller.dart';
import '../../services/firestore_services.dart';
import '../order_confirmation/order_confirmation.dart';

class CheckOut extends StatefulWidget {
  const CheckOut({super.key});

  @override
  State<CheckOut> createState() => _CheckOutState();
}

class _CheckOutState extends State<CheckOut> {


  Future<int> getMaxOrderNum() async {
    QuerySnapshot snapshot =
        await FirebaseFirestore.instance.collection('orders').get();
    List<int> orderNumbers = snapshot.docs
        .map((doc) => doc.data() ?? ['orderNumber'])
        .cast<int>()
        .toList();
    int maxOrderNum = orderNumbers.isNotEmpty
        ? orderNumbers.reduce((a, b) => a > b ? a : b)
        : 0;
    return maxOrderNum;
  }

  DateTime? _selectedTime;

  int selectedIndex = 0;
  var controller = Get.put(CartController());
  var controllerQ = Get.put(ProductController());

  // Stored values stay in English; only the label shown to the customer
  // changes with the language.
  List<String> pay = ["Cash", "Visa"];
  List<String> payImg = [cash, visa];
  int selectedValue = 0;

  String? _selectedLocation;

  void _showTimePicker(BuildContext context) {
    showCupertinoModalPopup(
      context: context,
      builder: (BuildContext context) {
        return Container(
          color: whiteColor,
          height: 150,
          child: CupertinoDatePicker(
            mode: CupertinoDatePickerMode.time,
            initialDateTime: DateTime.now(),
            onDateTimeChanged: (DateTime newDateTime) {
              setState(() {
                _selectedTime = newDateTime;
                print(_selectedTime);
              });
            },
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;
    final payLabels = [context.l10n.cash, context.l10n.visa];
    // Dates and times follow the chosen language, so Arabic shows Arabic
    // weekdays and months rather than English ones.
    final dateLocale = Localizations.localeOf(context).toString();

    String? TomorrowsDate;
    String? TomorrowsDayName;

    // Weekday and date labels follow the chosen language, so Arabic shows
    // Arabic weekdays and months rather than English ones.
    String getTomorrowsDate(int daysToAdd) {
      final tomorrow = DateTime.now().add(Duration(days: daysToAdd));
      return DateFormat.MMMd(dateLocale).format(tomorrow);
    }

    String getTomorrowsDayName(int daysToAdd) {
      final tomorrow = DateTime.now().add(Duration(days: daysToAdd));
      return DateFormat.E(dateLocale).format(tomorrow);
    }

    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () {
                      Get.back();
                    },
                    icon: const BackArrowIcon(),
                  ),
                  Text(context.l10n.checkout),
                  const Text("        "),
                ],
              ),
              10.heightBox,
              SizedBox(
                height: h * 0.84,
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    Text(context.l10n.yourBasket),
                    10.heightBox,
                    SizedBox(
                      height: h * 0.05,
                      width: w,
                      child: StreamBuilder(
                          stream: FireStoreServices.getCart(currentUser!.uid),
                          builder: (BuildContext context,
                              AsyncSnapshot<QuerySnapshot> snapshot) {
                            if (!snapshot.hasData) {
                              return const Center(
                                child: CircularProgressIndicator(
                                  valueColor: AlwaysStoppedAnimation(mainColor),
                                ),
                              );
                            } else if (snapshot.data!.docs.isEmpty) {
                              return Center(
                                child:
                                    context.l10n.cartIsEmpty.text
                                        .color(bottom)
                                        .make(),
                              );
                            } else {
                              var data = snapshot.data!.docs;
                              controller.calculate(data);
                              controller.productSnapshot = data;
                              return ListView(
                                scrollDirection: Axis.horizontal,
                                //shrinkWrap: true,
                                children: List.generate(
                                  data.length,
                                  (index) => listOfItems(
                                    qnt: data[index]['quantity'],
                                    img: data[index]['img'],
                                  ),
                                ),
                              );
                            }
                          }),
                    ),
                    10.heightBox,
                    Text(context.l10n.selectPickupDate),
                    10.heightBox,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        4,
                        (index) => GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedIndex =
                                  index; // Update selectedIndex when item is pressed
                              print(getTomorrowsDate(index));
                              print(getTomorrowsDayName(index));

                            });
                          },
                          child: dayContainer(
                            color: index == selectedIndex ? bottom : mainColor,
                            width: w * 0.2,
                            height: h * 0.07,
                            day: TomorrowsDayName = getTomorrowsDayName(index),
                            date: TomorrowsDate = getTomorrowsDate(index),
                          ),
                        ),
                      ),
                    ),
                    10.heightBox,
                    Text(context.l10n.selectPickupTime),
                    10.heightBox,
                    InkWell(
                      onTap: () {
                        setState(() {

                          _showTimePicker(context);
                        });

                      },
                      child: Container(
                        height: h * 0.06,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: mainColor,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 10.0),
                              child: Text(
                                _selectedTime != null
                                    ? DateFormat.jm(dateLocale)
                                        .format(_selectedTime!)
                                    : context.l10n.selectTime,
                                style: const TextStyle(color: whiteColor),
                              ),
                            ),
                            const Icon(Icons.keyboard_arrow_down,
                                color: whiteColor),
                          ],
                        ),
                      ),
                    ),
                    10.heightBox,
                    Text(context.l10n.selectAddress),
                    10.heightBox,
                    InkWell(
                      onTap: () {
                        // Display dropdown menu
                        showModalBottomSheet(
                          context: context,
                          builder: (BuildContext context) {
                            return SizedBox(
                              height: 200,
                              child: Column(
                                children: [
                                  const SizedBox(height: 20),
                                  Text(
                                    context.l10n.selectLocation,
                                    style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: interThin,
                                    ),
                                  ),
                                  const SizedBox(height: 20),
                                  StreamBuilder(
                                      stream: FireStoreServices.getLocation(
                                          currentUser!.uid),
                                      builder: (BuildContext context,
                                          AsyncSnapshot<QuerySnapshot>
                                              snapshot) {
                                        if (!snapshot.hasData) {
                                          return const Center(
                                            child: CircularProgressIndicator(
                                              valueColor:
                                                  AlwaysStoppedAnimation(
                                                      mainColor),
                                            ),
                                          );
                                        } else {
                                          var data = snapshot.data!.docs;

                                          return Expanded(
                                            child: ListView.builder(
                                              itemCount: data.length,
                                              itemBuilder: (context, index) {
                                                final location =
                                                    "${data[index]['address']} · "
                                                    "${context.l10n.addressLine(
                                                  "${data[index]["buildingName"]}",
                                                  "${data[index]["flatNumber"]}",
                                                  "${data[index]["floorNumber"]}",
                                                )}";

                                                return ListTile(
                                                  title: Text(location),
                                                  onTap: () {
                                                    setState(() {
                                                      _selectedLocation =
                                                          location;
                                                    });
                                                    Navigator.pop(context);
                                                  },
                                                );
                                              },
                                            ),
                                          );
                                        }
                                      }),
                                ],
                              ),
                            );
                          },
                        );
                      },
                      child: Container(
                        height: h * 0.06,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: mainColor,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(9.0),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                context.l10n.deliveringTo,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontFamily: medium,
                                  color: whiteColor,
                                ),
                              ),
                              Flexible(
                                child: Text(
                                  _selectedLocation ??
                                      context.l10n.selectLocation,
                                  textAlign: TextAlign.end,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontFamily: medium,
                                    color: whiteColor,
                                  ),
                                ),
                              ),
                              const Icon(Icons.location_pin,
                                  color: whiteColor, size: 18),
                            ],
                          ),
                        ),
                      ),
                    ),
                    10.heightBox,
                    Text(context.l10n.paymentMethod),
                    10.heightBox,
                    Column(
                      children: List.generate(
                          2,
                          (index) => GestureDetector(
                                onTap: () {
                                  setState(() {
                                    selectedValue =
                                        index; // Update selectedIndex to the tapped index
                                    print(index);
                                    print(pay[index]);
                                    controller.orderPaymentMethodController
                                        .text = pay[index];
                                  });
                                },
                                child: cashOrVisa(
                                  context1: context,
                                  context2: context,
                                  title: payLabels[index],
                                  colur: index == selectedValue
                                      ? bottom
                                      : mainColor, // Change color based on the selected index
                                  img: payImg[index],
                                ),
                              )),
                    ),
                    10.heightBox,
                    Text(context.l10n.specialRequest),
                    10.heightBox,
                    customTextField(
                      mLine: 5,
                      title: "",
                      hint: context.l10n.specialRequestHint,
                      controller: controller.moreDetailsController,
                      isPass: false,
                      validator: (value) {
                        if (value!.isEmpty) {
                          return context.l10n.enterSpecialRequest;
                        }
                        return null;
                      },
                    ),
                    15.heightBox,
                    Column(children: [
                      Row(
                        children: [
                          Text(context.l10n.subtotal),
                          const Spacer(),
                          Text(context.l10n.egpAmount("${controller.totalP}")),
                        ],
                      ),
                      Row(
                        children: [
                          Text(context.l10n.delivery),
                          const Spacer(),
                          Text(context.l10n.egpAmount("$deliveryFees")),
                        ],
                      ),
                      const Divider(
                        color: bottom,
                      ),
                      Row(
                        children: [
                          Text(context.l10n.total),
                          const Spacer(),
                          Text(context.l10n
                              .egpAmount("${controller.totalP + deliveryFees}")),
                        ],
                      ),
                      15.heightBox,
                      ourButton(
                        onPress: () async {
                          controller.placingOrder(true);


                          await controller.placeMyOrder(
                            time: _selectedTime,
                            date: "$TomorrowsDayName , $TomorrowsDate",
                            address: _selectedLocation.toString(),
                            orderPaymentMethod:
                                controller.orderPaymentMethodController.text,
                            totalAmount: controller.totalP.value + deliveryFees,
                            more: controller.moreDetailsController.text,
                          );

                          await controller.clearCart();
                          controller.placingOrder(false);
                          Get.to(() => const OrderConfirmation());

                        },
                        color: mainColor,
                        textColor: whiteColor,
                        title: context.l10n.placeOrder,
                      ),
                      30.heightBox,
                    ]),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
