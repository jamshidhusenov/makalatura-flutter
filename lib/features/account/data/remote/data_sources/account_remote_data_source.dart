import 'dart:convert';
import 'dart:developer' as developer;

import 'package:http/http.dart' as http;
import 'package:makalatura/core/constants/apis.dart';
import 'package:makalatura/core/network/http_client.dart';
import 'package:makalatura/core/services/token_service.dart';

abstract class AccountRemoteDataSource {
  Future<http.Response> getAccountInfo();
  Future<http.Response> deleteCard();
  Future<http.Response> createCard(int cardNumber, String cardDate);
  Future<http.Response> verifyCard(int smsCode);
}

class AccountRemoteDataSourceImpl implements AccountRemoteDataSource {
  final ITokenService _tokenService;
  final IHttpClient _client;

  AccountRemoteDataSourceImpl({
    required ITokenService tokenService,
    required IHttpClient client,
  }) : _tokenService = tokenService,
       _client = client;

  @override
  Future<http.Response> getAccountInfo() async {
    return _tokenService.makeAuthenticatedRequest((token) async {
      final headers = {'Authorization': 'Bearer $token'};

      final response = await _client.get(
        '$baseUrl/api/v1/user/user-worker/profile/',
        headers: headers,
      );

      developer.log(
        "Get account info  status code ${response.statusCode} response: ${response.body}",
      );

      return response;
    });
  }

  @override
  Future<http.Response> deleteCard() async {
    return _tokenService.makeAuthenticatedRequest((token) async {
      final headers = {'Authorization': 'Bearer $token'};

      final response = await _client.delete(
        '$baseUrl/api/v1/payment/delivery-card/delete/',
        headers: headers,
      );

      return response;
    });
  }

  @override
  Future<http.Response> createCard(int cardNumber, String cardDate) async {
    return _tokenService.makeAuthenticatedRequest((token) async {
      final headers = {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      };

      final body = json.encode({
        "card_number": cardNumber,
        "expire_date": cardDate,
      });
      print(body);

      final response = await _client.post(
        '$baseUrl/api/v1/payment/delivery-card/create/',
        headers: headers,
        body: body,
      );

      return response;
    });
  }

  @override
  Future<http.Response> verifyCard(int smsCode) async {
    return _tokenService.makeAuthenticatedRequest((token) async {
      final headers = {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      };

      final body = json.encode({"otp_code": smsCode});

      final response = await _client.post(
        '$baseUrl/api/v1/payment/delivery-card/verify/',
        headers: headers,
        body: body,
      );

      return response;
    });
  }
}
