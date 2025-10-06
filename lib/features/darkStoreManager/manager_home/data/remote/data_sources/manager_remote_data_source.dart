import 'dart:async';

import 'package:http/http.dart' as http;
import 'package:makalatura/core/constants/apis.dart';
import 'package:makalatura/core/network/http_client.dart';
import 'package:makalatura/core/services/token_service.dart';

// bu turdigi request va responselar
// best practise emas, shunga
// chopper yoki Retrofit ishlatishni ko'rib chiqin
// xolodilnik app da chopperdan foydalanilgan

class StoreManagerRemoteDataSource {
  final ITokenService _tokenService;
  final IHttpClient _client;

  StoreManagerRemoteDataSource({
    required ITokenService tokenService,
    required IHttpClient client,
  }) : _tokenService = tokenService,
       _client = client;

  Future<http.Response> getManagerData() async {
    return _tokenService.makeAuthenticatedRequest((token) async {
      final headers = {
        'accept': 'application/json',
        'Authorization': 'Bearer $token',
      };

      final response = await _client.get(
        '$baseUrl/api/v1/warehouse/test/dm/2',
        headers: headers,
      );

      return response;
    });
  }
}
