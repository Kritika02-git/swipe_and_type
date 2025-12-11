exports.haversineDistance = (coords1, coords2) => {
    // const dLat = (coordinate2.lat - coordinate1.lat) * Math.PI / 180.0;
    // const dLon = (coordinate2.lon - coordinate1.lon) * Math.PI / 180.0;
    
    // // convert to radians
    // const lat1 = coordinate1.lat * Math.PI / 180.0;
    // const lat2 = coordinate2.lat * Math.PI / 180.0;
     
    // // apply formula
    // const a = Math.pow(Math.sin(dLat / 2), 2) + 
    //           Math.pow(Math.sin(dLon / 2), 2) * 
    //           Math.cos(lat1) * 
    //           Math.cos(lat2);
    // const rad = 6371;
    // const c = 2 * Math.asin(Math.sqrt(a));
    // const distance = rad * c;
    // return distance;
    const toRadians = degrees => degrees * Math.PI / 180;
  const R = 6371; // Radius of the Earth in kilometers
  const dLat = toRadians(coords2.latitude - coords1.latitude);
  const dLon = toRadians(coords2.longitude - coords1.longitude);
  const lat1 = toRadians(coords1.latitude);
  const lat2 = toRadians(coords2.latitude);

  const a = Math.sin(dLat / 2) * Math.sin(dLat / 2) +
    Math.sin(dLon / 2) * Math.sin(dLon / 2) * Math.cos(lat1) * Math.cos(lat2);
  const c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a));
  const distance = R * c;
  return distance;
}