sealed class AppUrl {
  static final String baseUrl =
      "https://5e66-122-176-134-248.ngrok-free.app";

  static final String getCloseUsers =
      "${baseUrl}/users/sending_locations";
  static final String sendNotification =
      "${baseUrl}/users/sending_notifications";
  static final String getUserCountMatched =
      "${baseUrl}/users/chat_data";
}
