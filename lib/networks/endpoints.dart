// ignore_for_file: constant_identifier_names, unnecessary_string_interpolations



//const String url = "https://script.google.com/macros/s/AKfycbxQffGm_y2AUBjwY4-e51tKwb6eCC0RLPqLf5H42imkTo_eHFXN7juHx_00w6YL3zc6gw/exec";
const String url =
    "https://script.google.com/macros/s/AKfycbx4J3xBiTrpAk_dvIjetjL7yweuoaAw8-T-RuumzT_9CdoK4wChyqv5EDYky0lGkk6i/exec";

// ignore: unnecessary_brace_in_string_interps
//const String imageUrl = "https://admin.letme.no";
const String imageUrl =
    "https://script.google.com/macros/s/AKfycbxQffGm_y2AUBjwY4-e51tKwb6eCC0RLPqLf5H42imkTo_eHFXN7juHx_00w6YL3zc6gw/exec";
//String imageUrl = String.fromEnvironment("IMAGE_URL");

final class NetworkConstants {
  NetworkConstants._();
  static const ACCEPT = "Accept";
  static const APP_KEY = "App-Key";
  static const ACCEPT_LANGUAGE = "Accept-Language";
  static const ACCEPT_LANGUAGE_VALUE = "pt";
  static const APP_KEY_VALUE = String.fromEnvironment("APP_KEY_VALUE");
  static const ACCEPT_TYPE = "application/json";
  static const AUTHORIZATION = "Authorization";
  static const CONTENT_TYPE = "content-Type";
}

final class Endpoints {
  Endpoints._();

  // static String fetchProjects({String? sheet}) {
  //   final now = DateTime.now();
  //   final month = "${now.month}".padLeft(2, '0');
  //   final monthName = [
  //     'January', 'February', 'March', 'April', 'May', 'June',
  //     'July', 'August', 'September', 'October', 'November', 'December'
  //   ][now.month - 1];
  //   final formattedMonth = monthName[0].toUpperCase() + monthName.substring(1);
  //   return "?sheet=${sheet ?? formattedMonth}";
  // }
  static String fetchProjects() {
    return "";
  }

  static String addProject() => "";
  static String updateProject() => "";
  static String deleteProject() => "";
}
