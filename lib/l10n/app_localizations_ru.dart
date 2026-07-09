// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'ShopIn';

  @override
  String get pleaseFillAllFields => 'Пожалуйста, заполните все поля';

  @override
  String get facebookLoginSuccess => 'Вы успешно вошли через Facebook!';

  @override
  String get welcomeBack => 'С возвращением в ShopIn!';

  @override
  String get accountCreated => 'Аккаунт успешно создан!';

  @override
  String get recoverAccount => 'Восстановить аккаунт';

  @override
  String get inbox => 'Входящие';

  @override
  String get shopin => 'Shopin';

  @override
  String get toMe => 'мне';

  @override
  String get resetPasswordEmailTitle => 'Сбросить пароль Shopin';

  @override
  String get clickButtonSetupPassword =>
      'Нажмите кнопку ниже, чтобы установить новый пароль.';

  @override
  String get linkExpire => 'Эта ссылка истечёт через 1 час.';

  @override
  String get emailWord => 'email';

  @override
  String get usWord => 'нам';

  @override
  String get resetPassword => 'Сбросить пароль';

  @override
  String get newPassword => 'Новый пароль';

  @override
  String get enterNewPassword => 'Введите новый пароль';

  @override
  String get pleaseEnterPassword => 'Пожалуйста, введите пароль';

  @override
  String get passwordMinLength => 'Пароль должен содержать не менее 6 символов';

  @override
  String get confirmPassword => 'Подтвердите пароль';

  @override
  String get confirmNewPassword => 'Подтвердите новый пароль';

  @override
  String get pleaseConfirmPassword => 'Пожалуйста, подтвердите пароль';

  @override
  String get passwordsDoNotMatch => 'Пароли не совпадают';

  @override
  String get save => 'Сохранить';

  @override
  String get back => 'Назад';

  @override
  String get instructionsSent => 'Инструкции отправлены!';

  @override
  String get checkInbox =>
      'Проверьте почту и следуйте инструкциям для сброса пароля.';

  @override
  String get goToEmail => 'Перейти к почте';

  @override
  String get passwordResetTitle => 'Сброс пароля';

  @override
  String get email => 'Email';

  @override
  String get enterEmailAddress => 'Введите ваш email адрес';

  @override
  String get pleaseEnterEmail => 'Пожалуйста, введите email';

  @override
  String get pleaseEnterValidEmail => 'Пожалуйста, введите корректный email';

  @override
  String get send => 'Отправить';

  @override
  String get checkout => 'Оформление заказа';

  @override
  String get shippingAddress => 'Адрес доставки';

  @override
  String get change => 'Изменить';

  @override
  String get payment => 'Оплата';

  @override
  String get reviewProducts => 'Просмотр товаров';

  @override
  String get placeOrder => 'Оформить заказ';

  @override
  String get congratulations => 'Поздравляем';

  @override
  String get orderPlaced => 'Ваш заказ успешно оформлен.';

  @override
  String get continueShopping => 'Продолжить покупки';

  @override
  String get emptyCart => 'Очистить корзину';

  @override
  String get emptyCartConfirm =>
      'Вы уверены, что хотите удалить все товары из корзины?';

  @override
  String get cancel => 'Отмена';

  @override
  String get yourCart => 'Ваша корзина';

  @override
  String get checkOut => 'Оформить';

  @override
  String get delete => 'Удалить';

  @override
  String deleteItemConfirm(String name) {
    return 'Вы уверены, что хотите удалить \"$name\" из корзины?';
  }

  @override
  String get cartEmpty => 'Ваша корзина пуста';

  @override
  String get lookingForIdeas => 'Ищете идеи?';

  @override
  String get exploreNewProducts => 'Смотреть новые товары';

  @override
  String get shopinSpaced => 'S H O P I N';

  @override
  String get amazingShopping => 'Удивительный шопинг';

  @override
  String get experienceNewWay => 'Почувствуйте новый способ покупок.';

  @override
  String get explore => 'Смотреть';

  @override
  String get facebookCom => 'facebook.com';

  @override
  String get loginWithFacebook => 'Войти через Facebook';

  @override
  String get shopinWillReceive => 'Shopin получит';

  @override
  String get publicProfileFriends => 'ваш публичный профиль и список друзей';

  @override
  String get continueLabel => 'Продолжить';

  @override
  String get shopinNoPost =>
      'Shopin не будет публиковать от вашего имени в Facebook.';

  @override
  String get addToCart => 'Добавить в корзину';

  @override
  String get accountCreatedSuccess => 'Ваш аккаунт успешно создан.';

  @override
  String get signIn => 'Войти';

  @override
  String get paymentMethod => 'Способ оплаты';

  @override
  String get name => 'Имя';

  @override
  String get cardNumber => 'Номер карты';

  @override
  String get expiryDate => 'Срок действия';

  @override
  String get cvc => 'CVC';

  @override
  String get setDefaultPayment => 'Установить как способ оплаты по умолчанию';

  @override
  String get next => 'Далее';

  @override
  String get password => 'Пароль';

  @override
  String get enterEmail => 'Введите ваш email';

  @override
  String get enterYourPassword => 'Введите ваш пароль';

  @override
  String get signInWithFacebook => 'Войти через Facebook';

  @override
  String get signUp => 'Зарегистрироваться';

  @override
  String get forgotPassword => 'Забыли пароль';

  @override
  String get enterFullName => 'Введите ваше полное имя';

  @override
  String get pleaseEnterName => 'Пожалуйста, введите ваше имя';

  @override
  String get nameMinLength => 'Имя должно содержать не менее 2 символов';

  @override
  String get createPassword => 'Создайте пароль';

  @override
  String get confirmPasswordLabel => 'Подтвердите пароль';

  @override
  String get confirmYourPassword => 'Подтвердите ваш пароль';

  @override
  String get resetSuccessMessage =>
      'Вы успешно сбросили пароль. Используйте новый пароль для входа.';

  @override
  String get categoryNew => 'Новое';

  @override
  String get furniture => 'Мебель';

  @override
  String get electronic => 'Электроника';

  @override
  String get fashion => 'Мода';

  @override
  String get productList => 'Список товаров';

  @override
  String get country => 'Страна';

  @override
  String get townCity => 'Город';

  @override
  String get postcode => 'Почтовый индекс';

  @override
  String get street => 'Улица';

  @override
  String get defaultShippingBilling =>
      'Это будет вашим адресом доставки по умолчанию. Это будет вашим адресом для выставления счетов по умолчанию.';

  @override
  String itemsCount(int count) {
    return '$count товаров';
  }

  @override
  String deleteItemTitle(String name) {
    return 'Удалить $name?';
  }

  @override
  String get enterEmailResetInstruction =>
      'Введите email, привязанный к вашему аккаунту, и мы отправим вам инструкции по сбросу пароля.';

  @override
  String get hiGabriel => 'Здравствуйте, Gabriel,';

  @override
  String get resetRequestReceived =>
      'Мы получили запрос на сброс пароля для вашего аккаунта Shopin.';

  @override
  String get ifYouDidntInitiate =>
      'Если вы не отправляли этот запрос, пожалуйста, напишите ';

  @override
  String get andLetUsKnow => ' и сообщите нам немедленно.';

  @override
  String reviewsCount(int count) {
    return '$count отзывов';
  }

  @override
  String reviewsTitle(int count) {
    return 'Отзывы ($count)';
  }

  @override
  String reviewLeftOn(String date) {
    return '$date';
  }

  @override
  String get dontHaveAccount => 'Нет аккаунта? ';

  @override
  String get alreadyHaveAccount => 'Уже есть аккаунт? ';
}
