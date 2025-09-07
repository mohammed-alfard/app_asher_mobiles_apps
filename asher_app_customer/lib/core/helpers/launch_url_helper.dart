import 'package:url_launcher/url_launcher_string.dart';

class LaunchUrlHelper {
static void launchURL(String url) async {
  if (await canLaunchUrlString(url)) {
    await launchUrlString(url);
  } else {
    throw 'Could not launch $url';
  }
}

static void launchMap(double lat, double lng) async {
  final url = 'https://www.google.com/maps?q=$lat,$lng';
  launchURL(url);
}

static void launchPhone(String phone) {
  launchURL('tel:$phone');
}

static Future<void> launchWhatsapp(String phoneNumber) async {
  final whatsappUrl = "whatsapp://send?phone=$phoneNumber";
  launchURL(whatsappUrl);
}

}