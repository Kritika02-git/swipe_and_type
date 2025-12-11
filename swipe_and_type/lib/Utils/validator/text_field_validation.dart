import 'package:flutter/cupertino.dart';
import 'package:swipe_and_type/Utils/validator/regexValidator.dart';

import '../constants/strings.dart';

enum ValidationFor{
mobileNumber,
  email,
  password,
  username,
  bio,
  edu
}

String? validator(String data, ValidationFor validationFor, {BuildContext? context}){
  switch(validationFor) {
    case ValidationFor.mobileNumber:
      if(data.isEmpty){
        return '';
      }
      return null;
    case ValidationFor.email:
      if (data.isEmpty) {
        return '';
      } else if (data.length > 254) {
        return '\u26A0 Email should be 254 characters';
      } else if (!RegexValidator.isEmail(data)) {
        return "\u26A0 Please enter valid email";
      } else {
        return null;
      }
    case ValidationFor.password:
      if (data.isEmpty) {
        return '';
      }
      if (!(data.length >= 6 && data.length <= 20)) {
        return "\u26A0 Password should be between 6-20 characters";
      }
      if (!RegexValidator.isPasswordValid(data)) {
        return "\u26A0 Password must be any combo of letters(include both upper case and lower case character), numbers & symbols (ASCII-standard only)";
      }
      return null;
    case ValidationFor.username:
      if(data.isEmpty){
        return '';
      }
      return null;
    case ValidationFor.bio:
      if(data.isEmpty){
        return '';
      }
      return null;
    case ValidationFor.edu:
      if(data.isEmpty){
        return '';
      }
      return null;
  }
}