import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'يومية';

  @override
  String get getStarted => 'يلا بينا';

  @override
  String get next => 'التالي';

  @override
  String get finish => 'خلصنا';

  @override
  String get save => 'حفظ';

  @override
  String get submit => 'إرسال';

  @override
  String get cancel => 'إلغاء';

  @override
  String get ok => 'تمام';

  @override
  String get details => 'التفاصيل';

  @override
  String get review => 'قيّم';

  @override
  String get login => 'دخول';

  @override
  String get signUpTitle => 'اعمل حساب';

  @override
  String get createAccount => 'اعمل حساب';

  @override
  String get emailAddress => 'البريد الإلكتروني';

  @override
  String get emailHint => 'abdc@example.com';

  @override
  String get password => 'كلمة السر';

  @override
  String get confirmYourPassword => 'أكد كلمة السر';

  @override
  String get createNewAccountLink => 'لسه معندكش حساب؟ اعمل حساب';

  @override
  String get alreadyHaveAccountLink => 'عندك حساب؟ ادخل';

  @override
  String get completeRegistration => 'كمّل تسجيلك';

  @override
  String get yourName => 'اسمك';

  @override
  String get yourNameHint => 'اكتب اسمك';

  @override
  String get phoneNumber => 'رقم الموبايل';

  @override
  String get phoneNumberHint => '+2012345678';

  @override
  String get addressLabel => 'اسم العنوان';

  @override
  String get addressLabelHint => 'البيت';

  @override
  String get buildingName => 'اسم العمارة';

  @override
  String get buildingNameHint => 'نصر';

  @override
  String get buildingNumber => 'رقم العمارة';

  @override
  String get buildingNumberHint => '12';

  @override
  String get floorNumber => 'رقم الدور';

  @override
  String get floorNumberHint => '15';

  @override
  String get flatNumber => 'رقم الشقة';

  @override
  String get flatNumberHint => '5';

  @override
  String get addressDetails => 'تفاصيل العنوان';

  @override
  String get addressDetailsHint => 'تفاصيل العنوان';

  @override
  String get loggedIn => 'تم الدخول بنجاح';

  @override
  String get signedOut => 'تم الخروج بنجاح';

  @override
  String get errorGeneric => 'حصلت مشكلة، جرب تاني';

  @override
  String get errorNoUser => 'مفيش حساب بالبريد دا';

  @override
  String get errorWrongPassword => 'كلمة السر غلط';

  @override
  String get errorNotSignedIn => 'انت مش مسجل دخول';

  @override
  String get errorPasswordsDoNotMatch => 'كلمتين السر مش زي بعض';

  @override
  String get enterName => 'اكتب اسمك';

  @override
  String get enterPassword => 'اكتب كلمة السر';

  @override
  String get confirmPasswordPrompt => 'أكد كلمة السر';

  @override
  String get enterPhone => 'اكتب رقم الموبايل';

  @override
  String get enterAddressLabel => 'اكتب اسم العنوان';

  @override
  String get enterSpecialRequest => 'اكتب طلبك';

  @override
  String get savedSuccessfully => 'اتحفظ';

  @override
  String get updated => 'اتحدّث';

  @override
  String get noInternetTitle => 'مفيش إنترنت';

  @override
  String get noInternetBody => 'اتأكد من اتصالك بالإنترنت وجرب تاني';

  @override
  String greeting(String name) {
    return '👋 أهلاً يا $name';
  }

  @override
  String get greetingFallback => 'يا فندم';

  @override
  String get profileNotSetUp => 'بروفايلك لسه مش مكتمل. كمّل بياناتك من صفحة حسابي عشان نعرف نوصّلك.';

  @override
  String get exploreOurServices => 'اتفرج على خدماتنا';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navBooking => 'حجوزاتي';

  @override
  String get navProfile => 'حسابي';

  @override
  String get splashTagline => 'بيتك نضيف بضغطة واحدة!';

  @override
  String get onboardingTitle1 => 'أهلاً بيك في يومية';

  @override
  String get onboardingTitle2 => 'اختار من خدمات كتير';

  @override
  String get onboardingTitle3 => 'احجز في ٣ خطوات';

  @override
  String get onboardingBody1 => ' شريكك الموثوق في النضافة. خلّي بيتك ومكان شغلك يلمعوا من غير أي تعب';

  @override
  String get onboardingBody2 => 'تنظيف عادي، تنظيف عميق، غسيل، كوي، وتنظيف للشركات. كل احتياجات النضافة عندنا';

  @override
  String get onboardingBody3 => 'اختار الخدمة، حدّد الميعاد، واستمتع بمكان نضيف. بسهولة كده!';

  @override
  String get serviceNormalCleaning => 'تنظيف عادي';

  @override
  String get serviceDeepCleaning => 'تنظيف عميق';

  @override
  String get serviceDryCleaning => 'تنظيف جاف';

  @override
  String get serviceDryCleaningAndIron => 'تنظيف جاف وكوي';

  @override
  String get servicePackagesAndMoves => 'تغليف ونقل';

  @override
  String get serviceFurnitureCleaning => 'تنظيف الأثاث';

  @override
  String get serviceDescription => 'جرّب بيت نضيف مع خدمة التنظيف الاحترافية بتاعتنا. الفريق بتاعنا بينضّف كل أوضة بدقة، عشان المكان يبقى منعش ومرتّب. من إزالة التراب والمسح لحد تلميع الأسطح، بنعمل كل حاجة بعناية. سواء محتاج تنظيف عميق مرة واحدة أو صيانة دورية، بنظبّط الخدمة على مقاسك. استمتع ببيت أنضف وأصح من غير وجع دماغ.';

  @override
  String startsFrom(String amount) {
    return 'تبدأ من $amount جنيه';
  }

  @override
  String get descriptionLabel => 'الوصف';

  @override
  String get bookNow => 'احجز دلوقتي';

  @override
  String get hoursQuestion => 'محتاج العمال يقعدوا كام ساعة؟';

  @override
  String get serviceDetailsLabel => 'تفاصيل الخدمة';

  @override
  String get serviceDetailsHint => 'اكتب تفاصيل الخدمة';

  @override
  String get whenService => 'محتاج الخدمة يوم إيه؟';

  @override
  String get whatTimeService => 'محتاجها الساعة كام؟';

  @override
  String get selectDate => 'اختار اليوم';

  @override
  String get selectTime => 'اختار الوقت';

  @override
  String get placeOrder => 'أكد الطلب';

  @override
  String get orderPlacedSuccess => 'تم الطلب بنجاح!';

  @override
  String get orderFailed => 'الطلب متمش، جرب تاني';

  @override
  String get fillAllFields => 'كمّل كل البيانات';

  @override
  String get accept => 'قبول';

  @override
  String locationValue(String location) {
    return 'المكان: $location';
  }

  @override
  String get myProfile => 'حسابي';

  @override
  String nameValue(String name) {
    return 'الاسم: $name';
  }

  @override
  String phoneValue(String phone) {
    return 'رقم الموبايل: +2 $phone';
  }

  @override
  String get updateAccountInfo => 'تعديل بيانات الحساب';

  @override
  String get savedAddressesTitle => 'العناوين المحفوظة';

  @override
  String get changeLanguage => 'تغيير اللغة';

  @override
  String get languageTitle => 'اختار لغتك';

  @override
  String get english => 'English';

  @override
  String get arabic => 'العربية';

  @override
  String get faq => 'أسئلة شائعة';

  @override
  String get about => 'عن التطبيق';

  @override
  String get signOut => 'خروج';

  @override
  String get profileData => 'بيانات الحساب';

  @override
  String get labelName => 'الاسم';

  @override
  String get labelEmail => 'البريد الإلكتروني';

  @override
  String get labelPhone => 'الموبايل';

  @override
  String get labelPassword => 'كلمة السر';

  @override
  String get notAvailable => 'مش متاح';

  @override
  String get editMyName => 'تعديل اسمي';

  @override
  String get editMyEmail => 'تعديل بريدي';

  @override
  String get editMyPhone => 'تعديل رقم الموبايل';

  @override
  String get editMyPassword => 'تعديل كلمة السر';

  @override
  String get currentPassword => 'كلمة السر الحالية';

  @override
  String get newPassword => 'كلمة السر الجديدة';

  @override
  String get addNewAddress => 'ضيف عنوان جديد';

  @override
  String get aboutTitle => 'عن يومية';

  @override
  String get aboutIntro => 'أهلاً بيك في يومية، الحل الأول لكل احتياجات الكوي والتنظيف الجاف. عارفين قد إيه الحفاظ على هدومك نضيفة ومكوية بياخد وقت، عشان كده عملنا يومية تسهّل عليك حياتك.';

  @override
  String get aboutMissionTitle => 'هدفنا';

  @override
  String get aboutMission => 'هدفنا في يومية إننا نوفّر لك أسهل وأسرع خدمة كوي وتنظيف جاف. بنسعى إن النتيجة تطلع مثالية وتوفّر وقتك ومجهودك، عشان تركّز في اللي يهمك فعلاً.';

  @override
  String get aboutWhyTitle => 'ليه تختار يومية؟';

  @override
  String get aboutWhy => 'يومية بتجمع بين التكنولوجيا وخدمة على أعلى مستوى عشان تجربتك تبقى سهلة. سواء محتاج كوي سريع قبل شغل أو تنظيف دقيق لهدومك الحساسة، يومية موجودة تساعدك.';

  @override
  String get aboutContactTitle => 'كلّمنا';

  @override
  String get aboutContactBody => 'عندك سؤال أو محتاج مساعدة؟ ابعتلنا في أي وقت:';

  @override
  String get aboutEmail => '* البريد الإلكتروني: YoumeyaApp@outlook.com';

  @override
  String get aboutThanks => 'شكراً إنك اخترت يومية. يشرفنا نخدمك!';

  @override
  String get checkout => 'إتمام الطلب';

  @override
  String get yourBasket => 'سلة طلبك';

  @override
  String get cartIsEmpty => 'السلة فاضية';

  @override
  String get selectPickupDate => 'اختار يوم الاستلام';

  @override
  String get selectPickupTime => 'اختار وقت الاستلام';

  @override
  String get selectAddress => 'اختار العنوان';

  @override
  String get selectLocation => 'اختار المكان';

  @override
  String get deliveringTo => 'التوصيل لـ';

  @override
  String get paymentMethod => 'طريقة الدفع';

  @override
  String get cash => 'كاش';

  @override
  String get visa => 'فيزا';

  @override
  String get specialRequest => 'طلبات خاصة';

  @override
  String get specialRequestHint => 'اكتب طلباتك الخاصة';

  @override
  String get subtotal => 'المجموع الفرعي';

  @override
  String get delivery => 'التوصيل';

  @override
  String get total => 'الإجمالي';

  @override
  String egpAmount(String amount) {
    return '$amount جنيه';
  }

  @override
  String get deliveryFeesLabel => 'مصاريف التوصيل';

  @override
  String get trackMyOrder => 'تابع طلبي';

  @override
  String get orderConfirmationTitle => 'تأكيد الطلب';

  @override
  String get yourOrderIsPlaced => 'طلبك اتسجل!';

  @override
  String get orderPlacedBody => 'تقدر تتابع طلبك من صفحة \nالحجوزات أو تدوس الزرار اللي تحت';

  @override
  String get historyTitle => 'حجوزاتي';

  @override
  String get noOrderYet => 'لسه مفيش طلبات';

  @override
  String get orderPlacedStatus => 'الطلب اتسجل';

  @override
  String get confirmedStatus => 'اتأكد';

  @override
  String get onDeliveryStatus => 'في الطريق';

  @override
  String get deliveredStatus => 'اتسلّم';

  @override
  String get doneStatus => 'خلص';

  @override
  String orderNum(String number) {
    return 'طلب رقم: #$number';
  }

  @override
  String numberOfItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قطعة',
      many: '$count قطعة',
      few: '$count قطع',
      two: 'قطعتين',
      one: 'قطعة واحدة',
      zero: 'مفيش',
    );
    return 'عدد القطع: $_temp0';
  }

  @override
  String get orderDetailsTitle => 'تفاصيل الطلب';

  @override
  String get orderItems => 'القطع';

  @override
  String get deliveryAddress => 'عنوان التوصيل';

  @override
  String get trackYourOrder => 'تابع طلبك';

  @override
  String get orderStatusTitle => 'حالة الطلب';

  @override
  String get support => 'الدعم';

  @override
  String get stepReceived => 'وصلنا طلبك';

  @override
  String get stepMagic => 'بنشتغل عليه';

  @override
  String get stepDone => 'خلص';

  @override
  String get stepDelivered => 'اتسلّم';

  @override
  String get orderRating => 'قيّم الطلب';

  @override
  String get writeReview => 'اكتب رأيك';

  @override
  String get noNotification => 'مفيش إشعارات';

  @override
  String get noNotificationBody => 'مفيش عندك أي إشعارات';

  @override
  String get somethingWrongBody => 'شكلك النت وقع... \nمتقلقش، خد نفسك وجرب تاني من الزرار اللي تحت';

  @override
  String get driveMeHome => 'رجّعني للرئيسية';

  @override
  String get noProducts => 'مفيش منتجات متاحة';

  @override
  String get itemAdded => 'اتضاف للسلة';

  @override
  String get tabTop => 'قطع علوية';

  @override
  String get tabBottoms => 'قطع سفلية';

  @override
  String get tabFormal => 'رسمي';

  @override
  String get topsBasketEmpty => 'سلة القطع العلوية فاضية';

  @override
  String get bottomsBasketEmpty => 'سلة القطع السفلية فاضية';

  @override
  String get formalBasketEmpty => 'سلة القطع الرسمية فاضية';

  @override
  String get basketTitle => 'السلة';

  @override
  String get noOrderYetBasket => 'لسه مفيش طلب';

  @override
  String get goToCheckout => 'روح للدفع';

  @override
  String get stepOfThree => 'خطوة ١ من ٣';

  @override
  String get helpersQuestion => 'محتاج المحترف يقعد كام ساعة؟';

  @override
  String get ordersTitle => 'الطلبات';

  @override
  String get noOrdersFound => 'مفيش طلبات';

  @override
  String couldNotLoadOrders(String code) {
    return 'مش قادرين نحمّل الطلبات ($code).';
  }

  @override
  String orderIdLabel(String id) {
    return 'رقم الطلب: $id';
  }

  @override
  String statusLabel(String status) {
    return 'الحالة: $status';
  }

  @override
  String currencyLabel(String currency) {
    return 'العملة: $currency';
  }

  @override
  String totalLabel(String total) {
    return 'الإجمالي: $total';
  }

  @override
  String dateCreatedLabel(String date) {
    return 'تاريخ الإنشاء: $date';
  }

  @override
  String get submitDataTitle => 'إرسال البيانات';

  @override
  String get serviceLabel => 'الخدمة';

  @override
  String get howManyPeople => 'عدد الأفراد';

  @override
  String get feesInLE => 'المبلغ بالجنيه';

  @override
  String get dataSubmitted => 'البيانات اتبعتت بنجاح!';

  @override
  String get dataSubmitFailed => 'البيانات مبعتناش، جرب تاني';

  @override
  String get confirmBid => 'أكد العرض';

  @override
  String serviceValue(String name) {
    return 'الخدمة: $name';
  }

  @override
  String providerValue(String name) {
    return 'مقدّم الخدمة: $name';
  }

  @override
  String priceValue(String price) {
    return 'السعر: $price جنيه';
  }

  @override
  String timeValue(String time) {
    return 'الوقت: $time';
  }

  @override
  String get confirmAndSubmit => 'أكد وابعت';

  @override
  String get bidConfirmed => 'العرض اتأكد واتحفظ بنجاح!';

  @override
  String get bidFailed => 'العرض مبعتناش، جرب تاني';

  @override
  String get oldOrderConfirmation => 'تأكيد الطلب';

  @override
  String get numberOfItemsLabel => 'عدد القطع';

  @override
  String get paymentMethodLabel => 'طريقة الدفع';

  @override
  String get cashOnDelivery => 'الدفع عند الاستلام';

  @override
  String get specialRequests => 'طلبات خاصة';

  @override
  String get specialRequestsHint => 'اكتب طلبك الخاص هنا لو القطع (بدلة، فستان، إلخ...)';

  @override
  String addressLine(String buildingName, String flatNumber, String floorNumber) {
    return 'شارع $buildingName، شقة $flatNumber، دور $floorNumber';
  }
}
