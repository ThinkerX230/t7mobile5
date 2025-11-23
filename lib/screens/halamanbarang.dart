import 'package:flutter/material.dart';
import 'package:pertemuan7/models/barang.dart';
import 'package:pertemuan7/models/keranjang.dart';
import 'package:pertemuan7/screens/halamankeranjang.dart';
import 'package:provider/provider.dart';

class HalamanBarang extends StatelessWidget {
  const HalamanBarang({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Barang> listBarang = [
      Barang(
        'Keyboard',
        'https://www.keychron.id/cdn/shop/products/Keychron-V1-Custom-Mechanical-Keyboard-frosted-black-K-Pro-blue.jpg?v=1661500750&width=1214',
      ),
      Barang(
        'Mouse',
        'https://pressplayid.com/cdn/shop/collections/Tokped_Thumbnail_icon-02.jpg?v=1725350989',
      ),
      Barang(
        'Headset',
        'https://img.id.my-best.com/product_images/db9b763415d9cba00d14433c16f071fa.png?ixlib=rails-4.3.1&q=70&lossless=0&w=800&h=800&fit=clip&s=b42ab1a9db429d3199eb492533335283',
      ),
      Barang(
        'Controller',
        'https://www.gamestore.com.kw/web/image/product.template/3702/image_1024?unique=a7a96e2',
      ),
    ];
    return Scaffold(
      appBar: AppBar(
        title: Text('Daftar Barang'),
        backgroundColor: Colors.deepOrangeAccent,
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 20),
            child: Consumer<Keranjang>(
              builder: (context, value, child) {
                return Badge(
                  label: Text('${value.totalIsi}'),
                  isLabelVisible: value.totalIsi > 0,
                  child: IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => HalamanKeranjang(),
                        ),
                      );
                    },
                    icon: Icon(Icons.shopping_basket),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: listBarang.length,
        itemBuilder: (context, index) {
          final bar = listBarang[index];
          return ListTile(
            leading: Image.network(
              bar.gambar,
              width: 50,
              height: 50,
              fit: BoxFit.cover,
            ),
            title: Text(bar.nama),
            trailing: IconButton(
              onPressed: () {
                Provider.of<Keranjang>(context, listen: false).tambah(bar);
              },
              icon: Icon(Icons.add),
            ),
          );
        },
      ),
    );
  }
}
