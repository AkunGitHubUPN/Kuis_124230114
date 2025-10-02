import 'package:flutter/material.dart';
import 'data.dart';

class DetailPage extends StatelessWidget {
  final int index;
  DetailPage({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        toolbarHeight: 60,
        title: Text(
          "Detail Menu",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: const Color.fromARGB(221, 255, 255, 255),
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 450,
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    image: DecorationImage(
                      image: NetworkImage(foodMenuList[index].imageUrls[0]),
                      fit: BoxFit.fitWidth,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 25.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "${foodMenuList[index].name}",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 15),
                    Row(
                      children: [
                        Row(
                          children: [
                            Icon(Icons.category, color: Colors.grey),
                            SizedBox(width: 10),
                            Text(
                              "${foodMenuList[index].category}",
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                        SizedBox(width: 20),
                        Row(
                          children: [
                            Icon(Icons.timer, color: Colors.grey),
                            SizedBox(width: 10),
                            Text(
                              "${foodMenuList[index].cookingTime}",
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: 30),
                    Text(
                      "Deskripsi:",
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    Text("${foodMenuList[index].description}"),
                    SizedBox(height: 20),
                    Text(
                      "Bahan-bahan:",
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    Text("${foodMenuList[index].ingredients}"),
                  ],
                ),
              ),
              SizedBox(height: 40),
              Center(
                child: Text(
                  "${foodMenuList[index].price}",
                  style: TextStyle(fontWeight: FontWeight.w900, fontSize: 30),
                ),
              ),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(20),
                child: ElevatedButton(
                  onPressed: () => _pesan(context), //manggil fungsi notifikasi berhasil checkout
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepOrange,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.trolley),
                        SizedBox(width: 10),
                        Text("Pesan Sekarang!"),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 5),
            ],
          ),
        ),
      ),
    );
  }

  void _pesan(BuildContext context) {
    //fungsi notifikasi berhasil checkout
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Berhasil di Checkout"),
        backgroundColor: Colors.green,
      ),
    );
  }
}
