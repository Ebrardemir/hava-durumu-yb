class City {
  final String name;
  final String country;
  final String region;
  final String plateCode;

  City({
    required this.name,
    required this.country,
    required this.region,
    required this.plateCode,
  });
}

List<City> allCities = [
  City(
    name: 'İstanbul',
    country: 'Türkiye',
    region: 'Marmara',
    plateCode: '34',
  ),
  City(
    name: 'Ankara',
    country: 'Türkiye',
    region: 'İç Anadolu',
    plateCode: '06',
  ),
  City(name: 'İzmir', country: 'Türkiye', region: 'Ege', plateCode: '35'),
  City(name: 'Bursa', country: 'Türkiye', region: 'Marmara', plateCode: '16'),
  City(name: 'Antalya', country: 'Türkiye', region: 'Akdeniz', plateCode: '07'),
  City(name: 'Adana', country: 'Türkiye', region: 'Akdeniz', plateCode: '01'),
  City(
    name: 'Konya',
    country: 'Türkiye',
    region: 'İç Anadolu',
    plateCode: '42',
  ),
];
