class Weather{

  final String cityName;
  final String description;
  final int humidity;
  final double windSpeed;
  final double temperature;
  final int sunrise;

  final int sunset;

  Weather({required  this.cityName,required this.description,required this.humidity,required this.windSpeed,required this.temperature,required this.sunrise,required this.sunset });


  factory Weather.fromJson(Map<String,dynamic> json){
    return Weather(
        cityName: json['name'],
        description: json['weather'][0]['description'], // ✅ Right

      //description: json['weather']['description'],
        humidity: json['main']['humidity'],
        sunrise: json['sys']['sunrise'],
        sunset: json['sys']['sunset'],
        temperature: json['main']['temp'],// -273.15 ,
        windSpeed: json['wind']['speed'].toDouble(),
    );

  }
}