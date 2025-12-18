class Service2 {
  final String id;
  final String spaId;
  final String name;
  final String description;
  final int price;
  final int duration; // phút
  final String type; // single/combo
  final String category;
  final List<String> images;
  final bool isCombo;
  final List<String> comboItems;
  final double rating;
  final int reviewCount;

  const Service2({
    required this.id,
    required this.spaId,
    required this.name,
    required this.description,
    required this.price,
    required this.duration,
    required this.type,
    required this.category,
    required this.images,
    required this.isCombo,
    required this.comboItems,
    required this.rating,
    required this.reviewCount,
  });
}

final List<Service2> mockServices = [
  // Spa 1 services
  Service2(
    id: 'svc1',
    spaId: 'spa1',
    name: 'Massage toàn thân',
    description: 'Massage giúp thư giãn và giảm căng thẳng',
    price: 300000,
    duration: 60,
    type: 'single',
    category: 'massage',
    images: ['https://picsum.photos/200?random=11'],
    isCombo: false,
    comboItems: [],
    rating: 4.8,
    reviewCount: 20,
  ),
  Service2(
    id: 'svc2',
    spaId: 'spa1',
    name: 'Chăm sóc mặt',
    description: 'Làm sạch da và dưỡng ẩm',
    price: 250000,
    duration: 45,
    type: 'single',
    category: 'facial',
    images: ['https://picsum.photos/200?random=12'],
    isCombo: false,
    comboItems: [],
    rating: 4.7,
    reviewCount: 15,
  ),

  // Spa 2 services
  Service2(
    id: 'svc3',
    spaId: 'spa2',
    name: 'Massage chân',
    description: 'Massage giúp giảm mỏi chân',
    price: 150000,
    duration: 30,
    type: 'single',
    category: 'massage',
    images: ['https://picsum.photos/200?random=21'],
    isCombo: false,
    comboItems: [],
    rating: 4.5,
    reviewCount: 10,
  ),
  Service2(
    id: 'svc4',
    spaId: 'spa2',
    name: 'Combo thư giãn',
    description: 'Massage + facial + chăm sóc móng',
    price: 600000,
    duration: 120,
    type: 'combo',
    category: 'combo',
    images: ['https://picsum.photos/200?random=22'],
    isCombo: true,
    comboItems: ['svc3', 'svc5', 'svc6'],
    rating: 4.9,
    reviewCount: 5,
  ),
  Service2(
    id: 'svc5',
    spaId: 'spa2',
    name: 'Chăm sóc móng',
    description: 'Manicure & Pedicure',
    price: 200000,
    duration: 45,
    type: 'single',
    category: 'nail',
    images: ['https://picsum.photos/200?random=23'],
    isCombo: false,
    comboItems: [],
    rating: 4.6,
    reviewCount: 8,
  ),
  Service2(
    id: 'svc6',
    spaId: 'spa2',
    name: 'Hair Treatment',
    description: 'Dưỡng tóc chuyên sâu',
    price: 350000,
    duration: 90,
    type: 'single',
    category: 'hair',
    images: ['https://picsum.photos/200?random=24'],
    isCombo: false,
    comboItems: [],
    rating: 4.7,
    reviewCount: 12,
  ),

  // Spa 3 services
  Service2(
    id: 'svc7',
    spaId: 'spa3',
    name: 'Facial nâng cao',
    description: 'Điều trị da mặt chuyên sâu',
    price: 300000,
    duration: 60,
    type: 'single',
    category: 'facial',
    images: ['https://picsum.photos/200?random=31'],
    isCombo: false,
    comboItems: [],
    rating: 4.6,
    reviewCount: 18,
  ),
  Service2(
    id: 'svc8',
    spaId: 'spa3',
    name: 'Combo massage & facial',
    description: 'Massage toàn thân + chăm sóc mặt',
    price: 500000,
    duration: 100,
    type: 'combo',
    category: 'combo',
    images: ['https://picsum.photos/200?random=32'],
    isCombo: true,
    comboItems: ['svc7', 'svc9'],
    rating: 4.8,
    reviewCount: 12,
  ),
  Service2(
    id: 'svc9',
    spaId: 'spa3',
    name: 'Massage vai gáy',
    description: 'Giảm căng thẳng vùng vai gáy',
    price: 200000,
    duration: 30,
    type: 'single',
    category: 'massage',
    images: ['https://picsum.photos/200?random=33'],
    isCombo: false,
    comboItems: [],
    rating: 4.5,
    reviewCount: 9,
  ),
];
