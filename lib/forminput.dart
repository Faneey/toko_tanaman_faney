import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

class FormInput extends StatefulWidget {
  final TextEditingController nameController;
  final TextEditingController priceController;
  final TextEditingController descriptionController;

  final VoidCallback onSubmit;

  FormInput({
    required this.nameController,
    required this.priceController,
    required this.descriptionController,
    required this.onSubmit,
  });
  @override
  _FormInputState createState() => _FormInputState();
}

class _FormInputState extends State<FormInput> {
  final _formKey = GlobalKey<FormState>();
  final ImagePicker _picker = ImagePicker();
  Uint8List? _webImage;

  Future<void> _pickImage() async {
    if (kIsWeb) {
      FilePickerResult? result =
          await FilePicker.platform.pickFiles(type: FileType.image);
      if (result != null && result.files.single.bytes != null) {
        setState(() {
          _webImage = result.files.single.bytes;
        });
      }
    } else {
      final PickedFile = await _picker.pickImage(source: ImageSource.gallery);
      if (PickedFile != null) {
        setState(() async {
          _webImage = await PickedFile.readAsBytes();
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          TextFormField(
            controller: widget.nameController,
            decoration: InputDecoration(
              labelText: 'Nama Tanaman',
              border: OutlineInputBorder(),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Nama tanaman tidak boleh kosong';
              }
              return null;
            },
          ),
          SizedBox(height: 16),
          TextFormField(
            controller: widget.priceController,
            decoration: InputDecoration(
              labelText: 'Harga Tanaman',
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.number,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Harga Tanaman tidak boleh kosong';
              } else if (double.tryParse(value) == null) {
                return 'Harga harus berupa angka';
              }
              return null;
            },
          ),
          SizedBox(height: 16),
          TextFormField(
            controller: widget.descriptionController,
            decoration: InputDecoration(
              labelText: 'Deskripsi Tanaman',
              border: OutlineInputBorder(),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Deskripsi tanaman tidak boleh kosong';
              }
              return null;
            },
          ),
          SizedBox(height: 16),
          ElevatedButton(
            onPressed: _pickImage,
            child: Text('Unggah Foto'),
          ),
          SizedBox(height: 16),
          if (_webImage != null)
            Image.memory(
              _webImage!,
              height: 150,
              width: 150,
              fit: BoxFit.cover,
            ),
          SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              if (_formKey.currentState?.validate() ?? false) {
                widget.onSubmit();
              }
            },
            child: Text('Tambah Tanaman'),
          ),
        ],
      ),
    );
  }
}
