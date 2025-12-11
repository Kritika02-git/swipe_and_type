const firebase = require('firebase');

// Your web app's Firebase configuration
const firebaseConfig = {
  apiKey: "AIzaSyAvaxPuDPq0nrMKxxHainXeEw3YwCaXQ_E",
  authDomain: "swipeandtype.firebaseapp.com",
  projectId: "swipeandtype",
  storageBucket: "swipeandtype.appspot.com",
  messagingSenderId: "653029456103",
  appId: "1:653029456103:web:5f62c45a40e39ea3ab8a42"
};

firebase.initializeApp(firebaseConfig);
module.exports = {firebase};