class Location {
  final double lat;
  final double lng;

  const Location({required this.lat, required this.lng});

  factory Location.fromJson(Map<String, dynamic> json) =>
      Location(lat: json['lat'], lng: json['lng']);

  Map<String, dynamic> toJson() => {"lat": lat, "lng": lng};
}

class Spa {
  final String id;
  final String name;
  final String description;
  final String address;
  final Location location; // lat, lng
  final Map<String, String> openHours; // ví dụ: {"mon": "09:00-20:00"}
  final String logo;
  final List<String> images;
  final double rating;
  final int reviewCount;
  final String ownerId;
  final List<String> serviceIds; // tham chiếu service

  const Spa({
    required this.id,
    required this.name,
    required this.description,
    required this.address,
    required this.location,
    required this.openHours,
    required this.logo,
    required this.images,
    required this.rating,
    required this.reviewCount,
    required this.ownerId,
    required this.serviceIds,
  });
}

final List<Spa> mockSpas = [
  Spa(
    id: 'spa1',
    name: 'Rose Spa',
    logo: 'https://picsum.photos/200?random=1',
    rating: 4.8,
    description: 'Massage toàn thân giúp thư giãn và giảm căng thẳng',
    address: 'Long Thành, Bình Dương',
    location: Location(lat: 11.1066437, lng: 106.5995847),
    openHours: {'Mon-Fri': '9:00-21:00', 'Sat-Sun': '10:00-20:00'},
    images: [
      'https://picsum.photos/200?random=101',
      'https://picsum.photos/200?random=102',
    ],
    reviewCount: 44,
    ownerId: 'owner1',
    serviceIds: ['svc1', 'svc2'],
  ),
  Spa(
    id: 'spa2',
    name: 'Sunny Beauty',
    logo: 'https://picsum.photos/200?random=2',
    rating: 4.7,
    description: 'Spa cao cấp với đội ngũ nhân viên tay nghề cao',
    address: 'Quận 1, TP.HCM',
    location: Location(lat: 11.1766437, lng: 106.6795847),
    openHours: {'Mon-Fri': '8:00-22:00', 'Sat-Sun': '9:00-21:00'},
    images: [
      'https://picsum.photos/200?random=103',
      'https://picsum.photos/200?random=104',
    ],
    reviewCount: 50,
    ownerId: 'owner2',
    serviceIds: ['svc3', 'svc4', 'svc5', 'svc6'],
  ),
  Spa(
    id: 'spa3',
    name: 'Harmony Spa',
    logo: 'https://picsum.photos/200?random=3',
    rating: 4.5,
    description: 'Dịch vụ đa dạng, giá cả hợp lý',
    address: 'Quận 3, TP.HCM',
    location: Location(lat: 11.1466437, lng: 106.5595847),
    openHours: {'Mon-Fri': '9:00-20:00', 'Sat-Sun': '10:00-18:00'},
    images: [
      'https://picsum.photos/200?random=105',
      'https://picsum.photos/200?random=106',
    ],
    reviewCount: 30,
    ownerId: 'owner3',
    serviceIds: ['svc7', 'svc8', 'svc9'],
  ),
];
