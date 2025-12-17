
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/launch_model.dart';

class LaunchDetailScreen extends StatelessWidget {
  final Launch launch;

  const LaunchDetailScreen({super.key, required this.launch});

  Future<void> _launchUrl(String url) async {
    if (!await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    final dateFormatter = DateFormat('dd.MM.yyyy HH:mm');
    final formattedDate = dateFormatter.format(launch.dateUtc);
    final statusColor = launch.success == true ? Colors.green : Colors.red;
    final statusText = launch.success == true ? 'Успешный' : 'Неудачный';

    return Scaffold(
      appBar: AppBar(
        title: Text(launch.name),
        backgroundColor: Colors.blueGrey,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Основная информация
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blueGrey[50],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Полет №${launch.flightNumber}',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: Colors.blueGrey[700],
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Дата запуска: $formattedDate UTC',
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Container(
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                          color: statusColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Статус: $statusText',
                        style: TextStyle(
                          fontSize: 16,
                          color: statusColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            
            // Описание миссии
            if (launch.details != null)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Описание миссии',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    launch.details!,
                    style: const TextStyle(fontSize: 16, height: 1.5),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            
            // Фотографии
            if (launch.links.flickr.original.isNotEmpty)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Фотографии запуска',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 200,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: launch.links.flickr.original.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(right: 10.0),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: SizedBox(
                              width: 250,
                              child: CachedNetworkImage(
                                imageUrl: launch.links.flickr.original[index],
                                fit: BoxFit.cover,
                                placeholder: (context, url) => Container(
                                  color: Colors.grey[300],
                                  child: const Center(child: CircularProgressIndicator()),
                                ),
                                errorWidget: (context, url, error) => Container(
                                  color: Colors.grey[200],
                                  child: const Center(
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(Icons.error_outline, color: Colors.red, size: 40),
                                        SizedBox(height: 8),
                                        Text('Ошибка загрузки', textAlign: TextAlign.center),
                                      ],
                                    ),
                                  ),
                                ),
                              )
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            
            // Ссылки
            const Text(
              'Полезные ссылки',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            _buildLinkButton(
              context,
              Icons.play_circle_outline,
              'Смотреть трансляцию',
              launch.links.webcast,
            ),
            const SizedBox(height: 10),
            _buildLinkButton(
              context,
              Icons.article_outlined,
              'Статья о запуске',
              launch.links.article,
            ),
            const SizedBox(height: 10),
            _buildLinkButton(
              context,
              Icons.info_outline,
              'Wikipedia',
              launch.links.wikipedia,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLinkButton(BuildContext context, IconData icon, String label, String? url) {
    if (url == null || url.isEmpty) {
      return Container();
    }
    
    return ElevatedButton(
      onPressed: () => _launchUrl(url),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blueGrey[100],
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        minimumSize: const Size(double.infinity, 0),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.blueGrey[800]),
          const SizedBox(width: 10),
          Text(
            label,
            style: TextStyle(
              color: Colors.blueGrey[800],
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}