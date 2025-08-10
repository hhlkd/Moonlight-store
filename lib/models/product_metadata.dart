// lib/models/product_metadata.dart
import 'product_manager.dart';

class ProductMetadata {
  final String fileOwner;
  final List<ProductManager> productManagers;
  final String lastUpdated;
  final String version;

  ProductMetadata({
    required this.fileOwner,
    required this.productManagers,
    required this.lastUpdated,
    required this.version,
  });

  factory ProductMetadata.fromJson(Map<String, dynamic> json) {
    return ProductMetadata(
      fileOwner: json['fileOwner'] as String,
      productManagers:
          (json['productManagers'] as List)
              .map(
                (mgr) => ProductManager.fromJson(mgr as Map<String, dynamic>),
              )
              .toList(),
      lastUpdated: json['lastUpdated'] as String,
      version: json['version'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
    'fileOwner': fileOwner,
    'productManagers': productManagers.map((mgr) => mgr.toJson()).toList(),
    'lastUpdated': lastUpdated,
    'version': version,
  };
}
