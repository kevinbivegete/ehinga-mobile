class Product {
  final String id;
  final String name;
  final String category;
  final double price;
  final String unit;
  final int quantity;
  final int availableQuantity;
  final String producer;
  final String location;
  final String province;
  final String status; // 'available' | 'sold' | 'expired'
  final String? description;
  final String? image;
  final int? minOrder;
  final int? maxOrder;
  final String? harvestDate;
  final String? quality; // 'premium' | 'standard' | 'basic'
  final List<String>? features;

  Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.unit,
    required this.quantity,
    required this.availableQuantity,
    required this.producer,
    required this.location,
    required this.province,
    required this.status,
    this.description,
    this.image,
    this.minOrder,
    this.maxOrder,
    this.harvestDate,
    this.quality,
    this.features,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as String,
      name: json['name'] as String,
      category: json['category'] as String,
      price: (json['price'] as num).toDouble(),
      unit: json['unit'] as String,
      quantity: json['quantity'] as int,
      availableQuantity: json['available_quantity'] as int? ?? json['quantity'] as int,
      producer: json['producer'] as String,
      location: json['location'] as String,
      province: json['province'] as String? ?? json['location'] as String,
      status: json['status'] as String,
      description: json['description'] as String?,
      image: json['image'] as String?,
      minOrder: json['min_order'] as int?,
      maxOrder: json['max_order'] as int?,
      harvestDate: json['harvest_date'] as String?,
      quality: json['quality'] as String?,
      features: json['features'] != null ? List<String>.from(json['features']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'price': price,
      'unit': unit,
      'quantity': quantity,
      'available_quantity': availableQuantity,
      'producer': producer,
      'location': location,
      'province': province,
      'status': status,
      'description': description,
      'image': image,
      'min_order': minOrder,
      'max_order': maxOrder,
      'harvest_date': harvestDate,
      'quality': quality,
      'features': features,
    };
  }
}

