import 'package:flutter/material.dart';

class CheckoutManager extends ChangeNotifier {
  static final CheckoutManager instance = CheckoutManager._internal();

  factory CheckoutManager() {
    return instance;
  }

  CheckoutManager._internal();

  String country = 'Germany';
  String city = 'Berlin';
  String postcode = '10114';
  String street = 'Schinkenstraße 35';

  String paymentType = 'Mastercard'; 
  String cardholderName = 'Gabriel Chapman';
  String cardNumber = '*** **** **** 5708';
  String expiryDate = '06/23';
  String cvc = '***';
  bool isDefaultPayment = true;

  void updateAddress({
    required String country,
    required String city,
    required String postcode,
    required String street,
  }) {
    this.country = country;
    this.city = city;
    this.postcode = postcode;
    this.street = street;
    notifyListeners();
  }

  void updatePayment({
    required String paymentType,
    required String cardholderName,
    required String cardNumber,
    required String expiryDate,
    required String cvc,
    required bool isDefaultPayment,
  }) {
    this.paymentType = paymentType;
    this.cardholderName = cardholderName;
    this.cardNumber = cardNumber;
    this.expiryDate = expiryDate;
    this.cvc = cvc;
    this.isDefaultPayment = isDefaultPayment;
    notifyListeners();
  }
}

