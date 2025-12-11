class RegexValidator{
  RegexValidator._();

  static bool isPasswordValid(String input) {
    const pattern =
        r'^(?=.*[A-Z])(?=.*[a-z])(?=.*\d)(?=.*[!@#$%^&*()\-_=+{};:,<.>])[a-zA-Z\d!@#$%^&*()\-_=+{};:,<.>]+$';
    final regex = RegExp(pattern);
    return regex.hasMatch(input);
  }

  static bool isEmail(String input) {
    const pattern = r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
    final regex = RegExp(pattern);
    return regex.hasMatch(input);
  }

}