import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:youmeya/consent/consent.dart';
import 'package:youmeya/view/history_screen/history_screen.dart';

import '../../controllers/home_controller.dart';
import '../basket_screen/basket_screen.dart';
import '../home_secreen/home_screen.dart';
import '../profile_screen/profile_screen.dart';

class NavBar extends StatefulWidget {
   NavBar({super.key, required this.currentIndex});

  RxInt currentIndex = Get.put(HomeController()).currentNavIndex.value.obs;

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> {

  late StreamSubscription<ConnectivityResult> subscription;
  bool isDeviceConnected = false;
  bool isAlertSet = false;


  @override
  void initState() {

    getConnectivity();
    super.initState();
  }

  void getConnectivity() {
    subscription = Connectivity().onConnectivityChanged.listen(
          (ConnectivityResult result) async {
        isDeviceConnected = result != ConnectivityResult.none;
        if (!isDeviceConnected && !isAlertSet) {
          showDialogBox();
          setState(() {
            isAlertSet = true;
          });
        }
      },
    );
  }


  @override
  void dispose() {
    subscription.cancel();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    var controller = Get.put(HomeController());
    print(controller.currentNavIndex.value);

    final navBarItem = [
      BottomNavigationBarItem(
          icon: const Icon(Icons.home_outlined), label: context.l10n.navHome),
      BottomNavigationBarItem(
          icon: const Icon(Icons.access_time_outlined),
          label: context.l10n.navBooking),
      // BottomNavigationBarItem(
      //     icon: Icon(Icons.shopping_basket_outlined), label: "basket"),
      //
      BottomNavigationBarItem(
          icon: const Icon(Icons.person_2_outlined),
          label: context.l10n.navProfile),
    ];

    var navBody = [
      const HomeScreen(),
      const HistoryScreen(),
     // const BasketScreen(),
      const ProfileScreen(),


    ];

    return Scaffold(
      body: Obx(() => IndexedStack(
            index: controller.currentNavIndex.value,
            children: navBody,
          )),
      bottomNavigationBar: Obx(() => BottomNavigationBar(
            currentIndex: controller.currentNavIndex.value,
            backgroundColor: whiteColor,
            selectedItemColor: mainColor,
            selectedLabelStyle: const TextStyle(fontFamily: medium),
            type: BottomNavigationBarType.fixed,
            items: navBarItem,
            onTap: (value) {
              controller.currentNavIndex.value = value;
            },
          )),
    );
  }

  showDialogBox(){
    showCupertinoDialog<String>(
      context: context,
      builder: (BuildContext context) {
        return CupertinoAlertDialog(
          title: Text(context.l10n.noInternetTitle),
          content: Text(context.l10n.noInternetBody),
          actions: <Widget>[
            TextButton(
                onPressed: ()async{
                  Navigator.pop(context,"cancel");
                  setState(() {isAlertSet = false;});
                  final results = await Connectivity().checkConnectivity();
                  isDeviceConnected = results != ConnectivityResult.none;
                  if(!isDeviceConnected){
                    showDialogBox();
                    setState(() {isAlertSet = true;});
                  }
                },
                child: Text(context.l10n.ok))
          ],
        );
      }

    );
  }

}
