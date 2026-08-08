// import 'package:flutter/material.dart';
// import 'package:sudais_frontend/models/chatList.dart';

// class ListTileScreen extends StatefulWidget {
//   const ListTileScreen({super.key});

//   @override
//   State<ListTileScreen> createState() => _ListTileScreenState();
// }

// class _ListTileScreenState extends State<ListTileScreen> {
//   List<ChatList> chatList = [
//     ChatList(name: "Sudais", message: 'Hello', date: '8/5/2026',),
//     ChatList(name: "Ali", message: 'Hello, How are you', date: '5/7/2026',),
//     ChatList(name: "Ahmed", message: 'How are you', date: '12/6/2026',),
//     ChatList(name: "Hamza", message: 'Where are you', date: '11/30/2026',),
//     ChatList(name: "Abdullah", message: ' Im Good', date: '8/15/2026',),
//     ChatList(name: "Tahir", message: 'Hello', date: '8/20/2026',),
//     ChatList(name: "Haris", message: 'Hi', date: '10/5/2026',),
//     ChatList(name: "Waseem", message: 'What?', date: '10/12/2026',),
//     ChatList(name: "Mohib", message: 'Hello', date: '12/15/2026',),
//     ChatList(name: "Babar", message: 'Hey', date: '6/21/2026',),
//   ];
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Chats"),
//         backgroundColor: Colors.green,
//         foregroundColor: Colors.white,
//       ),
//       body: ListView.builder(
//         itemCount: chatList.length,
//         itemBuilder: (BuildContext context, int index) {
//           return Card(
//             color: Colors.white70,
//             child: ListTile(
//               leading: Icon(Icons.person),
//               // CircleAvatar(
//               //   radius: 20,
//               //   backgroundImage: AssetImage("assets/images/first.jpg"),
//               // ),
//               title: Text(chatList[index].name.toString()),
//               subtitle: Text(chatList[index].message.toString()),
//               trailing: Row(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Text(chatList[index].date.toString()),
//                   Icon(Icons.arrow_forward_ios_outlined),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }


import 'package:flutter/material.dart';
import 'package:listvew_listvewbilder/models/chatlist.dart';

class ListTileScreen extends StatefulWidget {
  const ListTileScreen({super.key});

  @override
  State<ListTileScreen> createState() => _ListTileScreenState();
}

class _ListTileScreenState extends State<ListTileScreen> {

  List <Chatlist> chatList = [
    Chatlist(image: "assets/images/1.jpg", name: "Sudais", message: 'Hi', date: 'yesterday',),
    Chatlist(image: "assets/images/2.jpg", name: "Asad", message: 'facebook compony ma kam krta hu', date: '4/6/2026',),
    Chatlist(image: "assets/images/3.jpg", name: "Ahmed", message: 'Google', date: '12/7/2026',),
    Chatlist(image: "assets/images/4.jpg", name: "Sara", message: 'Insata pe follow kro', date: '8/24/2026',),
    Chatlist(image: "assets/images/5.jpg", name: "Awais", message: ' bhi kuch pes bejo na', date: '8/13/2026',),
    Chatlist(image: "assets/images/6.jpg", name: "Mamo", message: 'kor ta tle kna?', date: '7/20/2026',),
    Chatlist(image: "assets/images/7.jpg", name: "Haris", message: 'Hi', date: '10/9/2026',),
    Chatlist(image: "assets/images/8.jpg", name: "Waseem", message: 'What?', date: '10/12/2026',),
    Chatlist(image: "assets/images/9.jpg", name: "Mohib", message: 'Hello', date: '12/15/2026',),
    Chatlist(image: "assets/images/10.jpg", name: "Babar", message: 'Cricket ta ba raze?', date: '6/21/2026',),
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        
        title: Text("Whatsapp"),
        backgroundColor: const Color.fromARGB(255, 8, 16, 8),
        foregroundColor: Colors.white,

       actions: [
        

        Icon(Icons.camera_alt_outlined),

        Icon(Icons. more_vert_outlined),
       ],

    //    
    ),
      body: ListView.builder(
        itemCount: chatList.length,
        itemBuilder: (BuildContext context, int index) {
          return Card(
            color: Colors.white70,
            child: ListTile(
              leading: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    image: AssetImage(chatList[index].image),
                    fit: BoxFit.cover,
                  ),
                ),),
                
               
              title: Text(chatList[index].name,style: TextStyle(fontWeight: FontWeight.w700,fontSize: 16, color: const Color.fromARGB(255, 10, 10, 10)),  ),
              subtitle: Text(chatList[index].message),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(chatList[index].date, ),
                  Icon(Icons.arrow_forward_ios_outlined),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
