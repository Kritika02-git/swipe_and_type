/*import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:permission_handler/permission_handler.dart';
//import 'package:location/location.dart' as location_package;

enum AppPermissions {
  granted,
  denied,
  restricted,
  permanentlyDenied,
}

class AppPermissionProvider with ChangeNotifier {

  PermissionStatus _locationStatus = PermissionStatus.denied;

  FirebaseFunctions functions = FirebaseFunctions.instance;

  LatLng? _locationCenter;

  //final location_package.Location _location = location_package.Location();

 // location_package.LocationData? _locationData;

  get location => _location;
  get locationStatus => _locationStatus;
  get locationCenter => _locationCenter as LatLng;

  Future<PermissionStatus> getLocationStatus() async {

    final status = await Permission.location.request();

    _locationStatus = status;
    print(_locationStatus);
    notifyListeners();
    return status;
  }
}*/
