import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      home: MyApp(name:"Teknik Informatika", year:2026),
    )
  );
}

class MyApp extends StatelessWidget{
  //inisialisasi variable
  final String name;
  final int year;

  //constructor/ tempat tuntuk menerima data dati variable
  MyApp ({required this.name, required this.year});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Pertemuan 4"),
        backgroundColor: Colors.pinkAccent,
      ),
      body: NumberScreen(),
    );
  }
}

class NumberScreen extends StatefulWidget{
  @override
  //inisialisasi class state
  _NumberScreenState createState()=> _NumberScreenState();
}

//class state(logic dan data)
class _NumberScreenState extends State<NumberScreen>{
  String name = 'produk pertamma';
  String imageUrl = 'https://picsum.photos/seed/picsum/200/300';
  int qty=0;
  int price = 50000000;
  int totalPrice=0;

  @override
  Widget build(BuildContext context) {
   return Scaffold(
    body: Column(
      children: [
        Card(
          child: Padding(
            padding: EdgeInsets.all(10),
            child: Row(
              children: [
                Expanded(
                  flex: 20,
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text(name,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: .bold
                        ),
                      ),
                      Image.network(
                        imageUrl,
                        width: 100,
                        height: 100,
                        fit: BoxFit.cover,
                      ),
                      Text((totalPrice).toString(),
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: .bold
                      ),)
                    ],
                  ),
                ),
                Expanded(
                  flex: 6,
                  child: Row(
                    children: [
                      IconButton(
                        icon: Icon(Icons.remove),
                        onPressed: () {
                          setState(() {
                            if(qty > 0) {
                              qty--;
                              totalPrice = price * qty;
                            }
                          });
                        },
                      ),
                      Text(qty.toString()),
                      IconButton(
                        icon: Icon(Icons.add),
                        onPressed: () {
                          setState(() {
                            qty++;
                            totalPrice = price * qty;
                          });
                        },
                      )
                    ],
                  ),
                )
              ],
            ),
            ),
        )
      ],
    ),
   );
  }

}