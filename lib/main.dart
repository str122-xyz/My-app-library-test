import 'package:flutter/material.dart';
import 'package:my_button_tombol_lib/my_button_tombol_lib.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My app test library',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
        useMaterial3: true,
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Demo my button tombol'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // CustomText dari library
            const CustomText(
              text: 'Hello World from dari Library!',
              fontSize: 24,
              color: Colors.black87,
              fontWeight: FontWeight.bold,
            ),
            const SizedBox(height: 32),

            CustomButton(
              label: 'Tombol Default',
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Tombol Default ditekan!')),
                );
              },
            ),
            const SizedBox(height: 16),

            CustomButton(
              label: 'Tombol Hijau',
              color: Colors.green,
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Tombol Hijau ditekan!')),
                );
              },
            ),
            const SizedBox(height: 16),

            CustomButton(
              label: 'Tombol Merah',
              color: Colors.red,
              borderRadius: const BorderRadius.all(Radius.circular(24)),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Tombol Merah ditekan!')),
                );
              },
            ),

            const SizedBox(height: 32),

            const CustomText(
              text: 'Daftar Fitur:',
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
            const SizedBox(height: 12),

            const CustomCard(
              title: 'Flutter Package',
              content: 'Library internal tanpa pub.dev',
              icon: Icons.inventory_2_outlined,
            ),
            const SizedBox(height: 8),

            const CustomCard(
              title: 'Git Versioning',
              content: 'Distribusi via GitHub dengan semantic version',
              icon: Icons.tag,
              cardColor: Color(0xFFE8F5E9),
            ),
            const SizedBox(height: 8),

            const CustomCard(
              title: 'Reusable Widgets',
              content: 'CustomButton, CustomText, CustomCard',
              icon: Icons.widgets_outlined,
              cardColor: Color(0xFFE3F2FD),
            ),
          ],
        ),
      ),
    );
  }
}
