// Fonts and the few shared values the app needs in code.
//
// Every piece of text the customer reads now lives in the translation files:
//   lib/l10n/app_en.arb  (English)
//   lib/l10n/app_ar.arb  (Arabic)
// Add a new string there, then use context.l10n.myString in the widget.
// The service names below are keys stored in Firestore, so they stay in
// English whatever language the app is showing; lib/l10n/service_names.dart
// turns them into the label to display.

//fonts
const interThin = "Inter-Light";
const medium = "Outfit-Medium";
const emailHint = "abdc@example.com";
const email = "Email Address";
const passwordHint = "****************";
const password = "Password";
const confirmYourPasswordHint = "Confirm Your Password";
const confirmYourPassword = "Confirm Your Password";
const forgetPassword = "Forget Your Password?";
const createAccount = "Create Account";
const login = "Login";
const signup = "Create Account";
const orSignInWith = "Or Sign in with";
const home = "Home";
const history = "Booking";
const mark = "| ";
const services = "Services";
const profile = "Profile";
const loggedIn = "Logged in successfully";
const youmeya = "youmeya";

const deliveryFees = 25;

const cleaning = "cleaning";

const homeTitle = [
  "Normal Cleaning","Deep Cleaning","Dry Cleaning","Dry Cleaning And Iron",
  "Packages And Moves", "Furniture Cleaning"
];

const subCategory = [
  "AC Check Up",
  "AC Regular Service",
  "AC Installation",
  "AC Uninstallation"
];

const description = "Experience a spotless home with our professional "
"cleaning services. Our skilled team provides thorough cleaning for "
"every room, ensuring a fresh and inviting space. From dusting and "
"mopping to wiping down surfaces, we handle all your cleaning needs "
"with precision and care. Whether it's a one-time deep clean or regular "
"maintenance, we tailor our services to meet your specific requirements."
" Enjoy a cleaner, healthier home without the hassle.";
