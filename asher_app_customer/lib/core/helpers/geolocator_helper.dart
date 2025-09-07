import 'package:geolocator/geolocator.dart';
import 'package:asher_app_customer/core/failures/failures.dart';
import 'package:asher_app_customer/generated/l10n.dart';

class GeolocatorHelper {
  static Future<Object?> detectLocation() async {
    try {
      bool isServiceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!isServiceEnabled) {
        return Failure(
          message: S.current.the_service_is_not_available_on_your_device,
        );
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          return Failure(
            message: S.current.please_activate_the_location_feature,
          );
        }
      }

      if (permission == LocationPermission.deniedForever) {
        return Failure(message: S.current.please_activate_the_location_feature);
      }

      return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
    } catch (e) {
      return Failure(message: e.toString());
    }
  }

  // static Future<void> checkLocationPermission() async {
  //   try {
  //     bool isServiceEnabled = await Geolocator.isLocationServiceEnabled();
  //     if (!isServiceEnabled) {
  //       customSnackBar(
  //         Constants.navigateKey.currentState!.context,
  //         S.current.please_activate_the_location_feature,
  //         color: Colors.red,
  //       );
  //     }
  //     LocationPermission permission = await Geolocator.checkPermission();
  //     if (permission == LocationPermission.denied) {
  //       permission = await Geolocator.requestPermission();
  //       if (permission == LocationPermission.denied) {
  //         customSnackBar(
  //           Constants.navigateKey.currentState!.context,
  //           S.current.please_activate_the_location_feature,
  //           color: Colors.red,
  //         );
  //       }
  //     }
  //   } catch (e) {
  //     // Handle the error
  //   }
  // }
}
