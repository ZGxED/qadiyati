import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/product.dart';
import '../providers/product_provider.dart';
import '../sample_data.dart';
import '../widgets/common.dart';
import '../widgets/product_grid.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _search = '';
  String _category = ''; // empty = all
  String _city = ''; // empty = all
  ProductSort _sort = ProductSort.name;

  @override
  Widget build(BuildContext context) {
    final data = context.watch<ProductProvider>();
    final categories = ['', ...data.categories]; // '' is the All chip
    final products = filterProducts(
      data.products,
      search: _search,
      category: _category,
      city: _city,
      sort: _sort,
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Qadiyati | قضيتي')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search products',
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (text) => setState(() => _search = text),
            ),
          ),
          SizedBox(
            height: 56,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: categories.length,
              itemBuilder: (_, i) => Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(categories[i].isEmpty ? 'All' : categories[i]),
                  selected: _category == categories[i],
                  onSelected: (_) => setState(() => _category = categories[i]),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                Expanded(
                  child: DropdownButton<String>(
                    isExpanded: true,
                    value: _city,
                    items: [
                      const DropdownMenuItem(
                        value: '',
                        child: Text('All of Gaza'),
                      ),
                      for (final city in gazaCities)
                        DropdownMenuItem(value: city, child: Text(city)),
                    ],
                    onChanged: (city) => setState(() => _city = city!),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: DropdownButton<ProductSort>(
                    isExpanded: true,
                    value: _sort,
                    items: const [
                      DropdownMenuItem(
                        value: ProductSort.name,
                        child: Text('Name'),
                      ),
                      DropdownMenuItem(
                        value: ProductSort.priceLow,
                        child: Text('Lowest price'),
                      ),
                      DropdownMenuItem(
                        value: ProductSort.priceHigh,
                        child: Text('Highest price'),
                      ),
                    ],
                    onChanged: (sort) => setState(() => _sort = sort!),
                  ),
                ),
              ],
            ),
          ),
          Expanded(child: _results(data, products)),
        ],
      ),
    );
  }

  Widget _results(ProductProvider data, List<Product> products) {
    if (data.loading) return const Center(child: CircularProgressIndicator());
    if (data.failed) {
      return const EmptyState(
        icon: Icons.cloud_off,
        text: 'Could not load products.',
      );
    }
    if (products.isEmpty) {
      return const EmptyState(
        icon: Icons.search_off,
        text: 'No products found.',
      );
    }
    return ProductGrid(products: products);
  }
}
