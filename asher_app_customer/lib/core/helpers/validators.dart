
import 'package:asher_app_customer/generated/l10n.dart';

class Validators {
  static String? emailValidator(String? value) {
    String pattern =
        r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+";
    RegExp regex = RegExp(pattern);
    if (value!.isEmpty) {
      return S.current.this_field_can_not_be_empty;
    } else if (!regex.hasMatch(value)) {
      return S.current.email_is_not_valid;
    }
    return null;
  }
static String? otpValidator(String? value)
{
   if (value == null || value.isEmpty) {
      return "الرجاء إدخال رمز التحقق";
    }
    if (!RegExp(r'^\d{6}$').hasMatch(value)) {
      return "يجب أن يتكون رمز التحقق من 6 أرقام";
    }
    return null;
}
  static String? passwordValidator(String? value) {
    if (value!.isEmpty) {
      return S.current.this_field_can_not_be_empty;
    } else if (value.length < 8) {
      return S.current.password_must_be_at_least_8_characters;
    }
    return null;
  }

  static String? confirmePasswordValidator(
    String? value,
    String? confirmevalue,
  ) {
    if ((value ?? '').trim().isEmpty || (confirmevalue ?? '').trim().isEmpty) {
      return S.current.this_field_can_not_be_empty;
    }
    if (value!.length < 8 || confirmevalue!.length < 8) {
      return S.current.password_must_be_at_least_8_characters;
    }
    if (value != confirmevalue) {
      return S.current.the_two_passwords_do_not_match;
    }
    return null;
  }

  static String? numberValidator(String? value) {
    if ((value?.trim().isEmpty ?? true) &&
        (int.tryParse(value ?? '') == null)) {
      return S.current.invalid_number;
    }
    return null;
  }

  static String? cantBeNullNumber(int? value) {
    if (value == null || value == 0) {
      return S.current.this_field_can_not_be_empty;
    }
    return null;
  }

  static String? numberOfUintValidator(String? value) {
    // Check if the value is null, empty, or not a valid integer
    if (value == null || value.trim().isEmpty) {
      return S
          .current
          .this_field_can_not_be_empty; // Change this message if needed
    }

    // Try to parse the value as an integer
    int? parsedValue = int.tryParse(value);

    // If it's not a valid integer, return an error message
    if (parsedValue == null) {
      return S.current.invalid_number; // Change this message if needed
    }

    // Check if the number is less than 2
    if (parsedValue < 2) {
      return S
          .current
          .the_count_must_be_greater_than_or_equal_to_2; // Customize this message
    }

    // If all checks pass, return null (no error)
    return null;
  }

  /// Validates the phone number based on the selected country's regex pattern.
  static String? phoneValidator(
    String? value,
    String? regexPattern, // Pass the regex pattern from the selected country
  ) {
    if (value == null || value.isEmpty) {
      return S.current.this_field_can_not_be_empty;
    }

    // Remove any non-digit characters (e.g., spaces, dashes)
    String cleanedValue = value.replaceAll(RegExp(r'[^0-9]'), '');

    // Use the regex pattern to validate the phone number
    if (regexPattern != null) {
      RegExp regex = RegExp(regexPattern);
      if (!regex.hasMatch(cleanedValue)) {
        return S.current.invalid_number;
      }
    } else {
      // Default validation if no regex pattern is provided
      if (cleanedValue.length < 9) {
        return S.current.phone_number_must_be_at_least_10_numbers;
      }
    }

    return null; // Validation passed
  }

  static String? cantBeEmpty(String? value) {
    if (value!.isEmpty) {
      return S.current.this_field_can_not_be_empty;
    }
    return null;
  }

  static String? dropDownRequiredValidator(String? value) {
    if (value == null || value.isEmpty) {
      return S
          .current
          .must_choose; // Or use a more specific message if you have one
    }
    return null;
  }



  static String? letNull(String? value) {
    return null;
  }

  static String? validateCheckbox(bool? value) {
    if (value == null || !value) {
      return S.current.you_must_agree_to_the_terms_and_conditions;
    }
    return null; // Valid if checked
  }

  static String? dropDownValidate(String? value) {
    if (value == null || value.isEmpty) {
      return S.current.this_field_can_not_be_empty;
    }
    return null;
  }

  // static String? validatePhoto(PhotoPathsAndNameEntity? photos) {
  //   if (photos == null || photos.path.isEmpty) {
  //     return S
  //         .current
  //         .this_field_can_not_be_empty; // Replace with your localized error message
  //   }
  //   return null;
  // }


  // static String? validateOperationType(OptionsEntity? value) {
  //   if (value == null || value.title.isEmpty) {
  //     return S.current
  //         .Please_select_an_operation_type; // Error message if no selection
  //   }
  //   return null;
  // }

  // static String? validateMultiplechoice(OptionsEntity? value) {
  //   if (value == null || value.title.isEmpty) {
  //     return S.current.must_choose; // Error message if no selection
  //   }
  //   return null;
  // }

  // static String? validateRouterschoice(RouterTypeModel? value) {
  //   if (value == null || value.title.isEmpty) {
  //     return S.current.must_choose; // Error message if no selection
  //   }
  //   return null;
  // }

}
