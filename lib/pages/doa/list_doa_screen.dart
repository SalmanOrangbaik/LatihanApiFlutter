import 'package:belajar/models/doa_model.dart';
import 'package:belajar/pages/doa/detail_doa_screen.dart';
import 'package:belajar/services/doa_service.dart';
import 'package:flutter/material.dart';


class ListDoaScreen extends StatelessWidget {
  const ListDoaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      color: Colors.blueAccent,
      child: FutureBuilder<List<DoaModel>>(
        future: DoaService.listDoa(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text('Error: ${snapshot.error}'),
            );
          }

          final dataPost = snapshot.data ?? [];
          return ListView.builder(
            scrollDirection: Axis.vertical,
            itemCount: dataPost.length,
            itemBuilder: (context, items) {
              final data = dataPost[items];
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DoaDetailScreen(
                        id: data.id,
                        doa: data.doa,
                        ayat: data.ayat,
                        latin: data.latin,
                        artinya: data.artinya,
                      ),
                    ),
                  );
                },
                child: ListTile(
                  leading: Text(data.id),
                  title: Text(data.doa),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
