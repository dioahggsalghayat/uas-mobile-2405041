import 'package:flutter/material.dart';

import '../data/product_repository.dart';
import '../models/product.dart';

class ProductFormScreen extends StatefulWidget {
  const ProductFormScreen({
    super.key,
    required this.repository,
    this.product,
    this.onSaved,
  });
  final ProductRepository repository;
  final Product? product;
  final VoidCallback? onSaved;
  @override
  State<ProductFormScreen> createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends State<ProductFormScreen> {
  final _key = GlobalKey<FormState>();
  late final TextEditingController _name,
      _category,
      _price,
      _image,
      _description;
  @override
  void initState() {
    super.initState();
    final p = widget.product;
    _name = TextEditingController(text: p?.name ?? '');
    _category = TextEditingController(text: p?.category ?? '');
    _price = TextEditingController(text: p == null ? '' : p.price.toString());
    _image = TextEditingController(text: p?.imageUrl ?? '');
    _description = TextEditingController(text: p?.description ?? '');
  }

  @override
  void dispose() {
    _name.dispose();
    _category.dispose();
    _price.dispose();
    _image.dispose();
    _description.dispose();
    super.dispose();
  }

  void _save() {
    if (!_key.currentState!.validate()) return;
    final old = widget.product;
    final product = Product(
      id: old?.id ?? DateTime.now().microsecondsSinceEpoch.toString(),
      name: _name.text.trim(),
      category: _category.text.trim(),
      price: int.parse(_price.text.replaceAll('.', '').trim()),
      description: _description.text.trim(),
      imageUrl: _image.text.trim(),
    );
    if (old == null) {
      widget.repository.add(product);
    } else {
      widget.repository.update(product);
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          old == null
              ? 'Produk berhasil ditambahkan'
              : 'Produk berhasil diperbarui',
        ),
      ),
    );
    if (widget.onSaved != null) {
      widget.onSaved!();
    } else {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(widget.product == null ? 'Tambah produk' : 'Edit produk'),
    ),
    body: SafeArea(
      child: Form(
        key: _key,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(
              'Informasi produk',
              style: Theme.of(context).textTheme.titleLarge
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            TextFormField(
              controller: _image,
              decoration: const InputDecoration(
                labelText: 'URL gambar (opsional)',
                hintText: 'https://... atau assets/gambar.png',
                prefixIcon: Icon(Icons.image_outlined),
              ),
              validator: (v) {
                if (v == null || v.trim().isEmpty) return null;
                final uri = Uri.tryParse(v.trim());
                return v.startsWith('assets/') ||
                        (uri != null &&
                            (uri.scheme == 'https' || uri.scheme == 'http'))
                    ? null
                    : 'Gunakan URL http/https atau path assets/';
              },
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _name,
              decoration: const InputDecoration(
                labelText: 'Nama produk',
                prefixIcon: Icon(Icons.inventory_2_outlined),
              ),
              validator: (v) => v == null || v.trim().isEmpty
                  ? 'Nama produk wajib diisi'
                  : null,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _category,
              decoration: const InputDecoration(
                labelText: 'Kategori',
                prefixIcon: Icon(Icons.category_outlined),
              ),
              validator: (v) =>
                  v == null || v.trim().isEmpty ? 'Kategori wajib diisi' : null,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _price,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Harga (Rp)',
                prefixIcon: Icon(Icons.payments_outlined),
              ),
              validator: (v) {
                final amount = int.tryParse(
                  (v ?? '').replaceAll('.', '').trim(),
                );
                return amount == null || amount < 0
                    ? 'Masukkan harga berupa angka'
                    : null;
              },
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _description,
              minLines: 4,
              maxLines: 6,
              decoration: const InputDecoration(
                labelText: 'Deskripsi',
                alignLabelWithHint: true,
              ),
              validator: (v) => v == null || v.trim().isEmpty
                  ? 'Deskripsi wajib diisi'
                  : null,
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _save,
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 15),
              ),
              icon: const Icon(Icons.save_outlined),
              label: const Text('Simpan produk'),
            ),
          ],
        ),
      ),
    ),
  );
}
