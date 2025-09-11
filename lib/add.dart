import 'package:flutter/material.dart';
import 'forminput.dart';

class AddTanamanPage extends StatefulWidget {
  final Function(String name, String price, String description) onAddTanaman;

  AddTanamanPage({required this.onAddTanaman});

  @override
  _AddTanamanPageState createState() => _AddTanamanPageState();
}

class _AddTanamanPageState extends State<AddTanamanPage> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  void _submitForm() {
    final name = _nameController.text.trim();
    final price = _priceController.text.trim();
    final description = _descriptionController.text.trim();

    if (name.isNotEmpty && price.isNotEmpty) {
      widget.onAddTanaman(name, price, description);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Data berhasil ditambahkan')),
      );
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Nama dan harga harus diisi')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tambah Tanaman Baru'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: FormInput(
          nameController: _nameController,
          priceController: _priceController,
          descriptionController: _descriptionController,
          onSubmit: _submitForm,
        ),
      ),
    );
  }
}
