import 'package:cloud_firestore/cloud_firestore.dart';

final List<Map<String, dynamic>> dummyCategories = [
  // --------------------------------------------------------
  // CATEGORY 1: MEN CLOTHING
  // --------------------------------------------------------
  {
    "id": "cat_men",
    "image": "https://example.com/images/men-category.png",
    "name": "Men Clothing",
    "products": [
      {
        "id": "prod_men_01",
        "title": "Men Cotton T-Shirt",
        "price": 199.99,
        "discount": 20.0,
        "image": "https://example.com/images/men-tshirt.png",
        "bestSelling": true,
        "outOfStock": false,
        "newIn": true,
        "size": "L",
        "color": "Black",
        "audience": "man",
        "rating": 4.6,
        "review": [
          {
            "id": "rev_men_01",
            "userId": "user_001",
            "productId": "prod_men_01",
            "rating": 5,
            "comment": "Perfect quality!",
            "createdAt": "2024-12-01T12:30:00",
            "images": "",
          },
        ],
      },
      {
        "id": "prod_men_02",
        "title": "Men Slim Jeans",
        "price": 499.99,
        "discount": 10.0,
        "image": "https://example.com/images/men-jeans.png",
        "bestSelling": false,
        "outOfStock": false,
        "newIn": false,
        "size": "32",
        "color": "Blue",
        "audience": "man",
        "rating": 4.3,
        "review": [],
      },
    ],
  },

  // --------------------------------------------------------
  // CATEGORY 2: WOMEN CLOTHING
  // --------------------------------------------------------
  {
    "id": "cat_women",
    "image": "https://example.com/images/women-category.png",
    "name": "Women Clothing",
    "products": [
      {
        "id": "prod_women_01",
        "title": "Floral Summer Dress",
        "price": 349.50,
        "discount": 15.0,
        "image": "https://example.com/images/women-dress.png",
        "bestSelling": true,
        "outOfStock": false,
        "newIn": true,
        "size": "M",
        "color": "Pink",
        "audience": "women",
        "rating": 4.8,
        "review": [
          {
            "id": "rev_women_01",
            "userId": "user_201",
            "productId": "prod_women_01",
            "rating": 5,
            "comment": "Loved it! Fabric is great.",
            "createdAt": "2024-12-10T11:00:00",
            "images": "",
          },
        ],
      },
      {
        "id": "prod_women_02",
        "title": "Women High-Waist Jeans",
        "price": 420.00,
        "discount": 0.0,
        "image": "https://example.com/images/women-jeans.png",
        "bestSelling": false,
        "outOfStock": false,
        "newIn": false,
        "size": "S",
        "color": "Dark Blue",
        "audience": "women",
        "rating": 4.1,
        "review": [],
      },
    ],
  },

  // --------------------------------------------------------
  // CATEGORY 3: KIDS CLOTHING
  // --------------------------------------------------------
  {
    "id": "cat_kids",
    "image": "https://example.com/images/kids-category.png",
    "name": "Kids Clothing",
    "products": [
      {
        "id": "prod_kids_01",
        "title": "Kids Hoodie",
        "price": 199.99,
        "discount": 5.0,
        "image": "https://example.com/images/kids-hoodie.png",
        "bestSelling": true,
        "outOfStock": false,
        "newIn": true,
        "size": "10Y",
        "color": "Red",
        "audience": "kids",
        "rating": 4.7,
        "review": [
          {
            "id": "rev_kids_01",
            "userId": "user_402",
            "productId": "prod_kids_01",
            "rating": 5,
            "comment": "My kid loved it.",
            "createdAt": "2025-01-01T14:00:00",
            "images": "",
          },
        ],
      },
      {
        "id": "prod_kids_02",
        "title": "Kids Joggers",
        "price": 149.99,
        "discount": 0.0,
        "image": "https://example.com/images/kids-joggers.png",
        "bestSelling": false,
        "outOfStock": false,
        "newIn": false,
        "size": "8Y",
        "color": "Gray",
        "audience": "kids",
        "rating": 4.4,
        "review": [],
      },
    ],
  },

  // --------------------------------------------------------
  // CATEGORY 4: SHOES
  // --------------------------------------------------------
  {
    "id": "cat_shoes",
    "image": "https://example.com/images/shoes-category.png",
    "name": "Shoes",
    "products": [
      {
        "id": "prod_shoe_01",
        "title": "Running Sneakers",
        "price": 699.99,
        "discount": 10.0,
        "image": "https://example.com/images/running-sneakers.png",
        "bestSelling": true,
        "outOfStock": false,
        "newIn": true,
        "size": "42",
        "color": "White",
        "audience": "man",
        "rating": 4.9,
        "review": [
          {
            "id": "rev_shoe_01",
            "userId": "user_512",
            "productId": "prod_shoe_01",
            "rating": 5,
            "comment": "Amazing comfort for running.",
            "createdAt": "2024-11-12T09:00:00",
            "images": "",
          },
        ],
      },
    ],
  },

  // --------------------------------------------------------
  // CATEGORY 5: ACCESSORIES
  // --------------------------------------------------------
  {
    "id": "cat_accessories",
    "image": "https://example.com/images/accessories-category.png",
    "name": "Accessories",
    "products": [
      {
        "id": "prod_acc_01",
        "title": "Leather Wallet",
        "price": 120.00,
        "discount": 0.0,
        "image": "https://example.com/images/wallet.png",
        "bestSelling": false,
        "outOfStock": false,
        "newIn": false,
        "size": "One Size",
        "color": "Brown",
        "audience": "man",
        "rating": 4.5,
        "review": [],
      },
      {
        "id": "prod_acc_02",
        "title": "Women Handbag",
        "price": 350.00,
        "discount": 10.0,
        "image": "https://example.com/images/handbag.png",
        "bestSelling": true,
        "outOfStock": false,
        "newIn": true,
        "size": "One Size",
        "color": "Beige",
        "audience": "women",
        "rating": 4.8,
        "review": [],
      },
    ],
  },

  // --------------------------------------------------------
  // CATEGORY 6: SPORTSWEAR
  // --------------------------------------------------------
  {
    "id": "cat_sports",
    "image": "https://example.com/images/sports-category.png",
    "name": "Sportswear",
    "products": [
      {
        "id": "prod_sport_01",
        "title": "Gym Compression Shirt",
        "price": 250.00,
        "discount": 0.0,
        "image": "https://example.com/images/compression-shirt.png",
        "bestSelling": true,
        "outOfStock": false,
        "newIn": true,
        "size": "L",
        "color": "Black",
        "audience": "man",
        "rating": 4.6,
        "review": [],
      },
    ],
  },
];

class FirebaseSeeder {
  static Future<void> uploadCategories() async {
    try {
      FirebaseFirestore _firestore = FirebaseFirestore.instance;
      for (var category in dummyCategories) {
        await _firestore
            .collection('categories')
            .doc(category["id"])
            .set(category);

        print("✔ Uploaded category: ${category["name"]}");
      }

      print("🔥 All dummy categories uploaded successfully!");
    } catch (e) {
      print("❌ Error uploading data: $e");
    }
  }
}
