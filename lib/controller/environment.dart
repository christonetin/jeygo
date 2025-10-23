class EnvironmentConfig {
  static late String apiUrl;
  static late String imgUrl;

  static void init({required bool isEmulator, required bool isLocalNetwork}) {
    if (isEmulator) {
      // Android emulator
      apiUrl = 'http://10.0.2.2/product/start/jeygo/app_api/';
      imgUrl = 'http://10.0.2.2/product/start/jeygo/';
    } else if (isLocalNetwork) {
      // Physical device on local network
      apiUrl = 'http://127.0.0.1/product/start/jeygo/app_api/';
      imgUrl = 'http://127.0.0.1/product/start/jeygo/';
    } else {
      // Production / live
      apiUrl = 'https://carti.in/extapp/jeygo/app_api/';
      imgUrl = 'https://carti.in/extapp/jeygo/';
    }
  }
}
