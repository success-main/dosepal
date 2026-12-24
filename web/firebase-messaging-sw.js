// DosePal Web FCM Service Worker (privacy-safe background notifications).
// Respects browser permission grants and never exposes medication details on
// lock screens when payloads omit them.
importScripts("https://www.gstatic.com/firebasejs/11.0.0/firebase-app-compat.js");
importScripts("https://www.gstatic.com/firebasejs/11.0.0/firebase-messaging-compat.js");

firebase.initializeApp({
  apiKey: "AIzaSyBTqTYBe4cESppXdfr1m4KqgAPEsD5ytL4",
  authDomain: "dosepal-d7821.firebaseapp.com",
  databaseURL: "https://dosepal-d7821-default-rtdb.firebaseio.com",
  projectId: "dosepal-d7821",
  storageBucket: "dosepal-d7821.firebasestorage.app",
  messagingSenderId: "709104818064",
  appId: "1:709104818064:web:61094de379be7907e90515",
  measurementId: "G-T870BY785V",
});

const messaging = firebase.messaging();

messaging.onBackgroundMessage((payload) => {
  const title = payload?.notification?.title || "DosePal Medication Reminder";
  const body =
    payload?.notification?.body ||
    "Open DosePal to review your scheduled medication instructions.";
  const route = payload?.data?.route || "/";

  return self.registration.showNotification(title, {
    body,
    icon: "/icons/Icon-192.png",
    badge: "/icons/Icon-192.png",
    tag: payload?.data?.reminderId || "dosepal-reminder",
    requireInteraction: true,
    vibrate: [500, 300, 500, 300, 500],
    data: { route },
    actions: [
      { action: "answer", title: "Answer Call" },
      { action: "open", title: "Open DosePal" },
    ],
  });
});

self.addEventListener("notificationclick", (event) => {
  event.notification.close();
  const baseRoute = event.notification?.data?.route || "/";
  const targetRoute =
    event.action === "answer" && baseRoute.startsWith("/voice-call/")
      ? `${baseRoute}?action=answer`
      : baseRoute;
  event.waitUntil(
    clients.matchAll({ type: "window", includeUncontrolled: true }).then((list) => {
      for (const client of list) {
        if ("focus" in client) {
          client.focus();
          client.navigate(`/#${targetRoute}`);
          return;
        }
      }
      if (clients.openWindow) {
        return clients.openWindow(`/#${targetRoute}`);
      }
      return undefined;
    })
  );
});
