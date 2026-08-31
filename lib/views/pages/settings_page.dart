// SettingsPage
import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key, required this.title});

  final String title;

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  TextEditingController controller = TextEditingController();
  bool? isFirstChecked = false;
  bool? isSecondChecked = false;
  bool isSwitched = false;
  double sliderValue = 0.0;
  String? menuItem = 'e1';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)), // AprBar
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      duration: Duration(seconds: 3),
                      content: Text('Snackbar'),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                },
                child: Text('open Snackbar'),
              ),
              DropdownButton(
                value: menuItem,
                items: [
                  DropdownMenuItem(value: 'e1', child: Text('Element 1')),
                  DropdownMenuItem(value: 'e2', child: Text('Element 2')),
                  DropdownMenuItem(value: 'e3', child: Text('Element 3')),
                ], //items
                onChanged: (String? value) {
                  setState(() {
                    menuItem = value;
                  });
                },
              ), // DropdownButton
              TextField(
                controller: controller,
                decoration: InputDecoration(border: OutlineInputBorder()),
                onEditingComplete: () {
                  setState(() {});
                },
              ), // TextField
              Text(controller.text),
              Checkbox.adaptive(
                tristate: true,
                value: isFirstChecked,
                onChanged: (bool? value) {
                  setState(() {
                    isFirstChecked = value;
                  });
                },
              ), //Checkbox
              CheckboxListTile.adaptive(
                tristate: true,
                title: Text('Click me'),
                value: isSecondChecked,
                onChanged: (bool? value) {
                  setState(() {
                    isSecondChecked = value;
                  });
                },
              ), // CheckboxListTile
              Switch.adaptive(
                value: isSwitched,
                onChanged: (value) {
                  setState(() {
                    isSwitched = value;
                  });
                },
              ), //Switch
              SwitchListTile.adaptive(
                title: Text('Switch me'),
                value: isSwitched,
                onChanged: (bool value) {
                  setState(() {
                    isSwitched = value;
                  });
                },
              ), //SwitchListTile
              Slider.adaptive(
                max: 10.0,
                divisions: 10,
                value: sliderValue,
                onChanged: (double value) {
                  setState(() {
                    sliderValue = value;
                  });
                },
              ), //Slider
              InkWell(
                onTap: () {
                  print('Image Selected!');
                },
                child: Container(
                  height: 50,
                  width: double.infinity,
                  color: Colors.white,
                ),
              ), //InkWell

              FilledButton(onPressed: () {}, child: Text('Click me!')),
              TextButton(onPressed: () {}, child: Text('Click me!')),
              OutlinedButton(onPressed: () {}, child: Text('Click me!')),
              CloseButton(),
              BackButton(),
            ],
          ),
        ), //Padding
      ), //SingChildScrollView,
    ); //Scaffold
  }
}
