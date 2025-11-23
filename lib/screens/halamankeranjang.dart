import 'package:flutter/material.dart';
import 'package:pertemuan7/models/keranjang.dart';
import 'package:provider/provider.dart';

class HalamanKeranjang extends StatelessWidget {
  const HalamanKeranjang({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Keranjang Kamu"),
        backgroundColor: Colors.deepOrange,
      ),
      body: Consumer<Keranjang>(
        builder: (context, value, child) {
          if (value.isiKeranjang.isEmpty) {
            return const Center(child: Text("Keranjang Kamu Kosong"));
          }
          return ListView.builder(
            itemCount: value.isiKeranjang.length,
            itemBuilder: (context, index) {
              final item = value.isiKeranjang[index];
              return ListTile(
                leading: Image.network(
                  item.gambar,
                  width: 50,
                  height: 50,
                  fit: BoxFit.cover,
                ),
                title: Text(item.nama),
                trailing: IconButton(
                  onPressed: () {
                    Provider.of<Keranjang>(
                      context,
                      listen: false,
                    ).hapus(value.isiKeranjang[index]);
                  },
                  icon: Icon(Icons.delete),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
