import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:myportofolio_mobile/models/experience.dart';
import 'package:myportofolio_mobile/services/api_client.dart';

void main() {
  const baseUrl = 'https://example.test';
  const path = '/api/v1/experiences/';
  final experience = Experience(
    id: 'local-id',
    title: 'Tutor',
    organization: 'Fasilkom UI',
    description: 'Mengajar kalkulus',
    startedAt: DateTime(2026, 1, 2),
  );
  final serverEntry = {
    'id': 'server-id',
    'title': 'Tutor',
    'organization': 'Fasilkom UI',
    'description': 'Mengajar kalkulus',
    'category': 'full-time',
    'category_display': 'Full-Time',
    'image': '/media/experience/tutor.jpg',
    'started_at': '2026-01-02',
    'ended_at': null,
  };

  test('GET publik membaca daftar Experience tanpa token', () async {
    final api = ApiClient(
      baseUrl: baseUrl,
      client: MockClient((request) async {
        expect(request.method, 'GET');
        expect(request.url, Uri.parse('$baseUrl$path'));
        expect(request.headers['authorization'], isNull);
        return http.Response(jsonEncode([serverEntry]), 200);
      }),
    );

    final entry = (await api.getExperiences()).single;
    expect(entry.id, 'server-id');
    expect(entry.startedAt, DateTime(2026, 1, 2));
    expect(entry.endedAt, isNull);
    expect(entry.categoryDisplay, 'Full-Time');
    expect(entry.image, '/media/experience/tutor.jpg');
  });

  test('POST mengirim token dan JSON sesuai kontrak Experience', () async {
    final api = ApiClient(
      baseUrl: baseUrl,
      client: MockClient((request) async {
        expect(request.method, 'POST');
        expect(request.url, Uri.parse('$baseUrl$path'));
        expect(request.headers['authorization'], 'Token test-token');
        expect(jsonDecode(request.body), {
          'title': 'Tutor',
          'organization': 'Fasilkom UI',
          'description': 'Mengajar kalkulus',
          'category': 'full-time',
          'started_at': '2026-01-02',
          'ended_at': null,
          'thumbnail': null,
        });
        return http.Response(jsonEncode(serverEntry), 201);
      }),
    );

    final created = await api.createExperience(experience, token: 'test-token');
    expect(created.id, 'server-id');
    expect(created.title, 'Tutor');
  });

  for (final status in [401, 403]) {
    test('POST dengan respons $status melempar ApiException', () async {
      final api = ApiClient(
        baseUrl: baseUrl,
        client: MockClient((_) async => http.Response('{}', status)),
      );

      await expectLater(
        api.createExperience(experience, token: 'test-token'),
        throwsA(
          isA<ApiException>().having((e) => e.statusCode, 'status', status),
        ),
      );
    });
  }
}
