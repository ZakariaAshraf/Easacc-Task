import 'package:easacc_flutter_task/core/config/screen_util.dart';
import 'package:easacc_flutter_task/widgets/primary_button.dart';
import 'package:easacc_flutter_task/widgets/web_view_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bluetooth_printer/flutter_bluetooth_printer.dart';
import 'package:flutter_bluetooth_printer/flutter_bluetooth_printer_library.dart';

class SettingPage extends StatefulWidget {
  const SettingPage({super.key});

  @override
  State<SettingPage> createState() => _SettingPageState();
}

class _SettingPageState extends State<SettingPage> {
  ReceiptController? controller;
  @override
  Widget build(BuildContext context) {
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();
    final TextEditingController urlController = TextEditingController();
    return Scaffold(
      appBar: AppBar(),
      body: Form(
        key: formKey,
        child: Column(
          children: [
            TextFormField(
              style: const TextStyle(color: Colors.black),
              controller: urlController,
              decoration: InputDecoration(
                filled: true,
                hintText: "https://example.com/",
                hintStyle: const TextStyle(color: Colors.grey),
                floatingLabelBehavior: FloatingLabelBehavior.never,
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.black.withOpacity(0.2)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.black.withOpacity(0.4)),
                ),
              ),
              validator: (val) {
                if (val == null || val.isEmpty) {
                  return 'Please fill this';
                }
                const pattern = r'^https://.+';
                final regExp = RegExp(pattern);

                if (!regExp.hasMatch(val)) {
                  return 'URL must start with https://';
                }
                return null;
              },
            ),
            SizedBox(height: 30.h(context)),
            PrimaryButton(
              title: "Enter web view",
              onTap: () {
                if (formKey.currentState!.validate()) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          WebViewContainer(linkText: urlController.text),
                    ),
                  );
                }
              },
            ),
            SizedBox(height: 30.h(context)),
            PrimaryButton(
              color: Colors.black54,
              title: "scan me bluetooth devices",
              onTap: () async{
                final device = await FlutterBluetoothPrinter.selectDevice(context);
                if (device != null){
                  controller?.print(address: device.address);
                  ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Selected: ${device.name}"))
                  );
                }
              },
            ),

          ],
        ),
      ),
    );
  }

}
