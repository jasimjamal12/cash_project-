import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  File? image;
  void pickimage()async{
    final pickfile = await ImagePicker().pickImage(source: ImageSource.camera);
    if(pickfile != null){
      setState(() {
        image = File(pickfile.path);
      });
    }

  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        color: Colors.red,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            image== null ? Text("no image"):
                Image.file(image!,height: 100,),
            SizedBox(height: 50,),
            ElevatedButton(onPressed: (pickimage),
                child: Text("pick Image")),
            ElevatedButton(onPressed: (pickimage),
                child: Text("camera Image")),

          ],


        ),

      ),
    );
  }
}
