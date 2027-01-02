
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class AddNewCardController extends GetxController {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final TextEditingController cardNameController =
      TextEditingController();

  final CardNumberTextController cardNumberController =
      CardNumberTextController();

  final TextEditingController expiryDateController =
      TextEditingController();

  final TextEditingController cvvController =
      TextEditingController();

  final RxString cardName = ''.obs;
  final RxString cardNumber = ''.obs;
  final RxString expiryDate = ''.obs;

  void updateCardName(String value) {
    cardName.value = value;
  }

  void updateCardNumber(String value) {
    cardNumber.value = value;
  }

  void updateExpiryDate(String value) {
    expiryDate.value = value;
  }

  String get maskedCardNumber {
    final digits =
        cardNumberController.text.replaceAll(RegExp(r'\D'), '');

    final masked = digits.length <= 6
        ? '•' * digits.length
        : '${'•' * 6}${digits.substring(6)}';

    final groups = <String>[];

    for (int i = 0; i < masked.length; i += 4) {
      final end =
          (i + 4 < masked.length) ? i + 4 : masked.length;

      groups.add(masked.substring(i, end));
    }

    return groups.join(' ');
  }

  String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Name is required';
    }

    if (!RegExp(r'^[a-zA-Z]+(?: [a-zA-Z]+)*$')
        .hasMatch(value.trim())) {
      return 'Only English letters are allowed';
    }

    return null;
  }

  String? validateCardNumber(String? value) {
    final number = (value ?? '').replaceAll(RegExp(r'\D'), '');

    if (number.isEmpty) {
      return 'Card number is required';
    }

    if (!RegExp(r'^\d{16}$').hasMatch(number)) {
      return 'Card number must contain 16 digits';
    }

    return null;
  }

  String? validateExpiry(String? value) {
    if (value == null ||
        !RegExp(r'^(0[1-9]|1[0-2])/\d{2}$').hasMatch(value)) {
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

  String? validateCvv(String? value) {
    if (value == null ||
        !RegExp(r'^\d{3,4}$').hasMatch(value)) {
      return 'CVV must contain 3 or 4 digits';
    }

    return null;
  }

  bool get isCardValid {
    return validateName(cardNameController.text) == null &&
        validateCardNumber(cardNumberController.text) == null &&
        validateExpiry(expiryDateController.text) == null &&
        validateCvv(cvvController.text) == null;
  }

  void addNewCard() {
    if (!(formKey.currentState?.validate() ?? false)) {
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

/// Displays the first six digits as bullets in the input field.
/// The actual text remains unchanged in the controller.
class CardNumberTextController extends TextEditingController {
  @override
  TextSpan buildTextSpan({
    required BuildContext context,
    TextStyle? style,
    required bool withComposing,
  }) {
    final digits = text.replaceAll(RegExp(r'\D'), '');
    final buffer = StringBuffer();

    for (int i = 0; i < digits.length; i++) {
      if (i > 0 && i % 4 == 0) {
        buffer.write(' ');
      }

      buffer.write(i < 6 ? '*' : digits[i]);
    }

    return TextSpan(
      style: style,
      text: buffer.toString(),
    );
  }
}

/// Formats the card number into groups of four digits.
class CardNumberFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final digits = newValue.text.replaceAll(RegExp(r'\D'), '');

    if (digits.length > 16) {
      return oldValue;
    }

    final buffer = StringBuffer();

    for (int i = 0; i < digits.length; i++) {
      if (i > 0 && i % 4 == 0) {
        buffer.write(' ');
      }

      buffer.write(digits[i]);
    }

    final formatted = buffer.toString();

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(
        offset: formatted.length,
      ),
      composing: TextRange.empty,
    );
  }
}

/// Formats expiry date as MM/YY.
class ExpiryDateFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final digits = newValue.text.replaceAll(RegExp(r'\D'), '');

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
      composing: TextRange.empty,
    );
  }
}
