import 'package:flutter/material.dart';
import 'niche_app_logo.dart';
import 'app_modules.dart';

void main() {
  runApp(const NicheApps());
}

class NicheApps extends StatelessWidget {
  const NicheApps({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'NICHE APPS',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF006A4E)),
        useMaterial3: true,
      ),
      home: const NicheHomeScreen(),
    );
  }
}

class NicheHomeScreen extends StatefulWidget {
  const NicheHomeScreen({super.key});

  @override
  State<NicheHomeScreen> createState() => _NicheHomeScreenState();
}

class _NicheHomeScreenState extends State<NicheHomeScreen> {
  UserRole selectedRole = UserRole.customer;
  AppModuleItem selectedLocation = NicheModulesCatalog.bdLocations.first;

  @override
  Widget build(BuildContext context) {
    final services = NicheModulesCatalog.servicesForRole(selectedRole);

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const NicheAppLogo(size: 32),
            const SizedBox(width: 10),
            const Text('NICHE APPS'),
          ],
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'বাংলাদেশের সব প্রয়োজন, এখন এক অ্যাপেই।',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 14),
          DropdownButtonFormField<AppModuleItem>(
            value: selectedLocation,
            decoration: const InputDecoration(
              labelText: 'এলাকা / বিভাগ নির্বাচন করুন',
              border: OutlineInputBorder(),
            ),
            items: NicheModulesCatalog.bdLocations
                .map((loc) => DropdownMenuItem(
                      value: loc,
                      child: Text(loc.title),
                    ))
                .toList(),
            onChanged: (val) {
              if (val != null) setState(() => selectedLocation = val);
            },
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            children: UserRole.values.map((role) {
              return ChoiceChip(
                label: Text(role.name.toUpperCase()),
                selected: selectedRole == role,
                onSelected: (_) => setState(() => selectedRole = role),
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
          ...services.map((item) => Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  leading: Icon(item.icon, color: const Color(0xFF006A4E)),
                  title: Text(item.title),
                  subtitle: Text(item.subtitle),
                ),
              )),
        ],
      ),
    );
  }
}
