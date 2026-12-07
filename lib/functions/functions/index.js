const functions = require("firebase-functions");
const admin = require("firebase-admin");

admin.initializeApp();
const db = admin.firestore();

exports.verifyPaymentAndUpdateOrder = functions.https.onCall(async (data, context) => {
  if (!context.auth) {
    throw new functions.https.HttpsError("unauthenticated", "Login required.");
  }

  const { orderId, gateway, transactionId, verifiedAmount } = data;
  if (!orderId || !gateway || !transactionId) {
    throw new functions.https.HttpsError("invalid-argument", "Missing payment details.");
  }

  const orderRef = db.collection("orders").doc(orderId);
  const orderSnap = await orderRef.get();
  if (!orderSnap.exists) {
    throw new functions.https.HttpsError("not-found", "Order not found.");
  }

  const orderData = orderSnap.data();
  if (orderData.customer_uid !== context.auth.uid) {
    throw new functions.https.HttpsError("permission-denied", "Not your order.");
  }

  const validGateways = ["bkash", "sslcommerz", "aamarpay"];
  if (!validGateways.includes(gateway.toLowerCase()) || Number(verifiedAmount) !== Number(orderData.total_amount)) {
    await db.collection("audit_logs").add({
      type: "payment_verification_failed",
      order_id: orderId,
      gateway,
      transaction_id: transactionId,
      uid: context.auth.uid,
      created_at: admin.firestore.FieldValue.serverTimestamp(),
    });
    throw new functions.https.HttpsError("failed-precondition", "Payment verification failed.");
  }

  await orderRef.update({
    payment_status: "paid",
    payment_gateway: gateway.toLowerCase(),
    transaction_id: transactionId,
    order_status: "confirmed",
    paid_at: admin.firestore.FieldValue.serverTimestamp(),
  });

  await db.collection("audit_logs").add({
    type: "payment_verified",
    order_id: orderId,
    gateway: gateway.toLowerCase(),
    transaction_id: transactionId,
    amount: orderData.total_amount,
    uid: context.auth.uid,
    created_at: admin.firestore.FieldValue.serverTimestamp(),
  });

  return { success: true, orderId, status: "paid" };
});
