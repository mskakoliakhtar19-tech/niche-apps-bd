import 'package:flutter/material.dart';

enum UserRole { admin, merchant, rider, customer }

class AppModuleItem {
  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final List<UserRole> allowedRoles;

  const AppModuleItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.allowedRoles,
  });
}

class NicheModulesCatalog {
  static const List<AppModuleItem> bdLocations = [
    AppModuleItem(
      id: 'loc_dhaka',
      title: 'ঢাকা বিভাগ',
      subtitle: 'ঢাকা, গাজীপুর, নারায়ণগঞ্জ, সাভার ও আশপাশ',
      icon: Icons.location_city,
      allowedRoles: UserRole.values,
    ),
    AppModuleItem(
      id: 'loc_rangpur',
      title: 'রংপুর বিভাগ',
      subtitle: 'রংপুর, গাইবান্ধা, বগুড়া ও উত্তরবঙ্গ রুট',
      icon: Icons.map,
      allowedRoles: UserRole.values,
    ),
    AppModuleItem(
      id: 'loc_ctg',
      title: 'চট্টগ্রাম বিভাগ',
      subtitle: 'চট্টগ্রাম, কুমিল্লা, কক্সবাজার ও উপকূলীয় এলাকা',
      icon: Icons.explore,
      allowedRoles: UserRole.values,
    ),
  ];

  static const List<AppModuleItem> coreServices = [
    AppModuleItem(
      id: 'marketplace',
      title: 'মার্কেটপ্লেস ও বিজনেস ডিরেক্টরি',
      subtitle: 'ভেরিফায়েড লোকাল শপ, পণ্য ও অর্ডার ম্যানেজমেন্ট',
      icon: Icons.storefront,
      allowedRoles: [UserRole.customer, UserRole.merchant, UserRole.admin],
    ),
    AppModuleItem(
      id: 'delivery',
      title: 'ডেলিভারি ও রাইডার ট্র্যাকিং',
      subtitle: 'লাইভ পার্সেল/অর্ডার ট্র্যাকিং ও রাইডার অ্যাসাইনমেন্ট',
      icon: Icons.delivery_dining,
      allowedRoles: [UserRole.customer, UserRole.rider, UserRole.admin],
    ),
    AppModuleItem(
      id: 'ticketing',
      title: 'টিকেটিং ও ভ্রমণ সেবা',
      subtitle: 'সহজ টিকিট বুকিং, সিট/রুট তথ্য ও কনফার্মেশন',
      icon: Icons.confirmation_number,
      allowedRoles: [UserRole.customer, UserRole.admin],
    ),
    AppModuleItem(
      id: 'payments',
      title: 'bKash / SSLCommerz / aamarPay',
      subtitle: 'সার্ভার-সাইড ভেরিফায়েড পেমেন্ট ও ট্রানজেকশন লগ',
      icon: Icons.verified_user,
      allowedRoles: [UserRole.customer, UserRole.merchant, UserRole.admin],
    ),
  ];

  static List<AppModuleItem> servicesForRole(UserRole role) {
    return coreServices.where((m) => m.allowedRoles.contains(role)).toList();
  }
}
