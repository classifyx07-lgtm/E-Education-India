import '../common/prefmanager.dart';

class UrlFactory {
  String token = "";

  static final String URL_DEV =
      // 'https://appedu.rainboweduzone.com/'; // Development
  "https://api.eeducationindia.in/";

  static final String URL_PROD = "https://api.eeducationindia.in/";
      // 'https://appedu.rainboweduzone.com/'; // Live
  static final String API_VERSION = "api/v1/";
  static final bool MODE_DEVELOPMENT = false;

  static bool isModeDevelopment() {
    return MODE_DEVELOPMENT;
  }

  static String getBaseUrl() {
    if (isModeDevelopment()) {
      return URL_DEV;
    } else {
      return URL_PROD;
    }

    //return isModeDevelopment() ? URL_DEV : URL_PROD;
  }

  static String getBaseUrlWithApiVersioning() {
    return getBaseUrl() + (API_VERSION);
  }

  static final String kHeaderDevice = "deviceType";
  static final String kHeaderAccessToken = "SessionToken";
  static final String vHeaderDevice = "android";
  static final String kTimezone = "Timezone";
  static final String KDeviceToken = "deviceToken";

  static String generateUrl(String urlSuffix) {
    return getBaseUrl() + (urlSuffix);
  }

  static String generateUrlWithVersion(String urlSuffix) {
    return getBaseUrl() + (API_VERSION) + (urlSuffix);
  }

  static Map<String, String> getDefaultHeaders() {
    Map<String, String> defaultHeaders = {
      "Content-Type": "application/json",
      "Accept": "application/json",
      "Access-Control-Allow-Origin": "*",
    };
    return defaultHeaders;
  }

  static Future<Map<String, String>> getDefaultHeadersToken() async {
    var token = await getToken();
    if (token == null || token.isEmpty) {
      throw Exception('Rainbowtoken is missing or empty');
    }

    Map<String, String> defaultHeaders = {
      "Content-Type": "application/json",
      "Accept": "application/json",
      // "Access-Control-Allow-Origin": "*",
      "Authorization": "Bearer $token"//PrefManager.getStingValue("token").toString()
    };
    print(token);
    print(defaultHeaders);
    return defaultHeaders;
  }

  static Future<String> getToken() async {
    var token = "";
    await PrefManager.getUserDataLogin().then((value) => {
          token = value.token.toString(),
        });
    return token;
  }
}
