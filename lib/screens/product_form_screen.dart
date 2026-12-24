import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../helpers.dart';
import '../models/product.dart';
import '../providers/product_provider.dart';
import '../sample_data.dart';
import '../widgets/common.dart';

/// Adds a new product, or edits [product] when one is given.
class ProductFormScreen extends StatefulWidget {
  final Product? product;

  const ProductFormScreen({super.key, this.product});

  @override
  State<ProductFormScreen> createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends State<ProductFormScreen> {
  final _form = GlobalKey<FormState>();
  late final _old = widget.product;
  late final _name = TextEditingController(text: _old?.name);
  late final _price = TextEditingController(text: _old?.price.toString());
  late final _description = TextEditingController(text: _old?.description);
  late final _story = TextEditingController(text: _old?.story);
  late final _image = TextEditingController(text: _old?.image);
  late String? _category = _old?.category;
  late String? _city = _old?.city;
  bool _loading = false;

  @override
  void dispose() {
    for (final field in [_name, _price, _description, _story, _image]) {
      field.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    setState(() => _loading = true);
    final service = context.read<ProductProvider>().service;
    await trySave(context, () async {
      await service.save(
        Product(
          id: _old?.id ?? service.newId(),
          name: _name.text.trim(),
          price: double.parse(_price.text.trim()),
          description: _description.text.trim(),
          story: _story.text.trim(),
          image: _image.text.trim(),
          category: _category!,
          city: _city!,
        ),
      );
      if (mounted) Navigator.pop(context);
    });
    if (mounted) setState(() => _loading = false);
  }

  @override
  Widget build(BuildContext context) {
    final categories = context.read<ProductProvider>().categories;

    Widget textField(
      String label,
      TextEditingController controller, {
      int lines = 1,
      TextInputType? keyboard,
      String? Function(String?) validator = validateRequired,
    }) => Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(labelText: label),
        maxLines: lines,
        keyboardType: keyboard,
        validator: validator,
      ),
    );

    Widget choice(
      String label,
      String? value,
      List<String> options,
      ValueChanged<String?> onChanged,
    ) => Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: DropdownButtonFormField<String>(
        initialValue: options.contains(value) ? value : null,
        decoration: InputDecoration(labelText: label),
        items: [
          for (final option in options)
            DropdownMenuItem(value: option, child: Text(option)),
        ],
        onChanged: onChanged,
        validator: validateRequired,
      ),
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(_old == null ? 'Add product' : 'Edit product'),
      ),
      body: SafeArea(
        child: Form(
          key: _form,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                textField('Name', _name),
                textField(
                  'Price (EGP)',
                  _price,
                  keyboard: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  validator: validatePrice,
                ),
                choice('Category', _category, categories, (v) => _category = v),
                choice('City', _city, gazaCities, (v) => _city = v),
                textField('Description', _description, lines: 2),
                textField('Story', _story, lines: 4),
                textField('Image URL', _image),
                LoadingButton(
                  text: 'Save',
                  loading: _loading,
                  onPressed: _save,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
