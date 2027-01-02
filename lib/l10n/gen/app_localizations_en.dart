import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Youmeya';

  @override
  String get getStarted => 'Get started';

  @override
  String get next => 'Next';

  @override
  String get finish => 'Finish';

  @override
  String get save => 'Save';

  @override
  String get submit => 'Submit';

  @override
  String get cancel => 'Cancel';

  @override
  String get ok => 'OK';

  @override
  String get details => 'Details';

  @override
  String get review => 'Review';

  @override
  String get login => 'Login';

  @override
  String get signUpTitle => 'Create Account';

  @override
  String get createAccount => 'Create Account';

  @override
  String get emailAddress => 'Email Address';

  @override
  String get emailHint => 'abdc@example.com';

  @override
  String get password => 'Password';

  @override
  String get confirmYourPassword => 'Confirm Your Password';

  @override
  String get createNewAccountLink => 'Don’t Have An Account? Sign Up';

  @override
  String get alreadyHaveAccountLink => 'Already A User? Login';

  @override
  String get completeRegistration => 'Complete Registration';

  @override
  String get yourName => 'Your Name';

  @override
  String get yourNameHint => 'Enter your name';

  @override
  String get phoneNumber => 'Phone number';

  @override
  String get phoneNumberHint => '+2012345678';

  @override
  String get addressLabel => 'Address label';

  @override
  String get addressLabelHint => 'Home';

  @override
  String get buildingName => 'Building name';

  @override
  String get buildingNameHint => 'nasr';

  @override
  String get buildingNumber => 'Building number';

  @override
  String get buildingNumberHint => '12';

  @override
  String get floorNumber => 'Floor number';

  @override
  String get floorNumberHint => '15';

  @override
  String get flatNumber => 'Flat number';

  @override
  String get flatNumberHint => '5';

  @override
  String get addressDetails => 'Address details';

  @override
  String get addressDetailsHint => 'Address details';

  @override
  String get loggedIn => 'Logged in successfully';

  @override
  String get signedOut => 'Signed out successfully';

  @override
  String get errorGeneric => 'An error occurred';

  @override
  String get errorNoUser => 'No user found for that email.';

  @override
  String get errorWrongPassword => 'Wrong password provided for that user.';

  @override
  String get errorNotSignedIn => 'You are not signed in.';

  @override
  String get errorPasswordsDoNotMatch => 'Passwords do not match';

  @override
  String get enterName => 'Please enter your name';

  @override
  String get enterPassword => 'Please enter your password';

  @override
  String get confirmPasswordPrompt => 'Please confirm your password';

  @override
  String get enterPhone => 'Please enter your Phone number';

  @override
  String get enterAddressLabel => 'Please enter address label';

  @override
  String get enterSpecialRequest => 'Please enter your special request';

  @override
  String get savedSuccessfully => 'Saved successfully';

  @override
  String get updated => 'Updated';

  @override
  String get noInternetTitle => 'No Internet Connection';

  @override
  String get noInternetBody => 'Please check your internet connection';

  @override
  String greeting(String name) {
    return '👋 Hello, $name';
  }

  @override
  String get greetingFallback => 'there';

  @override
  String get profileNotSetUp => 'Your profile is not set up yet. Add your details in Profile so we know where to deliver.';

  @override
  String get exploreOurServices => 'Explore Our Services';

  @override
  String get navHome => 'Home';

  @override
  String get navBooking => 'Booking';

  @override
  String get navProfile => 'Profile';

  @override
  String get splashTagline => 'Your home, spotless with one tap!';

  @override
  String get onboardingTitle1 => 'Welcome to Youmeya';

  @override
  String get onboardingTitle2 => 'Choose from a range of services';

  @override
  String get onboardingTitle3 => 'Book in 3 easy steps';

  @override
  String get onboardingBody1 => ' Your trusted partner for spotless spaces. Let’s make your home and workplace shine effortlessly';

  @override
  String get onboardingBody2 => 'Normal Cleaning, Deep Cleaning, Laundry, Ironing, and Commercial Cleaning. We’ve got all your cleaning needs covered';

  @override
  String get onboardingBody3 => 'Select a service, schedule a time, and enjoy a spotless space. It’s that simple!';

  @override
  String get serviceNormalCleaning => 'Normal Cleaning';

  @override
  String get serviceDeepCleaning => 'Deep Cleaning';

  @override
  String get serviceDryCleaning => 'Dry Cleaning';

  @override
  String get serviceDryCleaningAndIron => 'Dry Cleaning And Iron';

  @override
  String get servicePackagesAndMoves => 'Packages And Moves';

  @override
  String get serviceFurnitureCleaning => 'Furniture Cleaning';

  @override
  String get serviceDescription => 'Experience a spotless home with our professional cleaning services. Our skilled team provides thorough cleaning for every room, ensuring a fresh and inviting space. From dusting and mopping to wiping down surfaces, we handle all your cleaning needs with precision and care. Whether it\'s a one-time deep clean or regular maintenance, we tailor our services to meet your specific requirements. Enjoy a cleaner, healthier home without the hassle.';

  @override
  String startsFrom(String amount) {
    return 'Starts from $amount EGP';
  }

  @override
  String get descriptionLabel => 'Description';

  @override
  String get bookNow => 'Book Now';

  @override
  String get hoursQuestion => 'How many hours do you need your helpers to stay?';

  @override
  String get serviceDetailsLabel => 'Service Details';

  @override
  String get serviceDetailsHint => 'Enter details about the service';

  @override
  String get whenService => 'When would you like your service?';

  @override
  String get whatTimeService => 'What time would you like your service?';

  @override
  String get selectDate => 'Select Date';

  @override
  String get selectTime => 'Select Time';

  @override
  String get placeOrder => 'Place Order';

  @override
  String get orderPlacedSuccess => 'Order placed successfully!';

  @override
  String get orderFailed => 'Failed to place order. Try again.';

  @override
  String get fillAllFields => 'Please fill in all fields';

  @override
  String get accept => 'Accept';

  @override
  String locationValue(String location) {
    return 'Location: $location';
  }

  @override
  String get myProfile => 'My Profile';

  @override
  String nameValue(String name) {
    return 'Name: $name';
  }

  @override
  String phoneValue(String phone) {
    return 'Phone Number: +2 $phone';
  }

  @override
  String get updateAccountInfo => 'Update Account Information';

  @override
  String get savedAddressesTitle => 'Saved Addresses';

  @override
  String get changeLanguage => 'Change Language';

  @override
  String get languageTitle => 'Choose your language';

  @override
  String get english => 'English';

  @override
  String get arabic => 'العربية';

  @override
  String get faq => 'FAQ';

  @override
  String get about => 'About';

  @override
  String get signOut => 'Signout';

  @override
  String get profileData => 'Profile Data';

  @override
  String get labelName => 'Name';

  @override
  String get labelEmail => 'Email';

  @override
  String get labelPhone => 'Phone';

  @override
  String get labelPassword => 'Password';

  @override
  String get notAvailable => 'Not available';

  @override
  String get editMyName => 'Edit my Name';

  @override
  String get editMyEmail => 'Edite my Email';

  @override
  String get editMyPhone => 'Edit my phone number';

  @override
  String get editMyPassword => 'Edite my Password';

  @override
  String get currentPassword => 'Current password';

  @override
  String get newPassword => 'New password';

  @override
  String get addNewAddress => 'Add new Address';

  @override
  String get aboutTitle => 'About Youmeya';

  @override
  String get aboutIntro => 'Welcome to YouMeya, your go-to solution for all your ironing and dry cleaning needs. We understand the hassle of keeping your clothes crisp and clean, which is why we\'ve designed YouMeya to make your life easier.';

  @override
  String get aboutMissionTitle => 'Our Mission';

  @override
  String get aboutMission => 'At YouMeya, our mission is to provide you with the most convenient and efficient ironing and dry cleaning services. We strive to deliver impeccable results while saving you time and effort, so you can focus on what truly matters.';

  @override
  String get aboutWhyTitle => 'Why Choose YouMeya?';

  @override
  String get aboutWhy => 'YouMeya combines advanced technology with exceptional service to provide you with a seamless experience. Whether you need a quick press for a business meeting or a thorough cleaning for your delicate garments, YouMeya is here to help.';

  @override
  String get aboutContactTitle => 'Contact Us';

  @override
  String get aboutContactBody => 'Got questions or need assistance? Feel free to reach out to us:';

  @override
  String get aboutEmail => '* Email: YoumeyaApp@outlook.com';

  @override
  String get aboutThanks => 'Thank you for choosing YouMeya. We look forward to serving you!';

  @override
  String get checkout => 'Checkout';

  @override
  String get yourBasket => 'Your Basket';

  @override
  String get cartIsEmpty => 'Cart is Empty';

  @override
  String get selectPickupDate => 'Select Pickup Date';

  @override
  String get selectPickupTime => 'Select Pickup Time';

  @override
  String get selectAddress => 'Select Address';

  @override
  String get selectLocation => 'Select Location';

  @override
  String get deliveringTo => 'Delivering to';

  @override
  String get paymentMethod => 'Payment Method';

  @override
  String get cash => 'Cash';

  @override
  String get visa => 'Visa';

  @override
  String get specialRequest => 'Special Request';

  @override
  String get specialRequestHint => 'Enter your special request';

  @override
  String get subtotal => 'Subtotal';

  @override
  String get delivery => 'Delivery';

  @override
  String get total => 'Total';

  @override
  String egpAmount(String amount) {
    return '$amount EGP';
  }

  @override
  String get deliveryFeesLabel => 'Delivery Fees';

  @override
  String get trackMyOrder => 'Track My Order';

  @override
  String get orderConfirmationTitle => 'Order Confirmation';

  @override
  String get yourOrderIsPlaced => 'Your Order Is Placed!';

  @override
  String get orderPlacedBody => 'You can track your order from the \nhistory screen or click the below button';

  @override
  String get historyTitle => 'History';

  @override
  String get noOrderYet => 'No order yet';

  @override
  String get orderPlacedStatus => 'order Placed';

  @override
  String get confirmedStatus => 'Confirmed';

  @override
  String get onDeliveryStatus => 'order on delivery';

  @override
  String get deliveredStatus => 'Order delivered';

  @override
  String get doneStatus => 'Done';

  @override
  String orderNum(String number) {
    return 'Order num: #$number';
  }

  @override
  String numberOfItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
      zero: 'none',
    );
    return 'Number Of Items: $_temp0';
  }

  @override
  String get orderDetailsTitle => 'Order Details';

  @override
  String get orderItems => 'Order Items';

  @override
  String get deliveryAddress => 'Delivery Address';

  @override
  String get trackYourOrder => 'Track Your Order';

  @override
  String get orderStatusTitle => 'Order Status';

  @override
  String get support => 'Support';

  @override
  String get stepReceived => 'Received';

  @override
  String get stepMagic => 'Magic Happening';

  @override
  String get stepDone => 'Done';

  @override
  String get stepDelivered => 'Delivered';

  @override
  String get orderRating => 'Order Rating';

  @override
  String get writeReview => 'Write a review';

  @override
  String get noNotification => 'No Notification';

  @override
  String get noNotificationBody => 'You don\'t have any notification';

  @override
  String get somethingWrongBody => 'Oops, your connection seems off... \nKeep Calm, light a fire and click the below button';

  @override
  String get driveMeHome => 'Drive me home';

  @override
  String get noProducts => 'No Products available';

  @override
  String get itemAdded => 'Item added to the Basket';

  @override
  String get tabTop => 'Top';

  @override
  String get tabBottoms => 'Bottoms';

  @override
  String get tabFormal => 'Formal';

  @override
  String get topsBasketEmpty => 'Tops Basket is Empty';

  @override
  String get bottomsBasketEmpty => 'Bottoms Basket is Empty';

  @override
  String get formalBasketEmpty => 'Formal Basket is Empty';

  @override
  String get basketTitle => 'Basket';

  @override
  String get noOrderYetBasket => 'No Order Yet';

  @override
  String get goToCheckout => 'Go to Check out';

  @override
  String get stepOfThree => 'step 1 of 3';

  @override
  String get helpersQuestion => 'How many hours do you need your professional to stay?';

  @override
  String get ordersTitle => 'Orders';

  @override
  String get noOrdersFound => 'No orders found';

  @override
  String couldNotLoadOrders(String code) {
    return 'Could not load orders ($code).';
  }

  @override
  String orderIdLabel(String id) {
    return 'Order ID: $id';
  }

  @override
  String statusLabel(String status) {
    return 'Status: $status';
  }

  @override
  String currencyLabel(String currency) {
    return 'Currency: $currency';
  }

  @override
  String totalLabel(String total) {
    return 'Total: $total';
  }

  @override
  String dateCreatedLabel(String date) {
    return 'Date Created: $date';
  }

  @override
  String get submitDataTitle => 'Submit Data';

  @override
  String get serviceLabel => 'Service';

  @override
  String get howManyPeople => 'How many people';

  @override
  String get feesInLE => 'Fees in LE';

  @override
  String get dataSubmitted => 'Data submitted successfully!';

  @override
  String get dataSubmitFailed => 'Failed to submit data';

  @override
  String get confirmBid => 'Confirm Bid';

  @override
  String serviceValue(String name) {
    return 'Service: $name';
  }

  @override
  String providerValue(String name) {
    return 'Provider: $name';
  }

  @override
  String priceValue(String price) {
    return 'Price: $price LE';
  }

  @override
  String timeValue(String time) {
    return 'Time: $time';
  }

  @override
  String get confirmAndSubmit => 'Confirm and Submit';

  @override
  String get bidConfirmed => 'Bid confirmed and saved successfully!';

  @override
  String get bidFailed => 'Failed to submit bid';

  @override
  String get oldOrderConfirmation => 'Order confirmation';

  @override
  String get numberOfItemsLabel => 'Number of Items';

  @override
  String get paymentMethodLabel => 'Payment method';

  @override
  String get cashOnDelivery => 'Cash On Delivery';

  @override
  String get specialRequests => 'Special Requests';

  @override
  String get specialRequestsHint => 'Type Your Special Request Here If The Items Are (Suit,Dress,etc...)';

  @override
  String addressLine(String buildingName, String flatNumber, String floorNumber) {
    return 'Street $buildingName, flat $flatNumber, floor $floorNumber';
  }
}
