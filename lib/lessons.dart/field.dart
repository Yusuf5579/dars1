import 'package:flutter/material.dart';

class textfield extends StatelessWidget {
  textfield({super.key});

  final TextEditingController nameController = TextEditingController();
  final TextEditingController surenameController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: .symmetric(horizontal: 100),
          child: Column(
            spacing: 10,
            mainAxisAlignment: .center,
            children: [
              TextField(
                onTapOutside: (event) => FocusScope.of(context).unfocus(),
                controller: nameController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  hintText: 'Ism',
                ),
              ),
              TextField(
                onTapOutside: (event) => FocusScope.of(context).unfocus(),
                controller: surenameController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  hintText: 'Familya',
                
                ),
                
              ),
              SizedBox(height: 20,),
              SizedBox(
                width: double.infinity,
               height: 50,
               child: ElevatedButton(onPressed: () {
                print('ism: ${nameController.text}');
                print('familya: ${surenameController.text}');
               }, 
               style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,

               ),
                child: Text('Login'),),
              ),
            Stack(
                clipBehavior: Clip.none,
                alignment: .bottomCenter,
                children: [
                 Container(
                  height: 200,
                  width: 200,
                  color: Colors.purple,
                  alignment: .bottomRight,

                 ),
                 Positioned(bottom: -50, child: Container(
                  height: 100,
                  width: 100,
                  color: Colors.blue,
                 ), )
            ],
          ),
          
            ]
      ),
        ),)
    );
  }
}
// body: Center(child: Padding(
//         padding: .symmetric(horizontal: 100),
//         child: TextField(
//           onTapOutside: (event) => FocusScope.of(context).unfocus(),
//         decoration: InputDecoration(
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(15.0),
//             borderSide: BorderSide(color: Colors.green)
//           ),
//           enabledBorder:   OutlineInputBorder(
//             borderRadius: BorderRadius.circular(15.0),
//             borderSide: BorderSide(color: Colors.blue)
//           ),
//           enabled: true,
//           disabledBorder:  OutlineInputBorder(
//             borderRadius: BorderRadius.circular(15.0),
//             borderSide: BorderSide(color: Colors.red)
//           ), 
//           focusedBorder:  OutlineInputBorder(
//             borderRadius: BorderRadius.circular(15.0),
//             borderSide: BorderSide(color: Colors.green)
//           ),
//           hintText: 'parol',
//           hintStyle: TextStyle(fontSize: 18.0, color: Colors.black),
//           // labelText: 'parol',
//           // labelStyle: TextStyle( fontSize: 18.0, color: Colors.black),
//     prefixIcon: Icon(Icons.lock),
//     suffixIcon: IconButton(onPressed: () {}, icon: Icon(Icons.remove_red_eye),
//     ),
//         ),
//cursorColor
// minLines: 1,
// maxLines: 2,     
// // obscureText: true,
// style: TextStyle(fontSize: 18),
//   ),
//       ),
//       ),