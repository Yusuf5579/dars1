import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Class extends StatelessWidget {
  const Class({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.photo_camera_outlined),
        centerTitle: true,
        title:
       Container(
          margin: .only(right: 20),
          height: 32,
          width: 215,
          color: Colors.red,
          child:
           Image(image: AssetImage('assets/images/Instagram.png'),
           fit: .cover,),
        ),
        actionsPadding: .only(right: 60),
        actions: [
          Icon(Icons.live_tv_rounded),
          SizedBox(width: 20),
          Icon(Icons.send),
        ],
      ),
      body: Column(
        children: [
          Container(height: 0.1, width: 467, color: Colors.grey),
          Padding(padding: .only(top: 10,left: 20)),
          SingleChildScrollView(
            scrollDirection: .horizontal,
            child: Row(
              spacing: 20,
              children: [
                Column( children: [
            
                CircleAvatar(
                  radius: 32,
                  backgroundColor: const Color.fromARGB(255, 247, 75, 49),
                  backgroundImage: AssetImage('assets/images/rasm2.jpg'),
                ),
                 Text('Your story'),
                ]
                ),
                   Column( children: [
            
                CircleAvatar(
                  radius: 32,
                  backgroundColor: const Color.fromARGB(255, 247, 75, 49),
                  backgroundImage: AssetImage('assets/images/rasm.jpg'),
                ),
                 Text('Japan'),
                ]
                ),
                   Column( children: [
                 
                CircleAvatar(
                  radius: 32,
                  backgroundColor: const Color.fromARGB(255, 247, 75, 49),
                  backgroundImage: AssetImage('assets/images/Kakashi.jpg'),
                  
                ),
                 Text('Kakashi'),
                ]
                ),
                   Column( children: [
            
                CircleAvatar(
                  radius: 32,
                  backgroundColor: const Color.fromARGB(255, 247, 75, 49),
                  backgroundImage: AssetImage('assets/images/Obito.jpg'),
                ),
                 Text('Obito'),
                ]
                ),
                   Column( children: [
            
                CircleAvatar(
                  radius: 32,
                  backgroundColor: const Color.fromARGB(255, 247, 75, 49),
                  backgroundImage: AssetImage('assets/images/pain.jpg'),
                ),
                 Text('Pain'),
                ]
                ),
                   Column( children: [
            
                CircleAvatar(
                  radius: 32,
                  backgroundColor: const Color.fromARGB(255, 247, 75, 49),
                  backgroundImage: AssetImage('assets/images/rasm2.jpg'),
                ),
                 Text('Sasuke'),
                ]
                ),
                      Column( children: [
            
                CircleAvatar(
                  radius: 32,
                  backgroundColor: const Color.fromARGB(255, 247, 75, 49),
                  backgroundImage: AssetImage('assets/images/Itachi3.jpg'),
                ),
                 Text('Itachi'),
                ]
                ),
              ],
            ),
          ),
          Container(height: 0.1, width: 468, color: Colors.grey),
          Row(
            spacing: 10,
            children: [
              Padding(padding: .only(top: 65, left: 5)),

              SizedBox(
                height: 40,
                width: 40,
                child: CircleAvatar(
                  radius: 20,
                  backgroundColor: const Color.fromARGB(255, 247, 75, 49),
                  backgroundImage: AssetImage('assets/images/Kakashi.jpg'),
                ),
              ),
              Column(
                children: [
                  SizedBox(
                    height: 15,
                    width: 60,
                    child: Text(
                      'Kakashi',
                      style: TextStyle(fontSize: 10, fontWeight: .bold),
                    ),
                  ),
                  SizedBox(
                    height: 10,
                    width: 60,
                    child: Text(
                      'Anime, Konoha',
                      style: TextStyle(fontSize: 8, fontWeight: .bold),
                    ),
                  ),
                ],
              ),
              Padding(padding: .only(left: 270)),
              SizedBox(height: 40, width: 40, child: Icon(Icons.more_horiz)),
            ],
          ),

          Container(
            margin: .only(right: 40),
            width: 430,
            height: 330,
            color: Colors.green,
            child: Image(
              image: AssetImage('assets/images/City.jpg'),
              fit: BoxFit.cover,
            ),
          ),
          Row(
            spacing: 10,
            children: [
              Padding(padding: .only(top: 40, left: 10)),
              Icon(Icons.favorite_border, size: 30),
              Icon(Icons.mode_comment, size: 30),
              Icon(Icons.send, size: 30),
              Padding(padding: .only(left: 260)),
              Icon(Icons.bookmark_outline, size: 30),
            ],
          ),
          Row(
            spacing: 10,
            children: [
              Padding(padding: .only(left: 10)),
              SizedBox(
                child: CircleAvatar(
                  radius: 12,
                  backgroundImage: AssetImage('assets/images/pain.jpg'),
                ),
              ),
              SizedBox(
                child: Text(
                  'Liked by pain and 22,345 others',
                  style: TextStyle(fontSize: 14,fontWeight: .bold),
                  
                ),
              ),
            ],
          ),
          Row(
            spacing: 5,
            
            children:
             [Padding(padding: .only(left: 15)),
              Text('Kakashi',
              style: TextStyle(
                fontSize: 14,
                fontWeight: .bold 
              ),
              ),
                Text('The picture of Naruto was amazing and I wanted to share it',
              style: TextStyle(
                fontSize: 14,
              ),
                ),
            ],
          ),
             Container(height: 0.2, width: 467, color: Colors.grey),
             Row(
             
              spacing: 47,
              children: [
                Padding(padding: .only(top: 65,)),
                 Icon(Icons.home_filled, size: 40),
              Icon(Icons.search, size: 40),
              Icon(Icons.add_box_outlined, size: 40),
              Icon(Icons.favorite_border, size: 40),
             SizedBox(
                child: CircleAvatar(
                  radius: 17,
                  backgroundImage: AssetImage('assets/images/rasm2.jpg'),
                ),
              ),
              ],
             )
        ],
      ),
    );
  }
}
// // 2- Piece set: CRIT Rate +12%
// //4- Piese Set: When HP is below 70%, CRIT Rate increases by an additional 24%
// // 2-Piece: Anemo DMG Bonus +15%
////       body: Center(
//         child: Center(
//           child: SingleChildScrollView(
//             child: Column(
//               spacing: 10,
//               children: [
//                 ClipRRect(
//                   borderRadius: .circular(20),
//                   child: Image(
//                     image: AssetImage('assets/images/rasm.jpg'),
//                     height: 300,
//                     width: 200,
//                     fit: .cover,
//                   ),
//                 ),
//                 SizedBox(width: 20),
//                 ClipRRect(
//                   borderRadius: .circular(20),
//                   child: Image(
//                     image: AssetImage('assets/images/rasm.jpg'),
//                     height: 300,
//                     width: 200,
//                     fit: .cover,
//                   ),
//                 ),
//                 ClipRRect(
//                   borderRadius: .circular(20),
//                   child: Image(
//                     image: AssetImage('assets/images/rasm.jpg'),
//                     height: 300,
//                     width: 200,
//                     fit: .cover,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),