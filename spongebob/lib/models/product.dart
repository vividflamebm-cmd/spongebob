enum ProductCategory { hair, skin, body, shave }

extension ProductCategoryLabel on ProductCategory {
  String get label => switch (this) {
    ProductCategory.hair => 'Hair',
    ProductCategory.skin => 'Skin',
    ProductCategory.body => 'Body',
    ProductCategory.shave => 'Shave',
  };
}

/// A shelf item scored against the current water reading.
class Product {
  const Product({
    required this.id,
    required this.name,
    required this.brand,
    required this.size,
    required this.detail,
    required this.category,
    required this.match,
    required this.inUseMatch,
    required this.inUse,
    this.swapSuggested = false,
    this.tags = const [],
    this.usageNote,
    this.savingNote,
    this.reason,
  });

  final String id;
  final String name;
  final String brand;
  final String size;

  /// Trailing meta shown after brand and size, e.g. a price or a pH.
  final String detail;
  final ProductCategory category;

  /// 0..100 fit against the current water.
  final int match;

  /// 0..100 fit of whatever the household uses today.
  final int inUseMatch;
  final bool inUse;
  final bool swapSuggested;
  final List<String> tags;
  final String? usageNote;
  final String? savingNote;
  final String? reason;

  String get subtitle => '$brand · $size · $detail';
}
