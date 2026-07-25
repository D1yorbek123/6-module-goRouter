import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_uz.dart';

abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ru'),
    Locale('uz'),
  ];

  String get appTitle;

  String get pleaseFillAllFields;

  String get facebookLoginSuccess;

  String get welcomeBack;

  String get accountCreated;

  String get recoverAccount;

  String get inbox;

  String get shopin;

  String get toMe;

  String get resetPasswordEmailTitle;

  String get clickButtonSetupPassword;

  String get linkExpire;

  String get emailWord;

  String get usWord;

  String get resetPassword;

  String get newPassword;

  String get enterNewPassword;

  String get pleaseEnterPassword;

  String get passwordMinLength;

  String get confirmPassword;

  String get confirmNewPassword;

  String get pleaseConfirmPassword;

  String get passwordsDoNotMatch;

  String get save;

  String get back;

  String get instructionsSent;

  String get checkInbox;

  String get goToEmail;

  String get passwordResetTitle;

  String get email;

  String get enterEmailAddress;

  String get pleaseEnterEmail;

  String get pleaseEnterValidEmail;

  String get send;

  String get checkout;

  String get shippingAddress;

  String get change;

  String get payment;

  String get reviewProducts;

  String get placeOrder;

  String get congratulations;

  String get orderPlaced;

  String get continueShopping;

  String get emptyCart;

  String get emptyCartConfirm;

  String get cancel;

  String get yourCart;

  String get checkOut;

  String get delete;

  String deleteItemConfirm(String name);

  String get cartEmpty;

  String get lookingForIdeas;

  String get exploreNewProducts;

  String get shopinSpaced;

  String get amazingShopping;

  String get experienceNewWay;

  String get explore;

  String get facebookCom;

  String get loginWithFacebook;

  String get shopinWillReceive;

  String get publicProfileFriends;

  String get continueLabel;

  String get shopinNoPost;

  String get addToCart;

  String get accountCreatedSuccess;

  String get signIn;

  String get paymentMethod;

  String get name;

  String get cardNumber;

  String get expiryDate;

  String get cvc;

  String get setDefaultPayment;

  String get next;

  String get password;

  String get enterEmail;

  String get enterYourPassword;

  String get signInWithFacebook;

  String get signUp;

  String get forgotPassword;

  String get enterFullName;

  String get pleaseEnterName;

  String get nameMinLength;

  String get createPassword;

  String get confirmPasswordLabel;

  String get confirmYourPassword;

  String get resetSuccessMessage;

  String get categoryNew;

  String get furniture;

  String get electronic;

  String get fashion;

  String get productList;

  String get country;

  String get townCity;

  String get postcode;

  String get street;

  String get defaultShippingBilling;

  String itemsCount(int count);

  String deleteItemTitle(String name);

  String get enterEmailResetInstruction;

  String get hiGabriel;

  String get resetRequestReceived;

  String get ifYouDidntInitiate;

  String get andLetUsKnow;

  String reviewsCount(int count);

  String reviewsTitle(int count);

  String reviewLeftOn(String date);

  String get dontHaveAccount;

  String get alreadyHaveAccount;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ru', 'uz'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ru':
      return AppLocalizationsRu();
    case 'uz':
      return AppLocalizationsUz();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
