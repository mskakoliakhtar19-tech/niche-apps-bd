# NICHE APPS (Bangladesh)

**সবার আগে বাংলাদেশ — বাংলাদেশের সব প্রয়োজন, এখন এক অ্যাপেই।**

Flutter এবং Firebase দিয়ে তৈরি একটি মডুলার Super App কাঠামো, যেখানে Marketplace, Delivery, Ticketing এবং bKash / SSLCommerz / aamarPay পেমেন্ট ভেরিফিকেশন অন্তর্ভুক্ত রয়েছে।

## Repository Structure
- `lib/main.dart` — অ্যাপ এন্ট্রি ও হোম স্ক্রিন
- `lib/app_modules.dart` — রোল, বিভাগ/এলাকা এবং সার্ভিস মডিউল ক্যাটালগ
- `lib/niche_app_logo.dart` — ব্র্যান্ড লোগো উইজেট
- `lib/firebase_options.dart` — Firebase প্ল্যাটফর্ম কনফিগারেশন
- `lib/auth_service.dart` ও `lib/auth_sheet.dart` — অথেনটিকেশন ও রোল ম্যানেজমেন্ট
- `lib/order_service.dart` ও `lib/orders_sheet.dart` — অর্ডার তৈরি ও লাইভ স্ট্যাটাস
- `lib/payment_service.dart` ও `lib/payment_sheet.dart` — পেমেন্ট ভেরিফিকেশন কল ও চেকআউট শিট
- `lib/role_dashboard.dart` — রোল ও লোকেশন ব্যানার
- `lib/service_detail_sheet.dart` — সার্ভিস বিস্তারিত বটম শিট
- `lib/audit_logs_sheet.dart` — পেমেন্ট ও সিকিউরিটি অডিট লগ ভিউয়ার
- `functions/index.js` ও `functions/package.json` — Cloud Functions (`verifyPaymentAndUpdateOrder`)
- `firestore.rules` ও `firebase.json` — Firestore সিকিউরিটি রুলস
