import 'dart:convert';
import 'package:makalatura/core/constants/apis.dart';
import 'package:makalatura/core/network/http_client.dart';
import 'package:makalatura/core/services/logger_service.dart';
import 'package:makalatura/core/services/token_service.dart';
import 'package:makalatura/core/error/exceptions.dart';
import 'package:makalatura/features/otk/data/models/waste_paper_model.dart';
import 'package:makalatura/features/otk/data/models/cassa_model.dart';
import 'package:makalatura/features/otk/data/models/cassa_category_model.dart';
import 'package:makalatura/features/otk/data/models/waste_paper_full_model.dart';
import 'package:makalatura/features/otk/data/models/from_model.dart';

class OtkRemoteDataSource {
  final ITokenService _tokenService;
  final IHttpClient _client;

  OtkRemoteDataSource({
    required ITokenService tokenService,
    required IHttpClient client,
  }) : _tokenService = tokenService,
       _client = client;

  Future<List<FromModel>> getFromModelList() async {
    return _tokenService.makeAuthenticatedRequest((token) async {
      final headers = {
        'accept': 'application/json',
        'Authorization': 'Bearer $token',
      };

      final response = await _client.get(
        '$baseUrl/api/v1/waste-paper/supplier/list/',
        headers: headers,
      );

      LoggerService.d('From Model List Response: ${response.body}');

      if (response.statusCode == 200) {
        final list = fromModelFromJson(response.body);

        return list;
      } else {
        LoggerService.e(
          'From Model List Error: ${response.statusCode} - ${response.body}',
        );
        throw ServerException(
          message: 'Failed to load from model list',
          statusCode: response.statusCode,
          errorText: response.body,
        );
      }
    });
  }

  Future<WastePaperResponseModel> getWastePaperList() async {
    return _tokenService.makeAuthenticatedRequest((token) async {
      final headers = {
        'accept': 'application/json',
        'Authorization': 'Bearer $token',
      };

      final response = await _client.get(
        '$baseUrl/api/v1/waste-paper/waste_paper/small/list/',
        headers: headers,
      );

      LoggerService.d('Waste Paper List Response: ${response.body}');

      if (response.statusCode == 200) {
        final jsonList = json.decode(response.body);

        return WastePaperResponseModel.fromJson(jsonList);
      } else {
        LoggerService.e(
          'Waste Paper List Error: ${response.statusCode} - ${response.body}',
        );
        throw ServerException(
          message: 'Failed to load waste paper list',
          statusCode: response.statusCode,
          errorText: response.body,
        );
      }
    });
  }

  Future<bool> createWastePaper({
    required String carNumber,
    required int driverName,
    required int weightIn,
  }) async {
    return _tokenService.makeAuthenticatedRequest((token) async {
      final headers = {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      };

      final body = json.encode({
        'car_number': carNumber,
        'supplier': driverName,
        'weight_in': weightIn,
      });

      final response = await _client.post(
        '$baseUrl/api/v1/waste-paper/waste_paper/create/',
        headers: headers,
        body: body,
      );

      LoggerService.d('Create Waste Paper Response: ${response.body}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        return true;
      } else {
        throw Exception(
          'Failed to create waste paper: ${response.statusCode} - ${response.body}',
        );
      }
    });
  }

  Future<bool> updateWastePaper({
    required int id,
    required int weightOut,
    required int? discountPercent,
    required int? discountWeight,
    required int pricePerKg,
    required String paymentType,
    required String comment,
    required bool isPaid,
  }) async {
    return _tokenService.makeAuthenticatedRequest((token) async {
      final headers = {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      };

      final body = json.encode({
        'weight_out': weightOut,
        if (discountPercent != null) 'discount_percent': discountPercent,
        if (discountWeight != null) 'discount_weight': discountWeight,
        'price_per_kg': pricePerKg,
        'payment_type': paymentType,
        'comment': comment,
        'is_paid': isPaid,
      });

      LoggerService.d('Update Waste Paper Body: $body');

      final response = await _client.patch(
        '$baseUrl/api/v1/waste-paper/waste_paper/$id/update/',
        headers: headers,
        body: body,
      );

      LoggerService.d('Update Waste Paper Response: ${response.body}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        return true;
      } else {
        throw Exception(
          'Failed to update waste paper: ${response.statusCode} - ${response.body}',
        );
      }
    });
  }

  Future<List<CassaModel>> getCassaList() async {
    return _tokenService.makeAuthenticatedRequest((token) async {
      final headers = {
        'accept': 'application/json',
        'Authorization': 'Bearer $token',
      };

      final response = await _client.get(
        '$baseUrl/api/v1/waste-paper/cassa/list/',
        headers: headers,
      );

      LoggerService.d('Cassa List Response: ${response.body}');

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = response.body.isNotEmpty
            ? (response.body.startsWith('[')
                  ? json.decode(response.body)
                  : json.decode(response.body)['results'] ?? [])
            : [];

        return jsonList.map((json) => CassaModel.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load cassa list: ${response.statusCode}');
      }
    });
  }

  Future<bool> createCassa({
    required String cashType,
    required int amount,
    required int? category,
    required String comment,
  }) async {
    return _tokenService.makeAuthenticatedRequest((token) async {
      final headers = {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      };

      final body = json.encode({
        'cash_type': cashType,
        'amount': amount,
        'category': category,
        'comment': comment,
      });

      final response = await _client.post(
        '$baseUrl/api/v1/waste-paper/cassa/create/',
        headers: headers,
        body: body,
      );

      LoggerService.d('Create Cassa Response: ${response.body}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        return true;
      } else {
        throw Exception(
          'Failed to create cassa: ${response.statusCode} - ${response.body}',
        );
      }
    });
  }

  Future<List<CassaCategoryModel>> getCassaCategoryList() async {
    return _tokenService.makeAuthenticatedRequest((token) async {
      final headers = {
        'accept': 'application/json',
        'Authorization': 'Bearer $token',
      };

      final response = await _client.get(
        '$baseUrl/api/v1/waste-paper/cassa-category/list/',
        headers: headers,
      );

      LoggerService.d('Cassa Category List Response: ${response.body}');

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = response.body.isNotEmpty
            ? (response.body.startsWith('[')
                  ? json.decode(response.body)
                  : json.decode(response.body)['results'] ?? [])
            : [];

        return jsonList
            .map((json) => CassaCategoryModel.fromJson(json))
            .toList();
      } else {
        throw Exception(
          'Failed to load cassa category list: ${response.statusCode}',
        );
      }
    });
  }

  Future<WastePaperFullResponseModel> getWastePaperFullList({
    int page = 1,
    int limit = 30,
  }) async {
    return await _tokenService.makeAuthenticatedRequest((token) async {
      final headers = {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      };

      final response = await _client.get(
        '$baseUrl/api/v1/waste-paper/waste_paper/list/?page=$page&limit=$limit',
        headers: headers,
      );

      LoggerService.d('Waste Paper Full List Response: ${response.body}');

      if (response.statusCode == 200) {
        try {
          final jsonList = json.decode(response.body);
          return WastePaperFullResponseModel.fromJson(jsonList);
        } catch (e) {
          LoggerService.e('JSON parsing error: $e');
          throw ServerException(
            message: 'Failed to parse waste paper data',
            statusCode: 500,
            errorText: e.toString(),
          );
        }
      } else {
        LoggerService.e(
          'Waste Paper Full List Error: ${response.statusCode} - ${response.body}',
        );
        throw ServerException(
          message: 'Failed to load waste paper full list',
          statusCode: response.statusCode,
          errorText: response.body,
        );
      }
    });
  }
}
