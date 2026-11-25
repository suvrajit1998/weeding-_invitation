import 'package:flutter/material.dart';

import 'config/invite_config.dart';
import 'pages/invite_page.dart';
import 'theme/palette.dart';

void main() => runApp(const InviteApp());

class InviteApp extends StatelessWidget {
  const InviteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: InviteConfig.title,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: kRed),
      ),
      home: const InvitePage(),
    );
  }
}
