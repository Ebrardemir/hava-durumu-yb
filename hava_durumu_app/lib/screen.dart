class City {
  final int code;
  final String name;
  final String region;

  City({required this.code, required this.name, required this.region});
}

// Tüm şehir listesi
List<City> allCities = [
  City(code: 34, name: 'İstanbul', region: 'Marmara'),
  City(code: 06, name: 'Ankara', region: 'İç Anadolu'),
  City(code: 35, name: 'İzmir', region: 'Ege'),
  City(code: 16, name: 'Bursa', region: 'Marmara'),
  City(code: 07, name: 'Antalya', region: 'Akdeniz'),
  City(code: 01, name: 'Adana', region: 'Akdeniz'),
  City(code: 42, name: 'Konya', region: 'İç Anadolu'),
];
