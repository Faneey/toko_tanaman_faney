import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:uts_praktikum/orderpage.dart';
import 'package:uts_praktikum/add.dart';
import 'package:uts_praktikum/edit.dart';
// import 'package:uts_praktikum/profile.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _GotonavigateToHome();
  }

  _GotonavigateToHome() async {
    await Future.delayed(Duration(seconds: 4));
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => HomePage(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Image(
          image: AssetImage('assets/tanaman1.jpeg'),
          width: 150,
          height: 150,
        ),
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Map<String, String>> tanamanList = [
    {
      'id': '1',
      'name': 'Janda Bolong',
      'price': '289000',
      'pict': 'assets/jalong.jpg',
      'Desc': 'Dari Dunia lain',
    },
    {
      'id': '2',
      'name': 'Tanaman ke-2',
      'price': '655000',
      'pict': 'assets/tanama2.jpg',
      'Desc': 'Dari Alam Lain',
    },
    {
      'id': '3',
      'name': 'Tanaman ke-3',
      'price': '781000',
      'pict': 'assets/tanaman3.jpeg',
      'Desc': 'Dari Indonesia aja',
    },
  ];

  List<Map<String, String>> searchTanamanList = [];
  String searchCriteria = "Nama";

  @override
  void initState() {
    super.initState();
    searchTanamanList = tanamanList;
  }

  void _filterTanaman(String query) {
    setState(() {
      searchTanamanList = tanamanList.where((tanaman) {
        final tanamanName = tanaman['name']?.toLowerCase() ?? '';
        final tanamanPrice = tanaman['price'] ?? '';
        final price = double.tryParse(
            tanamanPrice.replaceAll('.', '').replaceAll('.', ''));
        return tanamanName.contains(query.toLowerCase()) ||
            (price != null && price.toString().contains(query));
      }).toList();
    });
  }

  final _formKey = GlobalKey<FormState>();

  void addTanaman(String name, String price, String description) {
    setState(() {
      tanamanList.add({
        'name': name,
        'price': price,
        'Desc': description,
      });
      searchTanamanList = tanamanList;
    });
  }

  void editTanaman(int index, String name, String price, String description) {
    setState(() {
      tanamanList[index] = {
        'name': name,
        'price': price,
        'Desc': description,
        'id': tanamanList[index]['id']!,
        'pict': tanamanList[index]['pict'] ?? '',
      };
      searchTanamanList = tanamanList;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Toko Tanaman Faneeeey'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      AddTanamanPage(onAddTanaman: addTanaman),
                ),
              );
            },
            icon: Icon(Icons.add),
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(
              accountName: Text("Toko Tanaman Faneey"),
              accountEmail: Text("tanamankece@gmial.com"),
              currentAccountPicture: CircleAvatar(
                backgroundImage: AssetImage('assets/tanaman1.jpeg'),
              ),
              decoration:
                  BoxDecoration(color: Color.fromARGB(255, 33, 232, 43)),
            ),
            ListTile(
              leading: Icon(Icons.person),
              title: Text("Profile Pemilik"),
              onTap: () {
                // Navigator.pop(context);
                // Navigator.push(context,
                //     MaterialPageRoute(builder: (context) => ProfilePage()));
              },
            )
          ],
        ),
      ),
      body: Column(
        children: [
          Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      onChanged: _filterTanaman,
                      decoration: InputDecoration(
                        labelText: 'Cari Tanaman yang ada mau di Sini',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        prefixIcon: Icon(Icons.search),
                      ),
                    ),
                  )
                ],
              )),
          Expanded(
            child: ListView.builder(
                itemCount: searchTanamanList.length,
                itemBuilder: (context, index) {
                  final tanaman = searchTanamanList[index];
                  return Container(
                    padding: EdgeInsets.all(8.0),
                    margin: EdgeInsets.all(10.0),
                    decoration: BoxDecoration(
                        color: Colors.blue[100],
                        borderRadius: BorderRadius.circular(10)),
                    child: ListTile(
                      leading: const Icon(
                        Icons.padding,
                        size: 24.0,
                      ),
                      onTap: () {
                        Navigator.of(context).pop();
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (contex) => OrderPage(
                              tanamanName: tanaman['name'] ?? 'Nama Makanan',
                              tanamanPict:
                                  tanaman['pict'] ?? 'assets/default_food.jpg',
                              tanamanDesc: tanaman['Desc'] ??
                                  'Deskripsi makanan tidak tersedia',
                              tanamanPrice: tanaman['price'] ?? 'Harga Tanaman',
                            ),
                          ),
                        );
                      },
                      title: Text(tanaman['name']!,
                          style: TextStyle(fontSize: 20)),
                      subtitle: Text('Harga: Rp ${tanaman['price']}',
                          style: TextStyle(fontSize: 16)),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: Icon(Icons.edit),
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => EditTanamanPage(
                                    name: tanamanList[index]['name']!,
                                    price: tanamanList[index]['price']!,
                                    description: tanamanList[index]['Desc']!,
                                    onEditTanaman:
                                        (newname, newprice, newdescription) {
                                      editTanaman(index, newname, newprice,
                                          newdescription);
                                    },
                                  ),
                                ),
                              ).then((_) {
                                setState(() {});
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                }),
          ),
        ],
      ),
    );
  }
}
