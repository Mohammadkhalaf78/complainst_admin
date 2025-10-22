import 'package:complainst_admin/home_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://tnonksdftspnuuqaiowx.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InRub25rc2RmdHNwbnV1cWFpb3d4Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjA0NzM1MTIsImV4cCI6MjA3NjA0OTUxMn0.tQxzmnMUwm-0xFv-Z_n0yapsdpilJlx1dby9eN9vOIg',
  );

  runApp(const MyApp());
}
final cloud= Supabase.instance.client;


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(home: HomePage());
  }
}
