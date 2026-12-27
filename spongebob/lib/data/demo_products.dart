import 'package:spongebob/models/product.dart';

abstract final class DemoProducts {
  static const topPick = Product(
    id: 'shampoo',
    name: 'Chelating shampoo',
    brand: 'Ilex Lab',
    size: '250 mL',
    detail: '14.00',
    category: ProductCategory.hair,
    match: 94,
    inUseMatch: 58,
    inUse: false,
    swapSuggested: true,
    tags: ['Binds Ca 92 ppm', 'Sulfate free', 'pH 5.2', 'Fine hair'],
    usageNote: 'Lather 2x to 1x',
    savingNote: '-4 mL per wash',
    reason: 'Binds Ca 92 ppm · sulfate free',
  );

  static const shelf = [
    topPick,
    Product(
      id: 'conditioner',
      name: 'Acidic conditioner',
      brand: 'Nue',
      size: '200 mL',
      detail: 'pH 4.6',
      category: ProductCategory.hair,
      match: 89,
      inUseMatch: 89,
      inUse: true,
      tags: ['Smooths cuticle', 'pH 4.6'],
      reason: 'Closes cuticle after hard water',
    ),
    Product(
      id: 'cleanser',
      name: 'Cream cleanser',
      brand: 'Sabo',
      size: '150 mL',
      detail: 'no soap base',
      category: ProductCategory.skin,
      match: 91,
      inUseMatch: 64,
      inUse: false,
      swapSuggested: true,
      tags: ['No soap base', 'Ceramides'],
      reason: 'No scum with 118 ppm water',
    ),
    Product(
      id: 'lotion',
      name: 'Barrier lotion',
      brand: 'Sabo',
      size: '300 mL',
      detail: 'fragrance free',
      category: ProductCategory.skin,
      match: 86,
      inUseMatch: 86,
      inUse: true,
      tags: ['Fragrance free', 'Eczema safe'],
      reason: 'Holds up to chlorine at 0.42 mg/L',
    ),
    Product(
      id: 'body-bar',
      name: 'Syndet body bar',
      brand: 'Ilex Lab',
      size: '120 g',
      detail: 'pH 5.5',
      category: ProductCategory.body,
      match: 78,
      inUseMatch: 78,
      inUse: true,
      tags: ['Low scum', 'pH 5.5'],
      reason: 'Rinses clean in moderate hardness',
    ),
    Product(
      id: 'shave-gel',
      name: 'Glycerin shave gel',
      brand: 'Nue',
      size: '150 mL',
      detail: 'no lather',
      category: ProductCategory.shave,
      match: 72,
      inUseMatch: 72,
      inUse: true,
      tags: ['No lather needed'],
      reason: 'Works without a hard water lather',
    ),
  ];

  static const shelfSize = 6;
  static const suggestedSwaps = 2;
  static const samples = 1;
  static const averageMatch = 81;
}
