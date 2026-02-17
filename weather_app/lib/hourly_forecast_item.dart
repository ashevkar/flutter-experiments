import "package:flutter/material.dart";


class HourlyWeather extends StatelessWidget {
  final String time;
  final IconData icon;
  final String temperature;
  
  const HourlyWeather({
    super.key,
    required this.time,
    required this.icon,
    required this.temperature,
    });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 10,
      child: Container(
        width: 100,
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(13)),
        child: Column(
          children: [
            Text(
              time,
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              maxLines: 1, //for overflow
              overflow: TextOverflow.ellipsis, //for overflow
            ),
            
            Icon(icon, size: 32),
            Text(temperature ),
          ],
        ),
      ),
    );
  }
}
