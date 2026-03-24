class Identity {
  final String firstName;
  final String lastName;
  final String gender;
  final String birthDate;
  final String occupation;
  final String company;
  final String department;
  final String jobTitle;
  final String address;
  final String email;
  final String cellPhone;
  final bool isFavorite;

  Identity({
    required this.firstName,
    required this.lastName,
    required this.gender,
    required this.birthDate,
    required this.occupation,
    required this.company,
    required this.department,
    required this.jobTitle,
    required this.address,
    required this.email,
    required this.cellPhone,
    this.isFavorite = false,
  });

  String get fullName => '$firstName $lastName';

  Identity copyWith({
    String? firstName,
    String? lastName,
    String? gender,
    String? birthDate,
    String? occupation,
    String? company,
    String? department,
    String? jobTitle,
    String? address,
    String? email,
    String? cellPhone,
    bool? isFavorite,
  }) {
    return Identity(
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      gender: gender ?? this.gender,
      birthDate: birthDate ?? this.birthDate,
      occupation: occupation ?? this.occupation,
      company: company ?? this.company,
      department: department ?? this.department,
      jobTitle: jobTitle ?? this.jobTitle,
      address: address ?? this.address,
      email: email ?? this.email,
      cellPhone: cellPhone ?? this.cellPhone,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}