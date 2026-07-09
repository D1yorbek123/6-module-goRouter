// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'ShopIn';

  @override
  String get pleaseFillAllFields => 'Please fill all fields';

  @override
  String get facebookLoginSuccess => 'Logged in successfully with Facebook!';

  @override
  String get welcomeBack => 'Welcome back to ShopIn!';

  @override
  String get accountCreated => 'Account created successfully!';

  @override
  String get recoverAccount => 'Recover account';

  @override
  String get inbox => 'Inbox';

  @override
  String get shopin => 'Shopin';

  @override
  String get toMe => 'to me';

  @override
  String get resetPasswordEmailTitle => 'Reset your Shopin password';

  @override
  String get clickButtonSetupPassword =>
      'Click the button below to setup a new password.';

  @override
  String get linkExpire => 'This link will expire in 1 hour.';

  @override
  String get emailWord => 'email';

  @override
  String get usWord => 'us';

  @override
  String get resetPassword => 'Reset Password';

  @override
  String get newPassword => 'New Password';

  @override
  String get enterNewPassword => 'Enter your new password';

  @override
  String get pleaseEnterPassword => 'Please enter your password';

  @override
  String get passwordMinLength => 'Password must be at least 6 characters';

  @override
  String get confirmPassword => 'Confirm Password';

  @override
  String get confirmNewPassword => 'Confirm your new password';

  @override
  String get pleaseConfirmPassword => 'Please confirm your password';

  @override
  String get passwordsDoNotMatch => 'Passwords do not match';

  @override
  String get save => 'Save';

  @override
  String get back => 'Back';

  @override
  String get instructionsSent => 'Instructions sent!';

  @override
  String get checkInbox =>
      'Check your inbox and follow the instructions to reset your password.';

  @override
  String get goToEmail => 'Go to Email';

  @override
  String get passwordResetTitle => 'Password Reset';

  @override
  String get email => 'Email';

  @override
  String get enterEmailAddress => 'Enter your email address';

  @override
  String get pleaseEnterEmail => 'Please enter your email';

  @override
  String get pleaseEnterValidEmail => 'Please enter a valid email';

  @override
  String get send => 'Send';

  @override
  String get checkout => 'Checkout';

  @override
  String get shippingAddress => 'Shipping Address';

  @override
  String get change => 'Change';

  @override
  String get payment => 'Payment';

  @override
  String get reviewProducts => 'Review Products';

  @override
  String get placeOrder => 'Place Order';

  @override
  String get congratulations => 'Congratulations';

  @override
  String get orderPlaced => 'Your order has been successfully placed.';

  @override
  String get continueShopping => 'Continue Shopping';

  @override
  String get emptyCart => 'Empty Cart';

  @override
  String get emptyCartConfirm =>
      'Are you sure you want to delete all items in your cart?';

  @override
  String get cancel => 'Cancel';

  @override
  String get yourCart => 'Your Cart';

  @override
  String get checkOut => 'Check Out';

  @override
  String get delete => 'Delete';

  @override
  String deleteItemConfirm(String name) {
    return 'Are you sure you want to delete \"$name\" from your cart?';
  }

  @override
  String get cartEmpty => 'Your cart is empty';

  @override
  String get lookingForIdeas => 'Looking for ideas?';

  @override
  String get exploreNewProducts => 'Explore New Products';

  @override
  String get shopinSpaced => 'S H O P I N';

  @override
  String get amazingShopping => 'Amazing shopping';

  @override
  String get experienceNewWay => 'Experience a new way of shopping.';

  @override
  String get explore => 'Explore';

  @override
  String get facebookCom => 'facebook.com';

  @override
  String get loginWithFacebook => 'Log in with Facebook';

  @override
  String get shopinWillReceive => 'Shopin will receive';

  @override
  String get publicProfileFriends => 'your public profile and friends list';

  @override
  String get continueLabel => 'Continue';

  @override
  String get shopinNoPost => 'Shopin will not post on your behalf on Facebook.';

  @override
  String get addToCart => 'Add to Cart';

  @override
  String get accountCreatedSuccess =>
      'Your account has been successfully created.';

  @override
  String get signIn => 'Sign In';

  @override
  String get paymentMethod => 'Payment Method';

  @override
  String get name => 'Name';

  @override
  String get cardNumber => 'Card number';

  @override
  String get expiryDate => 'Expiry Date';

  @override
  String get cvc => 'CVC';

  @override
  String get setDefaultPayment => 'Set as your default payment method';

  @override
  String get next => 'Next';

  @override
  String get password => 'Password';

  @override
  String get enterEmail => 'Enter your email';

  @override
  String get enterYourPassword => 'Enter your password';

  @override
  String get signInWithFacebook => 'Sign in with Facebook';

  @override
  String get signUp => 'Sign Up';

  @override
  String get forgotPassword => 'Forgot password';

  @override
  String get enterFullName => 'Enter your full name';

  @override
  String get pleaseEnterName => 'Please enter your name';

  @override
  String get nameMinLength => 'Name must be at least 2 characters';

  @override
  String get createPassword => 'Create a password';

  @override
  String get confirmPasswordLabel => 'Confirm password';

  @override
  String get confirmYourPassword => 'Confirm your password';

  @override
  String get resetSuccessMessage =>
      'You successfully reset your password. Please use your new password to sign in.';

  @override
  String get categoryNew => 'New';

  @override
  String get furniture => 'Furniture';

  @override
  String get electronic => 'Electronic';

  @override
  String get fashion => 'Fashion';

  @override
  String get productList => 'Product List';

  @override
  String get country => 'Country';

  @override
  String get townCity => 'Town / City';

  @override
  String get postcode => 'Postcode';

  @override
  String get street => 'Street';

  @override
  String get defaultShippingBilling =>
      'This will be your default shipping address. This will be your default billing address.';

  @override
  String itemsCount(int count) {
    return '$count items';
  }

  @override
  String deleteItemTitle(String name) {
    return 'Delete $name?';
  }

  @override
  String get enterEmailResetInstruction =>
      'Enter the email associated with your account and we\'ll send you instructions to reset your password.';

  @override
  String get hiGabriel => 'Hi Gabriel,';

  @override
  String get resetRequestReceived =>
      'We received a request to reset the password for your Shopin account.';

  @override
  String get ifYouDidntInitiate =>
      'If you didn\'t initiate this request, please ';

  @override
  String get andLetUsKnow => ' and let us know immediately.';

  @override
  String reviewsCount(int count) {
    return '$count Reviews';
  }

  @override
  String reviewsTitle(int count) {
    return 'Reviews ($count)';
  }

  @override
  String reviewLeftOn(String date) {
    return '$date';
  }

  @override
  String get dontHaveAccount => 'Don\'t have an account? ';

  @override
  String get alreadyHaveAccount => 'Already have an account? ';
}
