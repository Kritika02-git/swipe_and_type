import 'package:geolocator/geolocator.dart';

class Distance {
  int distanceBetween(_latitudeForCalculation, _longitudeForCalculation,
      _currentPosition) {
    var _distanceInMeters =  Geolocator.distanceBetween(
      _latitudeForCalculation,
      _longitudeForCalculation,
      _currentPosition.latitude,
      _currentPosition.longitude,
    );
    return _distanceInMeters.toInt();
  }
}
