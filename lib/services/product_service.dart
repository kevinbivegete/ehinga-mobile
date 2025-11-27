import '../models/product.dart';

class ProductService {
  static const String baseUrl = 'https://ehinga-marketplace.vercel.app';

  // Mock data for now - in production, this would fetch from API
  static List<Product> getMockProducts() {
    return [
      Product(
        id: '1',
        name: 'Maize',
        category: 'Grains',
        price: 300,
        unit: 'kg',
        quantity: 1200,
        availableQuantity: 1200,
        producer: 'Kigali Farmers Cooperative',
        location: 'Kigali City',
        province: 'Kigali City',
        status: 'available',
        description:
            'Fresh organic maize harvested this season. High quality grain suitable for both human consumption and animal feed.',
        image: '🌽',
        minOrder: 10,
        maxOrder: 500,
        harvestDate: '2024-08-15',
        quality: 'premium',
        features: ['organic', 'fresh', 'human_consumption', 'animal_feed'],
      ),
      Product(
        id: '2',
        name: 'Beans',
        category: 'Legumes',
        price: 800,
        unit: 'kg',
        quantity: 500,
        availableQuantity: 500,
        producer: 'Southern Bean Farmers',
        location: 'Southern Province',
        province: 'Southern Province',
        status: 'available',
        description: 'Red kidney beans, high quality and fresh.',
        image: '🫘',
        minOrder: 5,
        maxOrder: 200,
        harvestDate: '2024-08-10',
        quality: 'standard',
      ),
      Product(
        id: '3',
        name: 'Rice',
        category: 'Grains',
        price: 1200,
        unit: 'kg',
        quantity: 800,
        availableQuantity: 800,
        producer: 'Eastern Rice Growers',
        location: 'Eastern Province',
        province: 'Eastern Province',
        status: 'available',
        description: 'Premium quality rice, well processed.',
        image: '🍚',
        minOrder: 10,
        maxOrder: 300,
        harvestDate: '2024-07-20',
        quality: 'premium',
      ),
      Product(
        id: '4',
        name: 'Coffee',
        category: 'Beverages',
        price: 2500,
        unit: 'kg',
        quantity: 200,
        availableQuantity: 200,
        producer: 'Western Coffee Coop',
        location: 'Western Province',
        province: 'Western Province',
        status: 'available',
        description: 'Arabica coffee beans, premium grade.',
        image: '☕',
        minOrder: 1,
        maxOrder: 50,
        harvestDate: '2024-06-15',
        quality: 'premium',
      ),
      Product(
        id: '5',
        name: 'Potatoes',
        category: 'Vegetables',
        price: 400,
        unit: 'kg',
        quantity: 1000,
        availableQuantity: 1000,
        producer: 'Northern Potato Farmers',
        location: 'Northern Province',
        province: 'Northern Province',
        status: 'available',
        description: 'Fresh potatoes, suitable for cooking.',
        image: '🥔',
        minOrder: 10,
        maxOrder: 400,
        harvestDate: '2024-08-01',
        quality: 'standard',
      ),
    ];
  }

  Future<List<Product>> getProducts() async {
    // In production, this would make an HTTP request
    // For now, return mock data
    await Future.delayed(const Duration(milliseconds: 500));
    return getMockProducts();
  }

  Future<List<Product>> searchProducts(String query) async {
    final products = await getProducts();
    if (query.isEmpty) return products;

    final lowerQuery = query.toLowerCase();
    return products.where((product) {
      return product.name.toLowerCase().contains(lowerQuery) ||
          product.category.toLowerCase().contains(lowerQuery) ||
          product.producer.toLowerCase().contains(lowerQuery);
    }).toList();
  }

  Future<List<Product>> getProductsByCategory(String category) async {
    final products = await getProducts();
    if (category == 'all') return products;
    return products.where((p) => p.category == category).toList();
  }
}
