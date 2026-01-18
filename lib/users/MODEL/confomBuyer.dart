class Confombuyer {
  final int cartId;
  // final int userId;
  final String productName;
  final double productPrice;
  final String productImage;
  final String buyerName;
  final String phoneNumber;
  final String address;
  final String place;
  final String pincode;
  final String state;
  final String city;
  final String paymentMethod;

  Confombuyer({
    required this.cartId,
    //required this.userId,
    required this.productName,
    required this.productPrice,
    required this.productImage,
    required this.buyerName,
    required this.phoneNumber,
    required this.address,
    required this.place,
    required this.pincode,
    required this.state,
    required this.city,
    required this.paymentMethod,
  });

  factory Confombuyer.fromJson(Map<String, dynamic> json) {
    return Confombuyer(
      cartId: int.parse(json['cart_id']),
      // userId: int.parse(json['user_id']),
      productName: json['product_name'],
      productPrice: double.parse(json['product_price']),
      productImage: json['product_image'],
      buyerName: json['buyer_name'],
      phoneNumber: json['phone_number'],
      address: json['address'],
      place: json['place'],
      pincode: json['pincode'],
      state: json['state'],
      paymentMethod: json['payment_method'],
      city: json['city'],
    );
  }
}
