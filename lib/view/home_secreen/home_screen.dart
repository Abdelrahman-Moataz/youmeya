import 'package:youmeya/consent/consent.dart';
import 'package:youmeya/controllers/home_controller.dart';
import 'package:youmeya/view/history_screen/history_widget/notification.dart';
import '../../services/firestore_services.dart';
import '../des_screen/desc_screen.dart';
import '../service_screen/service_screen.dart';
import '../service_screen/services_screen2.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final HomeController _homeController = HomeController();
  final List<String> _locations = [];

  final userController = Get.find<HomeController>();

  String? _selectedLocation;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _ensureProfileDocument());
  }

  /// Accounts can exist in Firebase Auth with no profile document (for
  /// example an account created straight in the console). Without this the
  /// home stream is empty and the screen cannot greet anyone, so write the
  /// same document the sign-up flow writes.
  Future<void> _ensureProfileDocument() async {
    final user = currentUser;
    if (user == null) return;
    try {
      final existing = await fireStore
          .collection(userCollection)
          .where('id', isEqualTo: user.uid)
          .limit(1)
          .get();
      if (existing.docs.isNotEmpty) return;
      final displayName = (user.displayName ?? '').trim();
      await fireStore.collection(userCollection).doc(user.uid).set({
        'name': displayName.isEmpty ? 'name' : displayName,
        'email': user.email ?? '',
        'imageUrl': '',
        'phone_number': '',
        'id': user.uid,
      }, SetOptions(merge: true));
    } catch (_) {
      // The notice on screen already explains the missing profile.
    }
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;

    return SafeArea(
      child: Scaffold(
        body: SizedBox(
          height: h * 0.99,
          width: double.infinity,
          child: Padding(
            padding: const EdgeInsets.only(left: 30.0,right: 30.0,top: 20),
            child: StreamBuilder(
              stream: FireStoreServices.getUser(currentUser!.uid),
              builder: (BuildContext context,
                  AsyncSnapshot<QuerySnapshot> snapshot) {
                if (!snapshot.hasData) {
                  return const Center(
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation(mainColor),
                    ),
                  );
                } else {
                  // A signed-in account can exist without a profile document
                  // (for example one created straight in Firebase Auth). That
                  // used to crash on docs[0] and leave a blank grey screen, so
                  // fall back to the Auth identity and say what is missing.
                  final docs = snapshot.data!.docs;
                  final profile = docs.isEmpty ? null : docs.first;
                  final rawName =
                      profile == null ? null : (profile.get('name') as String?)?.trim();
                  final authName = (currentUser?.displayName ?? '').trim();
                  final emailName = (currentUser?.email ?? '').split('@').first.trim();
                  final greetingName = (rawName == null ||
                          rawName.isEmpty ||
                          rawName.toLowerCase() == 'name')
                      ? (authName.isNotEmpty
                          ? authName
                          : (emailName.isNotEmpty
                              ? emailName
                              : context.l10n.greetingFallback))
                      : rawName;
                  return ListView(
                    shrinkWrap: true,
                    // physics: const BouncingScrollPhysics(),
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [

                                 // const SizedBox(width: 10),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                       Text(
                                        context.l10n.greeting(greetingName),
                                        style: const TextStyle(
                                          fontFamily: interThin,
                                          fontSize: 23.0
                                        ),
                                      ),

                                      const SizedBox(height: 10)
                                    ],
                                  ),
                                ],
                              ),
                              Image.asset(
                                logo,
                                height: h * 0.08,
                                color: mainColor,
                              ),
                            ],
                          ),
                          if (profile == null ||
                              rawName == null ||
                              rawName.isEmpty ||
                              rawName.toLowerCase() == 'name') ...[
                            const SizedBox(height: 10),
                            Container(
                              width: w,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 10),
                              decoration: BoxDecoration(
                                color: mainColor.withOpacity(0.08),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                context.l10n.profileNotSetUp,
                                style: const TextStyle(
                                  fontFamily: interThin,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          ],
                          const SizedBox(height: 10),

                          Container(
                            height: h * 0.28,
                            width: w,
                            decoration: BoxDecoration(
                              image: const DecorationImage(
                                image: AssetImage(banner),
                                fit: BoxFit.fitWidth,
                              ),
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              Text(
                                mark,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: medium,
                                  color: mainColor,
                                ),
                              ),
                              Text(
                                context.l10n.exploreOurServices,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w500,
                                  fontFamily: interThin,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          GridView.builder(
                            shrinkWrap: true,
                            itemCount: 6,
                            // scrollDirection: Axis.vertical,
                            physics: const NeverScrollableScrollPhysics(),

                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3,
                              mainAxisSpacing: 10,
                              crossAxisSpacing: 10,
                              mainAxisExtent: 120,
                            ),
                            itemBuilder: (context, index) {
                              return homeWidget(
                                onTap: () {
                                  Get.to(() => DescriptionScreen(
                                        title: homeTitle[index],
                                      ));
                                },
                                h: h * 0.4,
                                w: w * 0.4,
                                title: localizedServiceName(
                                    context.l10n, homeTitle[index]),
                                showLabel:
                                    Localizations.localeOf(context)
                                            .languageCode ==
                                        'ar',
                                //color: col[index],
                                img: servicess[index],
                              );
                            },
                          ),
                        ],
                      ),
                    ],
                  );
                }
              },
            ),
          ),
        ),
      ),
    );
  }
}
