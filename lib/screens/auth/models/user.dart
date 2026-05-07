class User {
  final String id;
  final String fullname;
  final String phone;
  final String address;


  User(this.id, {required this.fullname, required this.phone, required this.address});

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "fullname": fullname,
    
      "phone": phone,
      "address": address,
      
    };
  }

}