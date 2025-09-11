import 'package:flutter/material.dart';

class OrderPage extends StatelessWidget {
  final String? tanamanName;
  final String? tanamanPict;
  final String? tanamanDesc;
  final String? tanamanPrice;

  OrderPage({
    required this.tanamanName,
    required this.tanamanPict,
    required this.tanamanDesc,
    required this.tanamanPrice,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Detail'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(0),
        child: Column(
          children: [
            Stack(
              children: [
                GestureDetector(
                  onTap: () {
                    showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return Dialog(
                            backgroundColor: Colors.transparent,
                            insetPadding: EdgeInsets.all(10),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.asset(
                                tanamanPict ?? 'assets/default_food.jpg',
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, StackTrace) {
                                  return Container(
                                    color: Colors.grey[300],
                                    height: 300,
                                    child: Icon(
                                      Icons.padding_outlined,
                                      size: 100,
                                      color: Colors.grey[600],
                                    ),
                                  );
                                },
                              ),
                            ),
                          );
                        });
                  },
                  child: Container(
                    width: double.infinity,
                    height: 400,
                    child: Image.asset(
                      tanamanPict ?? 'assets/default_food.jpg',
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, StackTrace) {
                        return Container(
                          color: Colors.grey[300],
                          child: Icon(
                            Icons.padding_outlined,
                            size: 100,
                            color: Colors.grey[600],
                          ),
                        );
                      },
                    ),
                  ),
                ),
                Positioned(
                  left: 16,
                  right: 16,
                  bottom: 16,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        tanamanName ?? 'Nama Makanan',
                        style: TextStyle(fontSize: 20, color: Colors.black),
                      ),
                      SizedBox(height: 8),
                      Text(
                        tanamanDesc ?? 'Deskripsi tanaman tidak tersedia',
                        style: TextStyle(fontSize: 20, color: Colors.black),
                      ),
                      SizedBox(height: 8),
                      Text(
                        tanamanPrice ?? 'Harga makanan tidak tersedia',
                        style: TextStyle(fontSize: 29, color: Colors.black),
                      ),
                      SizedBox(height: 16),
                      Row(
                        children: List.generate(5, (index) {
                          return Icon(
                            Icons.star,
                            color: Colors.amber,
                          );
                        }),
                      ),
                    ],
                  ),
                )
              ],
            ),
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ElevatedButton.icon(
                    onPressed: () {
                      _showPurchaseConfirmation(context);
                    },
                    icon: const Icon(Icons.shopping_cart),
                    label: const Text("Beli"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.pink,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 30, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                  ),
                  Row(
                    children: const [
                      Icon(Icons.share, color: Colors.green),
                      SizedBox(width: 8),
                      Text("Share"),
                    ],
                  ),
                  Row()
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showPurchaseConfirmation(BuildContext context) {
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text("Konfirmasi Pembelian"),
            content: Text("Apakah anda yakin ingin membeli ${tanamanName}?"),
            actions: <Widget>[
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: const Text("Batal"),
              ),
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Pembelian Berhasil!")),
                  );
                },
                child: const Text("Konfirmasi"),
              )
            ],
          );
        });
  }
}
