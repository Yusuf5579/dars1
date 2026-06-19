import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          spacing: 40,
          children: [
            SizedBox(
              height: 50,
              width: 300,
              child: ElevatedButton(
                onPressed: () {
                  print('Bosildi');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                    side: BorderSide(color: Colors.red),
                  ),
                ),
                child: Text(
                  'Elevated BUtton',
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ),
            ),
            SizedBox(
              height: 50,
              width: 300,
              child: ElevatedButton.icon(
                onPressed: () {
                  print('Bosildi');
                },
                iconAlignment: .end,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                    side: BorderSide(color: Colors.red),
                  ),
                ),
                label: Text(
                  'Elevated BUtton',
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
                icon: Icon(Icons.arrow_forward),
              ),
            ),
            InkWell(
              onTap: () {
                print('Bosildi');
              },
              child: SizedBox(
                height: 100,
                width: 100,
                child: Center(
                  child: Text('sizedbox'),
                ),

              ),
            ),
          ],
        ),
      ),



      floatingActionButtonLocation: .centerFloat,
            floatingActionButton: FloatingActionButton(onPressed: (){},
            foregroundColor: Colors.white,
            backgroundColor: Colors.blue,
            
            shape: CircleBorder(),
            child: Icon(Icons.edit),
             ),
    );

    //Text(
    //   'Body',
    //   style: TextStyle(color: Colors.red, fontSize: 26, fontWeight: .bold),
    // ),
  }
}
