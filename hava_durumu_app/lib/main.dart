import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hava_durumu_app/models/city.dart';
import 'package:hava_durumu_app/models/weather_data.dart';
import 'package:hava_durumu_app/services/weather_service.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Yataya dönmeyi kapat - sadece dikey mod
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hava Durumu',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.transparent,
        colorScheme: const ColorScheme.light(
          primary: Color(0xFF6C63FF),
          secondary: Color(0xFF8E7CFF),
          surface: Color(0xFF5B5F97),
        ),
      ),
      home: const MainScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  City? selectedCity;
  String searchQuery = '';
  bool isSearching = false;
  WeatherData? weatherData;
  bool isLoading = false;
  String? errorMessage;
  List<City> searchResults = [];

  // Türkiye şehirlerini ara (sabit liste)
  void _searchTurkishCities(String query) {
    if (query.length < 2) {
      setState(() {
        searchResults = [];
      });
      return;
    }

    final results = WeatherService.searchTurkishCities(query);
    setState(() {
      searchResults = results;
    });
  }

  // Şehir seçim ekranı
  Widget _buildCitySelectionScreen() {
    return Column(
      children: [
        // Şehir Arama Alanı
        TextField(
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            hintText: 'Şehir ara...',
            hintStyle: const TextStyle(color: Colors.white70),
            filled: true,
            fillColor: Colors.white24,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            prefixIcon: const Icon(Icons.search, color: Colors.white),
            suffixIcon: searchQuery.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.clear, color: Colors.white),
                    onPressed: () {
                      setState(() {
                        searchQuery = '';
                      });
                    },
                  )
                : null,
          ),
          onChanged: (value) {
            setState(() {
              searchQuery = value;
              isSearching = value.isNotEmpty;
            });
            _searchTurkishCities(value);
          },
        ),
        
        const SizedBox(height: 20),
        
        // Şehir Listesi
        Expanded(
          child: isSearching
              ? searchResults.isEmpty
                  ? searchQuery.isEmpty
                      ? const Center(
                          child: Text(
                            'Şehir aramak için yukarıdaki kutucuğa yazın',
                            style: TextStyle(color: Colors.white70),
                          ),
                        )
                      : const Center(
                          child: Text(
                            'Şehir bulunamadı',
                            style: TextStyle(color: Colors.white70),
                          ),
                        )
                  : ListView.builder(
                      itemCount: searchResults.length,
                      itemBuilder: (context, index) {
                        final city = searchResults[index];
                        return Container(
                          margin: const EdgeInsets.only(bottom: 8),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.2),
                            ),
                          ),
                          child: ListTile(
                            leading: const Icon(Icons.location_city, color: Colors.white),
                            title: Text(
                              city.name,
                              style: const TextStyle(color: Colors.white, fontSize: 16),
                            ),
                            subtitle: Text(
                              '${city.region} - Plaka: ${city.plateCode}',
                              style: const TextStyle(color: Colors.white70),
                            ),
                            onTap: () async {
                              setState(() {
                                selectedCity = city;
                                isSearching = false;
                                searchQuery = '';
                                searchResults = [];
                                isLoading = true;
                                errorMessage = null;
                              });
                              
                              // API'den hava durumu verilerini çek
                              final weather = await WeatherService.getWeatherByCityName(city.name);
                              
                              if (mounted) {
                                setState(() {
                                  weatherData = weather;
                                  isLoading = false;
                                  if (weather == null) {
                                    errorMessage = 'Hava durumu verisi alınamadı';
                                  }
                                });
                              }
                            },
                          ),
                        );
                      },
                    )
              : const Center(
                  child: Text(
                    'Şehir aramak için yukarıdaki kutucuğa yazın',
                    style: TextStyle(color: Colors.white70),
                  ),
                ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF3B82F6), Color(0xFF6C63FF), Color(0xFF9C8CFC)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: isSearching
              ? IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () {
                    setState(() {
                      isSearching = false;
                      searchQuery = '';
                    });
                  },
                )
              : null,
          title: const Text(
            'Hava Durumu',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
            ),
          ),
          centerTitle: true,
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                // Şehir Seçimi Kartı
                Expanded(
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.2),
                      ),
                    ),
                    child: selectedCity == null
                        ? _buildCitySelectionScreen()
                        : WeatherContent(
                            city: selectedCity!,
                            weatherData: weatherData,
                            isLoading: isLoading,
                            errorMessage: errorMessage,
                            onCityChange: () {
                              setState(() {
                                selectedCity = null;
                                isSearching = true;
                                searchQuery = '';
                                searchResults = [];
                              });
                            },
                          ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class WeatherContent extends StatelessWidget {
  final City city;
  final WeatherData? weatherData;
  final bool isLoading;
  final String? errorMessage;
  final VoidCallback onCityChange;

  const WeatherContent({
    super.key, 
    required this.city,
    this.weatherData,
    required this.onCityChange,
    this.isLoading = false,
    this.errorMessage,
  });

  @override
  Widget build(BuildContext context) {
    // Loading durumu
    if (isLoading) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
            ),
            SizedBox(height: 16),
            Text(
              'Hava durumu yükleniyor...',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
              ),
            ),
          ],
        ),
      );
    }

    // Hata durumu
    if (errorMessage != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline,
              color: Colors.red,
              size: 64,
            ),
            const SizedBox(height: 16),
            Text(
              errorMessage!,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                // Şehir seçimine geri dön
                Navigator.of(context).pop();
              },
              child: const Text('Tekrar Dene'),
            ),
          ],
        ),
      );
    }

    // Veri yoksa varsayılan gösterim
    if (weatherData == null) {
      return const Center(
        child: Text(
          'Hava durumu verisi bulunamadı',
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
          ),
        ),
      );
    }

    return SingleChildScrollView(
      child: Column(
        children: [
          // Şehir ve Sıcaklık - Tek Widget
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.3),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.1),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              children: [
                // Üst: Şehir Şeridi
                Row(
                  children: [
                    const Icon(Icons.location_on, color: Colors.white, size: 18),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '${city.name}, ${city.region}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: onCityChange,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text(
                          'Şehir Değiştir',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 20),
                
                // Alt: Sıcaklık ve İkon
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Sol taraf: Sıcaklık
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${weatherData!.temperatureCelsius.round()}°',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 48,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            WeatherService.translateWeatherMain(weatherData!.main),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    // Sağ taraf: İkon ve Saat
                    Column(
                      children: [
                        _getWeatherIcon(weatherData!.icon),
                        const SizedBox(height: 8),
                        Text(
                          DateTime.now().toString().substring(11, 16),
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 20),
          
          // 4'lü Kartlar - Ayrı Widget'lar
          Column(
            children: [
                // İlk Satır: Nem ve Rüzgar
                Row(
                  children: [
                    // Nem Kartı
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.3),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.1),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.blue.withValues(alpha: 0.3),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(
                                Icons.water_drop,
                                color: Color(0xFF1E40AF), // Daha koyu mavi
                                size: 24,
                              ),
                            ),
                            const SizedBox(height: 12),
                            const Text(
                              'Nem',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${weatherData!.humidity}%',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    
                    const SizedBox(width: 16),
                    
                    // Rüzgar Kartı
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.3),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.1),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.green.withValues(alpha: 0.3),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(
                                Icons.air,
                                color: Color(0xFF166534), // Daha koyu yeşil
                                size: 24,
                              ),
                            ),
                            const SizedBox(height: 12),
                            const Text(
                              'Rüzgar',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${weatherData!.windSpeedKmh.toStringAsFixed(1)} km/h',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 20),
                
                // İkinci Satır: Hissedilen ve Yağış
                Row(
                  children: [
                    // Hissedilen Sıcaklık
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.3),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.1),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.orange.withValues(alpha: 0.3),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(
                                Icons.thermostat,
                                color: Color(0xFFEA580C), // Daha koyu turuncu
                                size: 24,
                              ),
                            ),
                            const SizedBox(height: 12),
                            const Text(
                              'Hissedilen',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${weatherData!.feelsLikeCelsius.round()}°',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    
                    const SizedBox(width: 16),
                    
                    // Yağış
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.3),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.1),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.cyan.withValues(alpha: 0.3),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(
                                Icons.water_drop_outlined,
                                color: Color(0xFF0E7490), // Daha koyu cyan
                                size: 24,
                              ),
                            ),
                            const SizedBox(height: 12),
                            const Text(
                              'Yağış',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              weatherData!.hasPrecipitation 
                                  ? '${weatherData!.totalPrecipitation.toStringAsFixed(1)} mm/h'
                                  : 'Yok',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ],
      ),
    );
  }

  // Hava durumu ikonunu döndür
  Widget _getWeatherIcon(String iconCode) {
    IconData iconData;
    Color iconColor;
    
    switch (iconCode.substring(0, 2)) {
      case '01': // clear sky
        iconData = Icons.wb_sunny;
        iconColor = Colors.amber;
        break;
      case '02': // few clouds
      case '03': // scattered clouds
        iconData = Icons.wb_cloudy;
        iconColor = Colors.grey;
        break;
      case '04': // broken clouds
        iconData = Icons.cloud;
        iconColor = Colors.grey;
        break;
      case '09': // shower rain
      case '10': // rain
        iconData = Icons.grain;
        iconColor = Colors.blue;
        break;
      case '11': // thunderstorm
        iconData = Icons.flash_on;
        iconColor = Colors.purple;
        break;
      case '13': // snow
        iconData = Icons.ac_unit;
        iconColor = Colors.white;
        break;
      case '50': // mist
        iconData = Icons.blur_on;
        iconColor = Colors.grey;
        break;
      default:
        iconData = Icons.wb_sunny;
        iconColor = Colors.amber;
    }
    
    return Icon(
      iconData,
      color: iconColor,
      size: 80,
    );
  }
}