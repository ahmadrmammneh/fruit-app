class ShippingAddressEntity {
  String? name;
  String? address;
  String? phone;
  String? city;
  String? state;
  String? email;
  String? floor;

  ShippingAddressEntity({
    this.name,
    this.address,
    this.floor,
    this.phone,
    this.city,
    this.state,
    this.email,
  });

  @override
  String toString() {
    return '$address $floor $city';
  }
}
