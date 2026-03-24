class CreditCard {
  String holderName;
  String cardNumber;
  String cardType;
  String expiryMonth;
  String expiryYear;
  String cvv;
  String pin;
  String zipCode;
  bool isFavorite;

  CreditCard({
    required this.holderName,
    required this.cardNumber,
    required this.cardType,
    required this.expiryMonth,
    required this.expiryYear,
    required this.cvv,
    required this.pin,
    required this.zipCode,
    this.isFavorite = false,
  });


  factory CreditCard.fromJson(Map<String, dynamic> json) {
    return CreditCard(
      holderName: json['holderName'] ?? '',
      cardNumber: json['cardNumber'] ?? '',
      cardType: json['cardType'] ?? '',
      expiryMonth: json['expiryMonth'] ?? '',
      expiryYear: json['expiryYear'] ?? '',
      cvv: json['cvv'] ?? '',
      pin: json['pin'] ?? '',
      zipCode: json['zipCode'] ?? '',
      isFavorite: json['isFavorite'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'holderName': holderName,
      'cardNumber': cardNumber,
      'cardType': cardType,
      'expiryMonth': expiryMonth,
      'expiryYear': expiryYear,
      'cvv': cvv,
      'pin': pin,
      'zipCode': zipCode,
      'isFavorite': isFavorite,
    };
  }
}