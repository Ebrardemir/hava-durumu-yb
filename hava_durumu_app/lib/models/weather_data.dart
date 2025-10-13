class WeatherData {
  final String cityName;
  final String country;
  final double temperature;
  final String description;
  final String main;
  final int humidity;
  final double windSpeed;
  final int windDirection;
  final int pressure;
  final int visibility;
  final double rain1h;
  final double snow1h;
  final double feelsLike;
  final int sunrise;
  final int sunset;
  final String icon;

  WeatherData({
    required this.cityName,
    required this.country,
    required this.temperature,
    required this.description,
    required this.main,
    required this.humidity,
    required this.windSpeed,
    required this.windDirection,
    required this.pressure,
    required this.visibility,
    required this.rain1h,
    required this.snow1h,
    required this.feelsLike,
    required this.sunrise,
    required this.sunset,
    required this.icon,
  });

  factory WeatherData.fromJson(Map<String, dynamic> json) {
    return WeatherData(
      cityName: json['name'] ?? '',
      country: json['sys']['country'] ?? '',
      temperature: (json['main']['temp'] ?? 0).toDouble(),
      description: json['weather'][0]['description'] ?? '',
      main: json['weather'][0]['main'] ?? '',
      humidity: json['main']['humidity'] ?? 0,
      windSpeed: (json['wind']['speed'] ?? 0).toDouble(),
      windDirection: json['wind']['deg'] ?? 0,
      pressure: json['main']['pressure'] ?? 0,
      visibility: json['visibility'] ?? 0,
      rain1h: json['rain'] != null ? (json['rain']['1h'] ?? 0).toDouble() : 0.0,
      snow1h: json['snow'] != null ? (json['snow']['1h'] ?? 0).toDouble() : 0.0,
      feelsLike: (json['main']['feels_like'] ?? 0).toDouble(),
      sunrise: json['sys']['sunrise'] ?? 0,
      sunset: json['sys']['sunset'] ?? 0,
      icon: json['weather'][0]['icon'] ?? '01d',
    );
  }

  // Sıcaklığı Celsius'a çevir (units=metric kullandığımız için zaten Celsius)
  double get temperatureCelsius => temperature;
  
  // Hissedilen sıcaklığı Celsius'a çevir (units=metric kullandığımız için zaten Celsius)
  double get feelsLikeCelsius => feelsLike;
  
  // Rüzgar hızını km/h'ye çevir
  double get windSpeedKmh => windSpeed * 3.6;
  
  // Rüzgar yönünü metin olarak döndür
  String get windDirectionText {
    if (windDirection == 0 || windDirection == 360) return 'K';
    if (windDirection < 45) return 'KKD';
    if (windDirection < 90) return 'KD';
    if (windDirection < 135) return 'DKD';
    if (windDirection < 180) return 'D';
    if (windDirection < 225) return 'DGD';
    if (windDirection < 270) return 'GD';
    if (windDirection < 315) return 'GGD';
    return 'G';
  }
  
  // Görüş mesafesini km'ye çevir
  double get visibilityKm => visibility / 1000.0;
  
  // Basıncı hPa'ya çevir
  double get pressureHpa => pressure.toDouble();
  
  // Toplam yağış miktarı (yağmur + kar)
  double get totalPrecipitation => rain1h + snow1h;
  
  // Yağış tipi
  String get precipitationType {
    if (snow1h > 0) return 'Kar';
    if (rain1h > 0) return 'Yağmur';
    return 'Yok';
  }
  
  // Yağış var mı kontrolü
  bool get hasPrecipitation => rain1h > 0 || snow1h > 0;
  
  // Gün doğumu zamanını formatla
  String get sunriseTime {
    final date = DateTime.fromMillisecondsSinceEpoch(sunrise * 1000);
    return '${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
  }
  
  // Gün batımı zamanını formatla
  String get sunsetTime {
    final date = DateTime.fromMillisecondsSinceEpoch(sunset * 1000);
    return '${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
  }
  
  // Hava durumu ikonunu al
  String get weatherIconUrl => 'https://openweathermap.org/img/wn/$icon@2x.png';
}
