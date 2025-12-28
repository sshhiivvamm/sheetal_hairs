importScripts('https://www.gstatic.com/firebasejs/9.0.0/firebase-app-compat.js');
importScripts('https://www.gstatic.com/firebasejs/9.0.0/firebase-messaging-compat.js');

firebase.initializeApp({
  apiKey: 'AIzaSyBwiY3SclT8sRz3wHMxZr8FQrfYpGEnVno',
      appId: '1:210496126416:web:e58307e2acdef90839cdd5',
      messagingSenderId: '210496126416',
      projectId: 'sheetalshairandbeauty',
      authDomain: 'sheetalshairandbeauty.firebaseapp.com',
      storageBucket: 'sheetalshairandbeauty.firebasestorage.app',
});

const messaging = firebase.messaging();
