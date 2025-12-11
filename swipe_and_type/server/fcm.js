const admin = require('firebase-admin');
//const serviceAccount = require('./path/to/serviceAccountKey.json');
//const serviceAccount = require('./firebase-adminSDK.json');

// admin.initializeApp({
//   credential: admin.credential.applicationDefault(),
// });

const db = admin.firestore();

const sendNotification = (token, title, body) => {
  const message = {
    notification: {
      title: title,
      body: body
    },
    token: token
  };

  admin.messaging().send(message)
    .then((response) => {
      console.log('Successfully sent message:', response);
    })
    .catch((error) => {
      console.log('Error sending message:', error);
    });
};

const onUserLike = async (likingUserId, likedUserId) => {
  try {
    const userDoc = await db.collection('users').doc(likedUserId).get();
    const likedUserToken = userDoc.data().deviceToken;

    if (likedUserToken) {
      const title = 'New Like!';
      const body = 'Someone just liked you!';
      sendNotification(likedUserToken, title, body);
    } else {
      console.log('No FCM token found for the liked user');
    }
  } catch (error) {
    console.error('Error fetching liked user data:', error);
  }
};

module.exports = { onUserLike };

