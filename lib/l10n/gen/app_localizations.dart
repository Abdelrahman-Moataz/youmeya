import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en')
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Youmeya'**
  String get appName;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get getStarted;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @finish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get finish;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @details.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get details;

  /// No description provided for @review.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get review;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @signUpTitle.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get signUpTitle;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get createAccount;

  /// No description provided for @emailAddress.
  ///
  /// In en, this message translates to:
  /// **'Email Address'**
  String get emailAddress;

  /// No description provided for @emailHint.
  ///
  /// In en, this message translates to:
  /// **'abdc@example.com'**
  String get emailHint;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @confirmYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm Your Password'**
  String get confirmYourPassword;

  /// No description provided for @createNewAccountLink.
  ///
  /// In en, this message translates to:
  /// **'Don’t Have An Account? Sign Up'**
  String get createNewAccountLink;

  /// No description provided for @alreadyHaveAccountLink.
  ///
  /// In en, this message translates to:
  /// **'Already A User? Login'**
  String get alreadyHaveAccountLink;

  /// No description provided for @completeRegistration.
  ///
  /// In en, this message translates to:
  /// **'Complete Registration'**
  String get completeRegistration;

  /// No description provided for @yourName.
  ///
  /// In en, this message translates to:
  /// **'Your Name'**
  String get yourName;

  /// No description provided for @yourNameHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your name'**
  String get yourNameHint;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get phoneNumber;

  /// No description provided for @phoneNumberHint.
  ///
  /// In en, this message translates to:
  /// **'+2012345678'**
  String get phoneNumberHint;

  /// No description provided for @addressLabel.
  ///
  /// In en, this message translates to:
  /// **'Address label'**
  String get addressLabel;

  /// No description provided for @addressLabelHint.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get addressLabelHint;

  /// No description provided for @buildingName.
  ///
  /// In en, this message translates to:
  /// **'Building name'**
  String get buildingName;

  /// No description provided for @buildingNameHint.
  ///
  /// In en, this message translates to:
  /// **'nasr'**
  String get buildingNameHint;

  /// No description provided for @buildingNumber.
  ///
  /// In en, this message translates to:
  /// **'Building number'**
  String get buildingNumber;

  /// No description provided for @buildingNumberHint.
  ///
  /// In en, this message translates to:
  /// **'12'**
  String get buildingNumberHint;

  /// No description provided for @floorNumber.
  ///
  /// In en, this message translates to:
  /// **'Floor number'**
  String get floorNumber;

  /// No description provided for @floorNumberHint.
  ///
  /// In en, this message translates to:
  /// **'15'**
  String get floorNumberHint;

  /// No description provided for @flatNumber.
  ///
  /// In en, this message translates to:
  /// **'Flat number'**
  String get flatNumber;

  /// No description provided for @flatNumberHint.
  ///
  /// In en, this message translates to:
  /// **'5'**
  String get flatNumberHint;

  /// No description provided for @addressDetails.
  ///
  /// In en, this message translates to:
  /// **'Address details'**
  String get addressDetails;

  /// No description provided for @addressDetailsHint.
  ///
  /// In en, this message translates to:
  /// **'Address details'**
  String get addressDetailsHint;

  /// No description provided for @loggedIn.
  ///
  /// In en, this message translates to:
  /// **'Logged in successfully'**
  String get loggedIn;

  /// No description provided for @signedOut.
  ///
  /// In en, this message translates to:
  /// **'Signed out successfully'**
  String get signedOut;

  /// No description provided for @errorGeneric.
  ///
  /// In en, this message translates to:
  /// **'An error occurred'**
  String get errorGeneric;

  /// No description provided for @errorNoUser.
  ///
  /// In en, this message translates to:
  /// **'No user found for that email.'**
  String get errorNoUser;

  /// No description provided for @errorWrongPassword.
  ///
  /// In en, this message translates to:
  /// **'Wrong password provided for that user.'**
  String get errorWrongPassword;

  /// No description provided for @errorNotSignedIn.
  ///
  /// In en, this message translates to:
  /// **'You are not signed in.'**
  String get errorNotSignedIn;

  /// No description provided for @errorPasswordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get errorPasswordsDoNotMatch;

  /// No description provided for @enterName.
  ///
  /// In en, this message translates to:
  /// **'Please enter your name'**
  String get enterName;

  /// No description provided for @enterPassword.
  ///
  /// In en, this message translates to:
  /// **'Please enter your password'**
  String get enterPassword;

  /// No description provided for @confirmPasswordPrompt.
  ///
  /// In en, this message translates to:
  /// **'Please confirm your password'**
  String get confirmPasswordPrompt;

  /// No description provided for @enterPhone.
  ///
  /// In en, this message translates to:
  /// **'Please enter your Phone number'**
  String get enterPhone;

  /// No description provided for @enterAddressLabel.
  ///
  /// In en, this message translates to:
  /// **'Please enter address label'**
  String get enterAddressLabel;

  /// No description provided for @enterSpecialRequest.
  ///
  /// In en, this message translates to:
  /// **'Please enter your special request'**
  String get enterSpecialRequest;

  /// No description provided for @savedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Saved successfully'**
  String get savedSuccessfully;

  /// No description provided for @updated.
  ///
  /// In en, this message translates to:
  /// **'Updated'**
  String get updated;

  /// No description provided for @noInternetTitle.
  ///
  /// In en, this message translates to:
  /// **'No Internet Connection'**
  String get noInternetTitle;

  /// No description provided for @noInternetBody.
  ///
  /// In en, this message translates to:
  /// **'Please check your internet connection'**
  String get noInternetBody;

  /// No description provided for @greeting.
  ///
  /// In en, this message translates to:
  /// **'👋 Hello, {name}'**
  String greeting(String name);

  /// No description provided for @greetingFallback.
  ///
  /// In en, this message translates to:
  /// **'there'**
  String get greetingFallback;

  /// No description provided for @profileNotSetUp.
  ///
  /// In en, this message translates to:
  /// **'Your profile is not set up yet. Add your details in Profile so we know where to deliver.'**
  String get profileNotSetUp;

  /// No description provided for @exploreOurServices.
  ///
  /// In en, this message translates to:
  /// **'Explore Our Services'**
  String get exploreOurServices;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navBooking.
  ///
  /// In en, this message translates to:
  /// **'Booking'**
  String get navBooking;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @splashTagline.
  ///
  /// In en, this message translates to:
  /// **'Your home, spotless with one tap!'**
  String get splashTagline;

  /// No description provided for @onboardingTitle1.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Youmeya'**
  String get onboardingTitle1;

  /// No description provided for @onboardingTitle2.
  ///
  /// In en, this message translates to:
  /// **'Choose from a range of services'**
  String get onboardingTitle2;

  /// No description provided for @onboardingTitle3.
  ///
  /// In en, this message translates to:
  /// **'Book in 3 easy steps'**
  String get onboardingTitle3;

  /// No description provided for @onboardingBody1.
  ///
  /// In en, this message translates to:
  /// **' Your trusted partner for spotless spaces. Let’s make your home and workplace shine effortlessly'**
  String get onboardingBody1;

  /// No description provided for @onboardingBody2.
  ///
  /// In en, this message translates to:
  /// **'Normal Cleaning, Deep Cleaning, Laundry, Ironing, and Commercial Cleaning. We’ve got all your cleaning needs covered'**
  String get onboardingBody2;

  /// No description provided for @onboardingBody3.
  ///
  /// In en, this message translates to:
  /// **'Select a service, schedule a time, and enjoy a spotless space. It’s that simple!'**
  String get onboardingBody3;

  /// No description provided for @serviceNormalCleaning.
  ///
  /// In en, this message translates to:
  /// **'Normal Cleaning'**
  String get serviceNormalCleaning;

  /// No description provided for @serviceDeepCleaning.
  ///
  /// In en, this message translates to:
  /// **'Deep Cleaning'**
  String get serviceDeepCleaning;

  /// No description provided for @serviceDryCleaning.
  ///
  /// In en, this message translates to:
  /// **'Dry Cleaning'**
  String get serviceDryCleaning;

  /// No description provided for @serviceDryCleaningAndIron.
  ///
  /// In en, this message translates to:
  /// **'Dry Cleaning And Iron'**
  String get serviceDryCleaningAndIron;

  /// No description provided for @servicePackagesAndMoves.
  ///
  /// In en, this message translates to:
  /// **'Packages And Moves'**
  String get servicePackagesAndMoves;

  /// No description provided for @serviceFurnitureCleaning.
  ///
  /// In en, this message translates to:
  /// **'Furniture Cleaning'**
  String get serviceFurnitureCleaning;

  /// No description provided for @serviceDescription.
  ///
  /// In en, this message translates to:
  /// **'Experience a spotless home with our professional cleaning services. Our skilled team provides thorough cleaning for every room, ensuring a fresh and inviting space. From dusting and mopping to wiping down surfaces, we handle all your cleaning needs with precision and care. Whether it\'s a one-time deep clean or regular maintenance, we tailor our services to meet your specific requirements. Enjoy a cleaner, healthier home without the hassle.'**
  String get serviceDescription;

  /// No description provided for @startsFrom.
  ///
  /// In en, this message translates to:
  /// **'Starts from {amount} EGP'**
  String startsFrom(String amount);

  /// No description provided for @descriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get descriptionLabel;

  /// No description provided for @bookNow.
  ///
  /// In en, this message translates to:
  /// **'Book Now'**
  String get bookNow;

  /// No description provided for @hoursQuestion.
  ///
  /// In en, this message translates to:
  /// **'How many hours do you need your helpers to stay?'**
  String get hoursQuestion;

  /// No description provided for @serviceDetailsLabel.
  ///
  /// In en, this message translates to:
  /// **'Service Details'**
  String get serviceDetailsLabel;

  /// No description provided for @serviceDetailsHint.
  ///
  /// In en, this message translates to:
  /// **'Enter details about the service'**
  String get serviceDetailsHint;

  /// No description provided for @whenService.
  ///
  /// In en, this message translates to:
  /// **'When would you like your service?'**
  String get whenService;

  /// No description provided for @whatTimeService.
  ///
  /// In en, this message translates to:
  /// **'What time would you like your service?'**
  String get whatTimeService;

  /// No description provided for @selectDate.
  ///
  /// In en, this message translates to:
  /// **'Select Date'**
  String get selectDate;

  /// No description provided for @selectTime.
  ///
  /// In en, this message translates to:
  /// **'Select Time'**
  String get selectTime;

  /// No description provided for @placeOrder.
  ///
  /// In en, this message translates to:
  /// **'Place Order'**
  String get placeOrder;

  /// No description provided for @orderPlacedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Order placed successfully!'**
  String get orderPlacedSuccess;

  /// No description provided for @orderFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to place order. Try again.'**
  String get orderFailed;

  /// No description provided for @fillAllFields.
  ///
  /// In en, this message translates to:
  /// **'Please fill in all fields'**
  String get fillAllFields;

  /// No description provided for @accept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get accept;

  /// No description provided for @locationValue.
  ///
  /// In en, this message translates to:
  /// **'Location: {location}'**
  String locationValue(String location);

  /// No description provided for @myProfile.
  ///
  /// In en, this message translates to:
  /// **'My Profile'**
  String get myProfile;

  /// No description provided for @nameValue.
  ///
  /// In en, this message translates to:
  /// **'Name: {name}'**
  String nameValue(String name);

  /// No description provided for @phoneValue.
  ///
  /// In en, this message translates to:
  /// **'Phone Number: +2 {phone}'**
  String phoneValue(String phone);

  /// No description provided for @updateAccountInfo.
  ///
  /// In en, this message translates to:
  /// **'Update Account Information'**
  String get updateAccountInfo;

  /// No description provided for @savedAddressesTitle.
  ///
  /// In en, this message translates to:
  /// **'Saved Addresses'**
  String get savedAddressesTitle;

  /// No description provided for @changeLanguage.
  ///
  /// In en, this message translates to:
  /// **'Change Language'**
  String get changeLanguage;

  /// No description provided for @languageTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose your language'**
  String get languageTitle;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @arabic.
  ///
  /// In en, this message translates to:
  /// **'العربية'**
  String get arabic;

  /// No description provided for @faq.
  ///
  /// In en, this message translates to:
  /// **'FAQ'**
  String get faq;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Signout'**
  String get signOut;

  /// No description provided for @profileData.
  ///
  /// In en, this message translates to:
  /// **'Profile Data'**
  String get profileData;

  /// No description provided for @labelName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get labelName;

  /// No description provided for @labelEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get labelEmail;

  /// No description provided for @labelPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get labelPhone;

  /// No description provided for @labelPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get labelPassword;

  /// No description provided for @notAvailable.
  ///
  /// In en, this message translates to:
  /// **'Not available'**
  String get notAvailable;

  /// No description provided for @editMyName.
  ///
  /// In en, this message translates to:
  /// **'Edit my Name'**
  String get editMyName;

  /// No description provided for @editMyEmail.
  ///
  /// In en, this message translates to:
  /// **'Edite my Email'**
  String get editMyEmail;

  /// No description provided for @editMyPhone.
  ///
  /// In en, this message translates to:
  /// **'Edit my phone number'**
  String get editMyPhone;

  /// No description provided for @editMyPassword.
  ///
  /// In en, this message translates to:
  /// **'Edite my Password'**
  String get editMyPassword;

  /// No description provided for @currentPassword.
  ///
  /// In en, this message translates to:
  /// **'Current password'**
  String get currentPassword;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get newPassword;

  /// No description provided for @addNewAddress.
  ///
  /// In en, this message translates to:
  /// **'Add new Address'**
  String get addNewAddress;

  /// No description provided for @aboutTitle.
  ///
  /// In en, this message translates to:
  /// **'About Youmeya'**
  String get aboutTitle;

  /// No description provided for @aboutIntro.
  ///
  /// In en, this message translates to:
  /// **'Welcome to YouMeya, your go-to solution for all your ironing and dry cleaning needs. We understand the hassle of keeping your clothes crisp and clean, which is why we\'ve designed YouMeya to make your life easier.'**
  String get aboutIntro;

  /// No description provided for @aboutMissionTitle.
  ///
  /// In en, this message translates to:
  /// **'Our Mission'**
  String get aboutMissionTitle;

  /// No description provided for @aboutMission.
  ///
  /// In en, this message translates to:
  /// **'At YouMeya, our mission is to provide you with the most convenient and efficient ironing and dry cleaning services. We strive to deliver impeccable results while saving you time and effort, so you can focus on what truly matters.'**
  String get aboutMission;

  /// No description provided for @aboutWhyTitle.
  ///
  /// In en, this message translates to:
  /// **'Why Choose YouMeya?'**
  String get aboutWhyTitle;

  /// No description provided for @aboutWhy.
  ///
  /// In en, this message translates to:
  /// **'YouMeya combines advanced technology with exceptional service to provide you with a seamless experience. Whether you need a quick press for a business meeting or a thorough cleaning for your delicate garments, YouMeya is here to help.'**
  String get aboutWhy;

  /// No description provided for @aboutContactTitle.
  ///
  /// In en, this message translates to:
  /// **'Contact Us'**
  String get aboutContactTitle;

  /// No description provided for @aboutContactBody.
  ///
  /// In en, this message translates to:
  /// **'Got questions or need assistance? Feel free to reach out to us:'**
  String get aboutContactBody;

  /// No description provided for @aboutEmail.
  ///
  /// In en, this message translates to:
  /// **'* Email: YoumeyaApp@outlook.com'**
  String get aboutEmail;

  /// No description provided for @aboutThanks.
  ///
  /// In en, this message translates to:
  /// **'Thank you for choosing YouMeya. We look forward to serving you!'**
  String get aboutThanks;

  /// No description provided for @checkout.
  ///
  /// In en, this message translates to:
  /// **'Checkout'**
  String get checkout;

  /// No description provided for @yourBasket.
  ///
  /// In en, this message translates to:
  /// **'Your Basket'**
  String get yourBasket;

  /// No description provided for @cartIsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Cart is Empty'**
  String get cartIsEmpty;

  /// No description provided for @selectPickupDate.
  ///
  /// In en, this message translates to:
  /// **'Select Pickup Date'**
  String get selectPickupDate;

  /// No description provided for @selectPickupTime.
  ///
  /// In en, this message translates to:
  /// **'Select Pickup Time'**
  String get selectPickupTime;

  /// No description provided for @selectAddress.
  ///
  /// In en, this message translates to:
  /// **'Select Address'**
  String get selectAddress;

  /// No description provided for @selectLocation.
  ///
  /// In en, this message translates to:
  /// **'Select Location'**
  String get selectLocation;

  /// No description provided for @deliveringTo.
  ///
  /// In en, this message translates to:
  /// **'Delivering to'**
  String get deliveringTo;

  /// No description provided for @paymentMethod.
  ///
  /// In en, this message translates to:
  /// **'Payment Method'**
  String get paymentMethod;

  /// No description provided for @cash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get cash;

  /// No description provided for @visa.
  ///
  /// In en, this message translates to:
  /// **'Visa'**
  String get visa;

  /// No description provided for @specialRequest.
  ///
  /// In en, this message translates to:
  /// **'Special Request'**
  String get specialRequest;

  /// No description provided for @specialRequestHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your special request'**
  String get specialRequestHint;

  /// No description provided for @subtotal.
  ///
  /// In en, this message translates to:
  /// **'Subtotal'**
  String get subtotal;

  /// No description provided for @delivery.
  ///
  /// In en, this message translates to:
  /// **'Delivery'**
  String get delivery;

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get total;

  /// No description provided for @egpAmount.
  ///
  /// In en, this message translates to:
  /// **'{amount} EGP'**
  String egpAmount(String amount);

  /// No description provided for @deliveryFeesLabel.
  ///
  /// In en, this message translates to:
  /// **'Delivery Fees'**
  String get deliveryFeesLabel;

  /// No description provided for @trackMyOrder.
  ///
  /// In en, this message translates to:
  /// **'Track My Order'**
  String get trackMyOrder;

  /// No description provided for @orderConfirmationTitle.
  ///
  /// In en, this message translates to:
  /// **'Order Confirmation'**
  String get orderConfirmationTitle;

  /// No description provided for @yourOrderIsPlaced.
  ///
  /// In en, this message translates to:
  /// **'Your Order Is Placed!'**
  String get yourOrderIsPlaced;

  /// No description provided for @orderPlacedBody.
  ///
  /// In en, this message translates to:
  /// **'You can track your order from the \nhistory screen or click the below button'**
  String get orderPlacedBody;

  /// No description provided for @historyTitle.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get historyTitle;

  /// No description provided for @noOrderYet.
  ///
  /// In en, this message translates to:
  /// **'No order yet'**
  String get noOrderYet;

  /// No description provided for @orderPlacedStatus.
  ///
  /// In en, this message translates to:
  /// **'order Placed'**
  String get orderPlacedStatus;

  /// No description provided for @confirmedStatus.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get confirmedStatus;

  /// No description provided for @onDeliveryStatus.
  ///
  /// In en, this message translates to:
  /// **'order on delivery'**
  String get onDeliveryStatus;

  /// No description provided for @deliveredStatus.
  ///
  /// In en, this message translates to:
  /// **'Order delivered'**
  String get deliveredStatus;

  /// No description provided for @doneStatus.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get doneStatus;

  /// No description provided for @orderNum.
  ///
  /// In en, this message translates to:
  /// **'Order num: #{number}'**
  String orderNum(String number);

  /// No description provided for @numberOfItems.
  ///
  /// In en, this message translates to:
  /// **'Number Of Items: {count, plural, =0{none} =1{1 item} other{{count} items}}'**
  String numberOfItems(int count);

  /// No description provided for @orderDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Order Details'**
  String get orderDetailsTitle;

  /// No description provided for @orderItems.
  ///
  /// In en, this message translates to:
  /// **'Order Items'**
  String get orderItems;

  /// No description provided for @deliveryAddress.
  ///
  /// In en, this message translates to:
  /// **'Delivery Address'**
  String get deliveryAddress;

  /// No description provided for @trackYourOrder.
  ///
  /// In en, this message translates to:
  /// **'Track Your Order'**
  String get trackYourOrder;

  /// No description provided for @orderStatusTitle.
  ///
  /// In en, this message translates to:
  /// **'Order Status'**
  String get orderStatusTitle;

  /// No description provided for @support.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get support;

  /// No description provided for @stepReceived.
  ///
  /// In en, this message translates to:
  /// **'Received'**
  String get stepReceived;

  /// No description provided for @stepMagic.
  ///
  /// In en, this message translates to:
  /// **'Magic Happening'**
  String get stepMagic;

  /// No description provided for @stepDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get stepDone;

  /// No description provided for @stepDelivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get stepDelivered;

  /// No description provided for @orderRating.
  ///
  /// In en, this message translates to:
  /// **'Order Rating'**
  String get orderRating;

  /// No description provided for @writeReview.
  ///
  /// In en, this message translates to:
  /// **'Write a review'**
  String get writeReview;

  /// No description provided for @noNotification.
  ///
  /// In en, this message translates to:
  /// **'No Notification'**
  String get noNotification;

  /// No description provided for @noNotificationBody.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have any notification'**
  String get noNotificationBody;

  /// No description provided for @somethingWrongBody.
  ///
  /// In en, this message translates to:
  /// **'Oops, your connection seems off... \nKeep Calm, light a fire and click the below button'**
  String get somethingWrongBody;

  /// No description provided for @driveMeHome.
  ///
  /// In en, this message translates to:
  /// **'Drive me home'**
  String get driveMeHome;

  /// No description provided for @noProducts.
  ///
  /// In en, this message translates to:
  /// **'No Products available'**
  String get noProducts;

  /// No description provided for @itemAdded.
  ///
  /// In en, this message translates to:
  /// **'Item added to the Basket'**
  String get itemAdded;

  /// No description provided for @tabTop.
  ///
  /// In en, this message translates to:
  /// **'Top'**
  String get tabTop;

  /// No description provided for @tabBottoms.
  ///
  /// In en, this message translates to:
  /// **'Bottoms'**
  String get tabBottoms;

  /// No description provided for @tabFormal.
  ///
  /// In en, this message translates to:
  /// **'Formal'**
  String get tabFormal;

  /// No description provided for @topsBasketEmpty.
  ///
  /// In en, this message translates to:
  /// **'Tops Basket is Empty'**
  String get topsBasketEmpty;

  /// No description provided for @bottomsBasketEmpty.
  ///
  /// In en, this message translates to:
  /// **'Bottoms Basket is Empty'**
  String get bottomsBasketEmpty;

  /// No description provided for @formalBasketEmpty.
  ///
  /// In en, this message translates to:
  /// **'Formal Basket is Empty'**
  String get formalBasketEmpty;

  /// No description provided for @basketTitle.
  ///
  /// In en, this message translates to:
  /// **'Basket'**
  String get basketTitle;

  /// No description provided for @noOrderYetBasket.
  ///
  /// In en, this message translates to:
  /// **'No Order Yet'**
  String get noOrderYetBasket;

  /// No description provided for @goToCheckout.
  ///
  /// In en, this message translates to:
  /// **'Go to Check out'**
  String get goToCheckout;

  /// No description provided for @stepOfThree.
  ///
  /// In en, this message translates to:
  /// **'step 1 of 3'**
  String get stepOfThree;

  /// No description provided for @helpersQuestion.
  ///
  /// In en, this message translates to:
  /// **'How many hours do you need your professional to stay?'**
  String get helpersQuestion;

  /// No description provided for @ordersTitle.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get ordersTitle;

  /// No description provided for @noOrdersFound.
  ///
  /// In en, this message translates to:
  /// **'No orders found'**
  String get noOrdersFound;

  /// No description provided for @couldNotLoadOrders.
  ///
  /// In en, this message translates to:
  /// **'Could not load orders ({code}).'**
  String couldNotLoadOrders(String code);

  /// No description provided for @orderIdLabel.
  ///
  /// In en, this message translates to:
  /// **'Order ID: {id}'**
  String orderIdLabel(String id);

  /// No description provided for @statusLabel.
  ///
  /// In en, this message translates to:
  /// **'Status: {status}'**
  String statusLabel(String status);

  /// No description provided for @currencyLabel.
  ///
  /// In en, this message translates to:
  /// **'Currency: {currency}'**
  String currencyLabel(String currency);

  /// No description provided for @totalLabel.
  ///
  /// In en, this message translates to:
  /// **'Total: {total}'**
  String totalLabel(String total);

  /// No description provided for @dateCreatedLabel.
  ///
  /// In en, this message translates to:
  /// **'Date Created: {date}'**
  String dateCreatedLabel(String date);

  /// No description provided for @submitDataTitle.
  ///
  /// In en, this message translates to:
  /// **'Submit Data'**
  String get submitDataTitle;

  /// No description provided for @serviceLabel.
  ///
  /// In en, this message translates to:
  /// **'Service'**
  String get serviceLabel;

  /// No description provided for @howManyPeople.
  ///
  /// In en, this message translates to:
  /// **'How many people'**
  String get howManyPeople;

  /// No description provided for @feesInLE.
  ///
  /// In en, this message translates to:
  /// **'Fees in LE'**
  String get feesInLE;

  /// No description provided for @dataSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Data submitted successfully!'**
  String get dataSubmitted;

  /// No description provided for @dataSubmitFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to submit data'**
  String get dataSubmitFailed;

  /// No description provided for @confirmBid.
  ///
  /// In en, this message translates to:
  /// **'Confirm Bid'**
  String get confirmBid;

  /// No description provided for @serviceValue.
  ///
  /// In en, this message translates to:
  /// **'Service: {name}'**
  String serviceValue(String name);

  /// No description provided for @providerValue.
  ///
  /// In en, this message translates to:
  /// **'Provider: {name}'**
  String providerValue(String name);

  /// No description provided for @priceValue.
  ///
  /// In en, this message translates to:
  /// **'Price: {price} LE'**
  String priceValue(String price);

  /// No description provided for @timeValue.
  ///
  /// In en, this message translates to:
  /// **'Time: {time}'**
  String timeValue(String time);

  /// No description provided for @confirmAndSubmit.
  ///
  /// In en, this message translates to:
  /// **'Confirm and Submit'**
  String get confirmAndSubmit;

  /// No description provided for @bidConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Bid confirmed and saved successfully!'**
  String get bidConfirmed;

  /// No description provided for @bidFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to submit bid'**
  String get bidFailed;

  /// No description provided for @oldOrderConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Order confirmation'**
  String get oldOrderConfirmation;

  /// No description provided for @numberOfItemsLabel.
  ///
  /// In en, this message translates to:
  /// **'Number of Items'**
  String get numberOfItemsLabel;

  /// No description provided for @paymentMethodLabel.
  ///
  /// In en, this message translates to:
  /// **'Payment method'**
  String get paymentMethodLabel;

  /// No description provided for @cashOnDelivery.
  ///
  /// In en, this message translates to:
  /// **'Cash On Delivery'**
  String get cashOnDelivery;

  /// No description provided for @specialRequests.
  ///
  /// In en, this message translates to:
  /// **'Special Requests'**
  String get specialRequests;

  /// No description provided for @specialRequestsHint.
  ///
  /// In en, this message translates to:
  /// **'Type Your Special Request Here If The Items Are (Suit,Dress,etc...)'**
  String get specialRequestsHint;

  /// No description provided for @addressLine.
  ///
  /// In en, this message translates to:
  /// **'Street {buildingName}, flat {flatNumber}, floor {floorNumber}'**
  String addressLine(String buildingName, String flatNumber, String floorNumber);
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar': return AppLocalizationsAr();
    case 'en': return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
