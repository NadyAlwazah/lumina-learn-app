
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class AddNewCardController extends GetxController {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // Text Controllers
  final TextEditingController cardNameController =
      TextEditingController();

  final TextEditingController cardNumberController =
      TextEditingController();

  final TextEditingController expiryDateController =
      TextEditingController();

  final TextEditingController cvvController =
      TextEditingController();

  // Reactive Preview Data
  final RxString cardName = ''.obs;
  final RxString cardNumber = ''.obs;
  final RxString expiryDate = ''.obs;

  // Update Card Preview
  void updateCardName(String value) {
    cardName.value = value;
  }

  void updateCardNumber(String value) {
    cardNumber.value = value;
  }

  void updateExpiryDate(String value) {
    expiryDate.value = value;
  }

  // Validation: Card Name
  String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Name is required';
    }

    if (!RegExp(r"^[a-zA-Z]+(?: [a-zA-Z]+)*$")
        .hasMatch(value.trim())) {
      return 'Only English letters are allowed';
    }

    return null;
  }

  // Validation: Card Number
  String? validateCardNumber(String? value) {
    final number = (value ?? '').replaceAll(' ', '');

    if (number.isEmpty) {
      return 'Card number is required';
    }

    if (!RegExp(r'^\d{16}$').hasMatch(number)) {
      return 'Card number must contain 16 digits';
    }

    return null;
  }

  // Validation: Expiry Date
  String? validateExpiry(String? value) {
    if (value == null ||
        !RegExp(r'^(0[1-9]|1[0-2])/\d{2}$')
            .hasMatch(value)) {
      return 'Enter a valid date (MM/YY)';
    }

    final parts = value.split('/');
    final month = int.parse(parts[0]);
    final year = int.parse(parts[1]);

    final now = DateTime.now();
    final currentYear = now.year % 100;
    final currentMonth = now.month;

    if (year < currentYear ||
        (year == currentYear && month < currentMonth)) {
      return 'Card has expired';
    }

    return null;
  }

  // Validation: CVV
  String? validateCvv(String? value) {
    if (value == null ||
        !RegExp(r'^\d{3,4}$').hasMatch(value)) {
      return 'CVV must contain 3 or 4 digits';
    }

    return null;
  }

  // Check All Card Data
  bool get isCardValid {
    return validateName(cardNameController.text) == null &&
        validateCardNumber(cardNumberController.text) == null &&
        validateExpiry(expiryDateController.text) == null &&
        validateCvv(cvvController.text) == null;
  }

  // Add New Card
  void addNewCard() {
    if (!formKey.currentState!.validate()) {
      return;
    }

    // Saving the card will be implemented later.
  }

  @override
  void onClose() {
    cardNameController.dispose();
    cardNumberController.dispose();
    expiryDateController.dispose();
    cvvController.dispose();

    super.onClose();
  }
}

class ExpiryDateFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final digits = newValue.text.replaceAll('/', '');

    if (digits.length > 4) {
      return oldValue;
    }

    final formatted = digits.length > 2
        ? '${digits.substring(0, 2)}/${digits.substring(2)}'
        : digits;

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(
        offset: formatted.length,
      ),
    );
  }
}