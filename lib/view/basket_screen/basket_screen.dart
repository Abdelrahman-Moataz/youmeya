import 'package:youmeya/consent/consent.dart';
import 'package:youmeya/controllers/product_controller.dart';
import 'package:youmeya/view/basket_screen/widgets/basket_widget.dart';
import '../../controllers/card_controller.dart';
import '../../services/firestore_services.dart';
import '../checkout_screen/checkout_screen.dart';
import '../history_screen/history_widget/notification.dart';

class BasketScreen extends StatefulWidget {
  const BasketScreen({super.key});

  @override
  State<BasketScreen> createState() => _BasketScreenState();
}

class _BasketScreenState extends State<BasketScreen>
    with SingleTickerProviderStateMixin {
  TabController? _tabController;

  @override
  void initState() {
    _tabController = TabController(length: 3, vsync: this);
    super.initState();
  }

  @override
  void dispose() {
    _tabController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;

    var controller = Get.put(CartController());
    var controllerQ = Get.put(ProductController());

    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(""),
                  Text(
                    context.l10n.basketTitle,
                    style: const TextStyle(
                      fontSize: 17,
                    ),
                  ),
                  notificationWidget(h: h * 0.05),
                ],
              ),
              20.heightBox,
              SizedBox(
                height: h * 0.75,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    TabBar(
                      unselectedLabelColor: mainColor,
                      labelColor: whiteColor,
                      indicatorColor: mainColor,
                      indicator: BoxDecoration(
                        color: mainColor,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      tabs: [
                        Tab(text: context.l10n.tabTop),
                        Tab(text: context.l10n.tabBottoms),
                        Tab(text: context.l10n.tabFormal),
                      ],
                      controller: _tabController,
                      indicatorSize: TabBarIndicatorSize.tab,
                    ),
                    Expanded(
                      child: TabBarView(
                        controller: _tabController,
                        children: [
                          StreamBuilder(
                            stream: FireStoreServices.getCartBySub(
                                'tops', currentUser!.uid),
                            builder: (BuildContext context,
                                AsyncSnapshot<QuerySnapshot> snapshot) {
                              if (!snapshot.hasData) {
                                return const Center(
                                  child: CircularProgressIndicator(
                                    valueColor:
                                        AlwaysStoppedAnimation(mainColor),
                                  ),
                                );
                              } else if (snapshot.data!.docs.isEmpty) {
                                return Center(
                                  child: context.l10n.topsBasketEmpty
                                      .text
                                      .color(bottom)
                                      .make(),
                                );
                              } else {
                                var data = snapshot.data!.docs;
                                controller.calculate(data);
                                controller.productSnapshot = data;

                                return ListView(
                                    children: List.generate(
                                  data.length,
                                  (index) => basketCard(
                                    name: data[index]['name'],
                                    price: context.l10n.egpAmount(
                                        "${int.parse(data[index]['p_price'])}"),
                                    total: context.l10n.egpAmount(
                                        "${data[index]['price']}"),
                                    img: data[index]['img'],
                                    onTap: () {
                                      controllerQ.increaseTheItem(
                                          name: data[index]['name'],
                                          price: data[index]['p_price'],
                                          context: context);
                                    },
                                    counted: "${data[index]['quantity']}",
                                    onTap1: () {
                                      controllerQ.decreaseTheItem(
                                          name: data[index]['name'],
                                          price: data[index]['p_price'],
                                          context: context);
                                    },
                                    context1: context,
                                    context2: context,
                                  ),
                                ));
                              }
                            },
                          ),
                          StreamBuilder(
                            stream: FireStoreServices.getCartBySub(
                                'bottoms', currentUser!.uid),
                            builder: (BuildContext context,
                                AsyncSnapshot<QuerySnapshot> snapshot) {
                              if (!snapshot.hasData) {
                                return const Center(
                                  child: CircularProgressIndicator(
                                    valueColor:
                                        AlwaysStoppedAnimation(mainColor),
                                  ),
                                );
                              } else if (snapshot.data!.docs.isEmpty) {
                                return Center(
                                  child: context.l10n.bottomsBasketEmpty
                                      .text
                                      .color(bottom)
                                      .make(),
                                );
                              } else {
                                var data = snapshot.data!.docs;
                                controller.calculate(data);
                                controller.productSnapshot = data;

                                return ListView(
                                    children: List.generate(
                                  data.length,
                                  (index) => basketCard(
                                    name: data[index]['name'],
                                    img: data[index]['img'],
                                    price: context.l10n.egpAmount(
                                        "${int.parse(data[index]['p_price'])}"),
                                    total: context.l10n.egpAmount(
                                        "${data[index]['price']}"),
                                    onTap: () {
                                      controllerQ.increaseTheItem(
                                          name: data[index]['name'],
                                          price: data[index]['p_price'],
                                          context: context);
                                    },
                                    counted: "${data[index]['quantity']}",
                                    onTap1: () {
                                      controllerQ.decreaseTheItem(
                                          name: data[index]['name'],
                                          price: data[index]['p_price'],
                                          context: context);
                                    },
                                    context1: context,
                                    context2: context,
                                  ),
                                ));
                              }
                            },
                          ),
                          StreamBuilder(
                            stream: FireStoreServices.getCartBySub(
                                'formal', currentUser!.uid),
                            builder: (BuildContext context,
                                AsyncSnapshot<QuerySnapshot> snapshot) {
                              if (!snapshot.hasData) {
                                return const Center(
                                  child: CircularProgressIndicator(
                                    valueColor:
                                        AlwaysStoppedAnimation(mainColor),
                                  ),
                                );
                              } else if (snapshot.data!.docs.isEmpty) {
                                return Center(
                                  child: context.l10n.formalBasketEmpty
                                      .text
                                      .color(bottom)
                                      .make(),
                                );
                              } else {
                                var data = snapshot.data!.docs;
                                controller.calculate(data);
                                controller.productSnapshot = data;

                                return ListView(
                                    children: List.generate(
                                  data.length,
                                  (index) => basketCard(
                                    img: data[index]['img'],
                                    name: data[index]['name'],
                                    price: context.l10n.egpAmount(
                                        "${int.parse(data[index]['p_price'])}"),
                                    total: context.l10n.egpAmount(
                                        "${data[index]['price']}"),
                                    onTap: () {
                                      controllerQ.increaseTheItem(
                                          name: data[index]['name'],
                                          price: data[index]['p_price'],
                                          context: context);
                                    },
                                    counted: "${data[index]['quantity']}",
                                    onTap1: () {
                                      controllerQ.decreaseTheItem(
                                          name: data[index]['name'],
                                          price: data[index]['p_price'],
                                          context: context);
                                    },
                                    context1: context,
                                    context2: context,
                                  ),
                                ));
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                    StreamBuilder(
                        stream: FireStoreServices.getCart(
                            currentUser!.uid),
                        builder: (BuildContext context,
                            AsyncSnapshot<QuerySnapshot> snapshot) {
                          if (!snapshot.hasData) {
                            return const Center(
                              child: CircularProgressIndicator(
                                valueColor: AlwaysStoppedAnimation(mainColor),
                              ),
                            );
                          } else if (snapshot.data!.docs.isEmpty) {
                            return ElevatedButton(
                              onPressed: () {

                              },
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: mainColor),
                              child: Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    context.l10n.noOrderYetBasket,
                                    style: const TextStyle(color: whiteColor),
                                  ),
                                  Column(
                                    children: [
                                      Text(
                                        context.l10n.egpAmount("0"),
                                        style:
                                        const TextStyle(color: whiteColor),
                                      ),
                                      Text(
                                        context.l10n.deliveryFeesLabel,
                                        style: const TextStyle(
                                            fontSize: 9, color: whiteColor),
                                      ),
                                    ],
                                  )
                                ],
                              ),
                            );
                          } else {
                            var data = snapshot.data!.docs;
                            controller.calculate(data);
                            controller.productSnapshot = data;

                            return ElevatedButton(
                              onPressed: () {
                                Get.to(() => const CheckOut());
                              },
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: mainColor),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    context.l10n.goToCheckout,
                                    style: const TextStyle(color: whiteColor),
                                  ),
                                  Column(
                                    children: [
                                      Text(
                                        context.l10n
                                            .egpAmount("${controller.totalP}"),
                                        style:
                                            const TextStyle(color: whiteColor),
                                      ),
                                      Text(
                                        context.l10n.deliveryFeesLabel,
                                        style: const TextStyle(
                                            fontSize: 9, color: whiteColor),
                                      ),
                                    ],
                                  )
                                ],
                              ),
                            );
                          }
                        }),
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
