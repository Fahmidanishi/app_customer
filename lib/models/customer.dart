class Customer {
  final String name;
  final String? email;
  final String? phone;
  final String? imagePath;

  Customer({
    required this.name,
    this.email,
    this.phone,
    this.imagePath,
  });

  factory Customer.fromJson(Map<String, dynamic> json) {
    return Customer(
      name: json['Name'] ?? '',
      email: json['Email'],
      phone: json['Phone'],
      imagePath: json['ImagePath'],
    );
  }
}
