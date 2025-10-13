class City {
  final String name;
  final String country;
  final String region;
  final String plateCode;

  const City({
    required this.name,
    required this.country,
    required this.region,
    required this.plateCode,
  });
}

List<City> allCities = [
  // Marmara Bölgesi
  City(name: 'İstanbul', country: 'Türkiye', region: 'Marmara', plateCode: '34'),
  City(name: 'Ankara', country: 'Türkiye', region: 'İç Anadolu', plateCode: '06'),
  City(name: 'Bursa', country: 'Türkiye', region: 'Marmara', plateCode: '16'),
  City(name: 'Kocaeli', country: 'Türkiye', region: 'Marmara', plateCode: '41'),
  City(name: 'Sakarya', country: 'Türkiye', region: 'Marmara', plateCode: '54'),
  City(name: 'Tekirdağ', country: 'Türkiye', region: 'Marmara', plateCode: '59'),
  City(name: 'Edirne', country: 'Türkiye', region: 'Marmara', plateCode: '22'),
  City(name: 'Kırklareli', country: 'Türkiye', region: 'Marmara', plateCode: '39'),
  City(name: 'Balıkesir', country: 'Türkiye', region: 'Marmara', plateCode: '10'),
  City(name: 'Çanakkale', country: 'Türkiye', region: 'Marmara', plateCode: '17'),
  City(name: 'Yalova', country: 'Türkiye', region: 'Marmara', plateCode: '77'),
  
  // Ege Bölgesi
  City(name: 'İzmir', country: 'Türkiye', region: 'Ege', plateCode: '35'),
  City(name: 'Manisa', country: 'Türkiye', region: 'Ege', plateCode: '45'),
  City(name: 'Aydın', country: 'Türkiye', region: 'Ege', plateCode: '09'),
  City(name: 'Denizli', country: 'Türkiye', region: 'Ege', plateCode: '20'),
  City(name: 'Muğla', country: 'Türkiye', region: 'Ege', plateCode: '48'),
  City(name: 'Uşak', country: 'Türkiye', region: 'Ege', plateCode: '64'),
  City(name: 'Afyonkarahisar', country: 'Türkiye', region: 'Ege', plateCode: '03'),
  City(name: 'Kütahya', country: 'Türkiye', region: 'Ege', plateCode: '43'),
  
  // Akdeniz Bölgesi
  City(name: 'Antalya', country: 'Türkiye', region: 'Akdeniz', plateCode: '07'),
  City(name: 'Adana', country: 'Türkiye', region: 'Akdeniz', plateCode: '01'),
  City(name: 'Mersin', country: 'Türkiye', region: 'Akdeniz', plateCode: '33'),
  City(name: 'Hatay', country: 'Türkiye', region: 'Akdeniz', plateCode: '31'),
  City(name: 'Kahramanmaraş', country: 'Türkiye', region: 'Akdeniz', plateCode: '46'),
  City(name: 'Osmaniye', country: 'Türkiye', region: 'Akdeniz', plateCode: '80'),
  City(name: 'Isparta', country: 'Türkiye', region: 'Akdeniz', plateCode: '32'),
  City(name: 'Burdur', country: 'Türkiye', region: 'Akdeniz', plateCode: '15'),
  
  // İç Anadolu Bölgesi
  City(name: 'Konya', country: 'Türkiye', region: 'İç Anadolu', plateCode: '42'),
  City(name: 'Kayseri', country: 'Türkiye', region: 'İç Anadolu', plateCode: '38'),
  City(name: 'Sivas', country: 'Türkiye', region: 'İç Anadolu', plateCode: '58'),
  City(name: 'Eskişehir', country: 'Türkiye', region: 'İç Anadolu', plateCode: '26'),
  City(name: 'Kırıkkale', country: 'Türkiye', region: 'İç Anadolu', plateCode: '71'),
  City(name: 'Yozgat', country: 'Türkiye', region: 'İç Anadolu', plateCode: '66'),
  City(name: 'Aksaray', country: 'Türkiye', region: 'İç Anadolu', plateCode: '68'),
  City(name: 'Kırşehir', country: 'Türkiye', region: 'İç Anadolu', plateCode: '40'),
  City(name: 'Nevşehir', country: 'Türkiye', region: 'İç Anadolu', plateCode: '50'),
  City(name: 'Kaman', country: 'Türkiye', region: 'İç Anadolu', plateCode: '40'),
  City(name: 'Çankırı', country: 'Türkiye', region: 'İç Anadolu', plateCode: '18'),
  City(name: 'Çorum', country: 'Türkiye', region: 'İç Anadolu', plateCode: '19'),
  City(name: 'Amasya', country: 'Türkiye', region: 'İç Anadolu', plateCode: '05'),
  City(name: 'Tokat', country: 'Türkiye', region: 'İç Anadolu', plateCode: '60'),
  City(name: 'Samsun', country: 'Türkiye', region: 'Karadeniz', plateCode: '55'),
  City(name: 'Ordu', country: 'Türkiye', region: 'Karadeniz', plateCode: '52'),
  City(name: 'Giresun', country: 'Türkiye', region: 'Karadeniz', plateCode: '28'),
  City(name: 'Trabzon', country: 'Türkiye', region: 'Karadeniz', plateCode: '61'),
  City(name: 'Rize', country: 'Türkiye', region: 'Karadeniz', plateCode: '53'),
  City(name: 'Artvin', country: 'Türkiye', region: 'Karadeniz', plateCode: '08'),
  City(name: 'Gümüşhane', country: 'Türkiye', region: 'Karadeniz', plateCode: '29'),
  City(name: 'Bayburt', country: 'Türkiye', region: 'Karadeniz', plateCode: '69'),
  City(name: 'Kastamonu', country: 'Türkiye', region: 'Karadeniz', plateCode: '37'),
  City(name: 'Sinop', country: 'Türkiye', region: 'Karadeniz', plateCode: '57'),
  City(name: 'Zonguldak', country: 'Türkiye', region: 'Karadeniz', plateCode: '67'),
  City(name: 'Bartın', country: 'Türkiye', region: 'Karadeniz', plateCode: '74'),
  City(name: 'Karabük', country: 'Türkiye', region: 'Karadeniz', plateCode: '78'),
  City(name: 'Düzce', country: 'Türkiye', region: 'Karadeniz', plateCode: '81'),
  City(name: 'Bolu', country: 'Türkiye', region: 'Karadeniz', plateCode: '14'),
  
  // Doğu Anadolu Bölgesi
  City(name: 'Erzurum', country: 'Türkiye', region: 'Doğu Anadolu', plateCode: '25'),
  City(name: 'Erzincan', country: 'Türkiye', region: 'Doğu Anadolu', plateCode: '24'),
  City(name: 'Ağrı', country: 'Türkiye', region: 'Doğu Anadolu', plateCode: '04'),
  City(name: 'Kars', country: 'Türkiye', region: 'Doğu Anadolu', plateCode: '36'),
  City(name: 'Iğdır', country: 'Türkiye', region: 'Doğu Anadolu', plateCode: '76'),
  City(name: 'Ardahan', country: 'Türkiye', region: 'Doğu Anadolu', plateCode: '75'),
  City(name: 'Malatya', country: 'Türkiye', region: 'Doğu Anadolu', plateCode: '44'),
  City(name: 'Elazığ', country: 'Türkiye', region: 'Doğu Anadolu', plateCode: '23'),
  City(name: 'Tunceli', country: 'Türkiye', region: 'Doğu Anadolu', plateCode: '62'),
  City(name: 'Bingöl', country: 'Türkiye', region: 'Doğu Anadolu', plateCode: '12'),
  City(name: 'Muş', country: 'Türkiye', region: 'Doğu Anadolu', plateCode: '49'),
  City(name: 'Bitlis', country: 'Türkiye', region: 'Doğu Anadolu', plateCode: '13'),
  City(name: 'Van', country: 'Türkiye', region: 'Doğu Anadolu', plateCode: '65'),
  City(name: 'Hakkari', country: 'Türkiye', region: 'Doğu Anadolu', plateCode: '30'),
  
  // Güneydoğu Anadolu Bölgesi
  City(name: 'Gaziantep', country: 'Türkiye', region: 'Güneydoğu Anadolu', plateCode: '27'),
  City(name: 'Şanlıurfa', country: 'Türkiye', region: 'Güneydoğu Anadolu', plateCode: '63'),
  City(name: 'Diyarbakır', country: 'Türkiye', region: 'Güneydoğu Anadolu', plateCode: '21'),
  City(name: 'Mardin', country: 'Türkiye', region: 'Güneydoğu Anadolu', plateCode: '47'),
  City(name: 'Batman', country: 'Türkiye', region: 'Güneydoğu Anadolu', plateCode: '72'),
  City(name: 'Siirt', country: 'Türkiye', region: 'Güneydoğu Anadolu', plateCode: '56'),
  City(name: 'Şırnak', country: 'Türkiye', region: 'Güneydoğu Anadolu', plateCode: '73'),
  City(name: 'Kilis', country: 'Türkiye', region: 'Güneydoğu Anadolu', plateCode: '79'),
  City(name: 'Adıyaman', country: 'Türkiye', region: 'Güneydoğu Anadolu', plateCode: '02'),
];
