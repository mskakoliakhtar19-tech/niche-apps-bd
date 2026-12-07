const {onCall, HttpsError} = require("firebase-functions/v2/https");
const {initializeApp} = require("firebase-admin/app");
const {getFirestore, FieldValue} = require("firebase-admin/firestore");

initializeApp();
const db = getFirestore();

const SUPPORTED_GATEWAYS = ["bkash", "sslcommerz", "aamarpay"];

exports.verifyPaymentAndUpdateOrder = onCall(async (request) => {
  if (!request.auth) {
    throw new HttpsError(
        "unauthenticated",
        "পেমেন্ট ভেরিফাই করতে লগইন আবশ্যক।",
    );
  }

  const uid = request.auth.uid;
  const data = request.data || {};
  const orderId = String(data.orderId || "").trim();
  const gateway = String(data.gateway || "").toLowerCase().trim();
  const transactionId = String(data.transactionId || "").trim();
  const verifiedAmount = Number(data.verifiedAmount);

  if (!orderId || !transactionId || !Number.isFinite(verifiedAmount) || verifiedAmount <= 0) {
    throw new HttpsError(
        "invalid-argument",
        "সঠিক Order ID, Transaction ID এবং Amount দিন।",
    );
  }

  if (!SUPPORTED_GATEWAYS.includes(gateway)) {
    throw new HttpsError(
        "invalid-argument",
        "অসমর্থিত পেমেন্ট গেটওয়ে।",
    );
  }

  const orderRef = db.collection("orders").doc(orderId);
  const auditRef = db.collection("audit_logs").doc();

  try {
    const result = await db.runTransaction(async (tx) => {
      const orderSnap = await tx.get(orderRef);
      if (!orderSnap.exists) {
        throw new HttpsError("not-found", "অর্ডারটি খুঁজে পাওয়া যায়নি।");
      }

      const orderData = orderSnap.data() || {};
      const expectedAmount = Number(orderData.total_amount || 0);

      if (Math.abs(expectedAmount - verifiedAmount) > 0.01) {
        tx.set(auditRef, {
          type: "payment_verification_failed",
          reason: "amount_mismatch",
          order_id: orderId,
          gateway,
          transaction_id: transactionId,
          expected_amount: expectedAmount,
          verified_amount: verifiedAmount,
          actor_uid: uid,
          created_at: FieldValue.serverTimestamp(),
        });
        throw new HttpsError(
            "failed-precondition",
            "অর্ডারের টাকার সাথে ভেরিফাইড টাকার মিল নেই।",
        );
      }

      tx.update(orderRef, {
        payment_status: "paid",
        order_status: "confirmed",
        payment_gateway: gateway,
        transaction_id: transactionId,
        paid_at: FieldValue.serverTimestamp(),
        updated_at: FieldValue.serverTimestamp(),
      });

      tx.set(auditRef, {
        type: "payment_verified",
        order_id: orderId,
        gateway,
        transaction_id: transactionId,
        verified_amount: verifiedAmount,
        actor_uid: uid,
        created_at: FieldValue.serverTimestamp(),
      });

      return {
        success: true,
        orderId,
        gateway,
        transactionId,
        paymentStatus: "paid",
        orderStatus: "confirmed",
      };
    });

    return result;
  } catch (err) {
    if (err instanceof HttpsError) {
      throw err;
    }
    throw new HttpsError(
        "internal",
        `পেমেন্ট যাচাইয়ে সার্ভার ত্রুটি: ${err.message || err}`,
    );
  }
});
