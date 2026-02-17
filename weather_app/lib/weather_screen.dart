import 'dart:convert';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:weather_app/additional_info.dart';
import 'package:weather_app/api.dart';
import 'package:weather_app/hourly_forecast_item.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';

class WeatherScreen extends StatefulWidget {
  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  bool isLoading = false;
  double temp = 0;
  String cityName = "Chicago";

  late Future<Map<String, dynamic>> currentWeather;
  Future<Map<String, dynamic>> getCurrentWeather() async {
    try {
      setState(() {
        isLoading = true;
      });

      final res = await http.get(
        Uri.parse(
          "https://api.openweathermap.org/data/2.5/forecast?q=$cityName,us&APPID=$openWeatherAPIKey",
        ),
      );

      final data = jsonDecode(res.body);

      if (data['cod'] != '200') {
        // throw data['message'];
        throw "An Unexpected error occured";
      }
      // setState(() {
      //   temp = data['list'][0]['main']['temp'];
      //   isLoading = false;
      // });
      // print(temp);
      return data;
    } catch (e) {
      throw e.toString();
    }
  }

  @override
  void initState() {
    super.initState();
    getCurrentWeather();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Weather app ",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () {
              setState(() {});
            },
            icon: Icon(Icons.refresh),
          ),
        ],
      ),
      body:
      // isLoading ? const Center(child: CircularProgressIndicator()) :
      FutureBuilder(
        future: getCurrentWeather(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator.adaptive());
          }
          if (snapshot.hasError) {
            return Padding(
              padding: const EdgeInsets.all(32),
              child: Center(child: Text(snapshot.error.toString())),
            );
          }
          final data = snapshot.data!;
          final currentWeather = data['list'][0];
          final temp = currentWeather['main']['temp'] - 273.15;
          final tempRounded = temp.round();
          final currentSky = currentWeather['weather'][0]['main'];
          final feels = currentWeather['main']['feels_like'] - 273.15;
          final feelsRounded = feels.round();

          final humidity = currentWeather['main']['humidity'];
          final wind = currentWeather['wind']['speed'];
          final pressure = currentWeather['main']['pressure'];

          String capitalizeEachWord(String text) {
            return text
                .split(' ')
                .map((word) => word[0].toUpperCase() + word.substring(1))
                .join(' ');
          }

          return Padding(
            padding: const EdgeInsets.all(16),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: double.infinity,
                  child: BackdropFilter(
                    filter: ImageFilter.blur(),

                    child: Card(
                      elevation: 10,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),

                      // child: ClipRRect(
                      //   borderRadius: BorderRadius.circular(16),
                      //   child: BackdropFilter(
                      //     filter: ImageFilter.blur(
                      //       sigmaX: 10,
                      //       sigmaY: 10
                      //     )
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            Text(
                              '$tempRounded°C',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 35,
                              ),
                            ),
                            Icon(
                              currentSky == 'Clouds' || currentSky == 'Rain'
                                  ? Icons.cloud
                                  : Icons.sunny,
                              size: 60,
                            ),
                            Text(
                              capitalizeEachWord(currentSky),
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "Feels like $feelsRounded°C",
                              style: TextStyle(
                                fontSize: 15,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 20),
                //weather forcast
                Align(
                  alignment: Alignment.centerLeft,
                  child: const Text(
                    "Weather forecast",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ),
                // SizedBox(height: 5),
                // const Placeholder(fallbackHeight: 120),
                // SizedBox(height: 10),
                // SingleChildScrollView(
                //   scrollDirection: Axis.horizontal,
                //   child: Row(
                //     children: [
                //       for (int i = 0; i < 7; i++)
                //         HourlyWeather(
                //           time: DateFormat.jm().format(
                //             DateTime.parse(data['list'][i]['dt_txt']),
                //           ),

                //           icon: getWeatherIcon(
                //             data['list'][i]['weather'][0]['main'],
                //           ),

                //           temperature:
                //               data['list'][i]['main']['temp'].toString(),
                //         ),
                //     ],
                //   ),
                // ),
                SizedBox(
                  height: 120,
                  child: ListView.builder(
                    itemCount: 10,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      final hourlyForecast = data['list'][index + 1];
                      return HourlyWeather(
                        time: DateFormat.jm().format(
                          DateTime.parse(
                            hourlyForecast['dt_txt']),
                        ),
                        icon: getWeatherIcon(
                          hourlyForecast['weather'][0]['main'],
                        ),
                        temperature: hourlyForecast['main']['temp'].toString(),
                      );
                    },
                  ),
                ),

                //additional info
                // const Placeholder(fallbackHeight: 120),
                SizedBox(height: 16),
                const Text(
                  "Additional info",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    AdditionalInfo(
                      icon: Icons.water_drop,
                      title: "Humidity",
                      value: '$humidity',
                    ),
                    AdditionalInfo(
                      icon: Icons.air,
                      title: "Wind",
                      value: "$wind km/h",
                    ),
                    AdditionalInfo(
                      icon: Icons.beach_access,
                      title: "Pressure",
                      value: "$pressure hPa",
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

IconData getWeatherIcon(String weatherMain) {
  switch (weatherMain) {
    case 'Clouds':
    case 'Rain':
      return Icons.cloud;
    case 'Clear':
      return Icons.wb_sunny;
    case 'Snow':
      return Icons.ac_unit;
    case 'Thunderstorm':
      return Icons.flash_on;
    default:
      return Icons.wb_cloudy;
  }
}
