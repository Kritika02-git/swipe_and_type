var admin = require("firebase-admin");

var serviceAccount = require("../swipe_type.json");

admin.initializeApp({
  credential: admin.credential.cert(serviceAccount)
});

const db = admin.firestore();
module.exports = {admin, db};