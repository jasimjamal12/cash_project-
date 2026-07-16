// import 'package:flutter/material.dart';
//
// class homescreen extends StatefulWidget {
//   const homescreen({super.key});
//
//   @override
//   State<homescreen> createState() => _homescreenState();
// }
//
// class _homescreenState extends State<homescreen> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.blue.shade200,
//       appBar: AppBar(
//
//       ),
//       drawer: Drawer(
//         child: ListView(
//           padding:  EdgeInsets.zero,
//           children: [

//             DrawerHeader(
//                 decoration: BoxDecoration(color: Colors.blue),
//                 child: Column(children: [
//                   CircleAvatar(radius: 30 , child: Icon(Icons.person),),
//                   SizedBox(height:5 ,),
//                   Text("user name ",
//                       style:TextStyle(color:(Colors.blue)) ,

//
//             ],))
//
//
//
//           ],
//         ),
//       ),
//       body: Column(
//         children: [
//           InkWell(
//             onTap: () {
//               showDialog(
//                 context: context,
//                 builder: (context) {
//                   return AlertDialog(
//                     title: Text("Alert Dialog"),
//                     content: Text("this is alert dialog"),
//                     actions: [
//                       ElevatedButton(
//                         onPressed: () {
//                           Navigator.pop(context);
//                         },
//                         child: Text("No"),
//                       ),
//                       ElevatedButton(
//                         onPressed: () {
//                           Navigator.pop(context);
//                         },
//                         child: Text("Yes"),
//                       ),
//                     ],
//                   );
//                 },
//               );
//             },
//             child: Container(
//               width: double.infinity,
//               height: 50,
//               decoration: BoxDecoration(
//                 color: Color.fromARGB(255, 19, 7, 240),
//                 borderRadius: BorderRadius.circular(30),
//               ),
//               child: Center(
//                 child: Text(
//                   "Show",
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
