import 'package:flutter/material.dart';

import '../../widgets/app_bar.dart';

class Settings extends StatefulWidget {
  const Settings({Key? key}) : super(key: key);

  @override
  _SettingsState createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBarNew(showBackButton: true, ),);
  }
}
