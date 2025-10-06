import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:makalatura/core/constants/apis.dart';
import 'package:makalatura/core/network/http_client.dart';
import 'package:makalatura/core/services/token_service.dart';
import 'dart:developer' as developer;

class SalesRemoteDataSource {
  final IHttpClient _client;
  final TokenService _tokenService;

  SalesRemoteDataSource({
    required IHttpClient client,
    required TokenService tokenService,
  }) : _client = client,
       _tokenService = tokenService;

  Future<http.Response> completeSales(int orderId) async {
    return _tokenService.makeAuthenticatedRequest((token) async {
      final headers = {
        'accept': 'application/json',
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      };

      final response = await _client.patch(
        '$baseUrl/api/v1/warehouse/special-order/$orderId/update/',
        headers: headers,
        body: json.encode({"status": "confirmed"}),
      );

      developer.log('completeSales() - Status Code: ${response.statusCode}');
      developer.log('completeSales() - Response Body: ${response.body}');
      return response;
    });
  }

  Future<http.Response> getSales({String? status}) async {
    return _tokenService.makeAuthenticatedRequest((token) async {
      final headers = {
        'accept': 'application/json',
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      };

      final queryParameters = <String, String>{};

      if (status != null && status.isNotEmpty) {
        queryParameters['status'] = status;
      }

      final response = await _client.get(
        '$baseUrl/api/v1/warehouse/special-order/list/',
        headers: headers,
        queryParameters: queryParameters,
      );

      developer.log('getSales() - Status Code: ${response.statusCode}');
      developer.log('getSales() - Response Body: ${response.body}');
      return response;
    });
  }

  Future<http.Response> getClients({String? phone, int page = 1}) async {
    return _tokenService.makeAuthenticatedRequest((token) async {
      final headers = {
        'accept': 'application/json',
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      };

      // Reset to page 1 if phone search is used
      if (phone != null && phone.isNotEmpty) {
        page = 1;
      }

      final queryParameters = {
        'page': page.toString(),
        if (phone != null && phone.isNotEmpty) 'phone': phone,
      };

      final response = await _client.get(
        '$baseUrl/api/v1/user/clients/list/',
        queryParameters: queryParameters,
        headers: headers,
      );

      developer.log('getClients() - Status Code: ${response.statusCode}');
      developer.log('getClients() - Response Body: ${response.body}');
      return response;
    });
  }

  Future<http.Response> getUserTypes() async {
    return _tokenService.makeAuthenticatedRequest((token) async {
      final headers = {
        'accept': 'application/json',
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      };

      final response = await _client.get(
        '$baseUrl/api/v1/user/user-type/list/',
        headers: headers,
      );

      developer.log('getUserTypes() - Status Code: ${response.statusCode}');
      developer.log('getUserTypes() - Response Body: ${response.body}');
      return response;
    });
  }

  Future<http.Response> getSaleProduct({
    required String uniqueCode,
    required String barcode,
  }) async {
    return _tokenService.makeAuthenticatedRequest((token) async {
      final headers = {
        'accept': 'application/json',
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      };

      final response = await _client.get(
        '$baseUrl/api/v1/warehouse/storage-item/?unique_code=$uniqueCode&barcode=$barcode',
        headers: headers,
      );

      developer.log('getSaleProduct() - Status Code: ${response.statusCode}');
      developer.log('getSaleProduct() - Response Body: ${response.body}');
      return response;
    });
  }

  Future<http.Response> createSale(int clientId, int userTypeId) async {
    return _tokenService.makeAuthenticatedRequest((token) async {
      final headers = {
        'accept': 'application/json',
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      };

      final response = await _client.post(
        '$baseUrl/api/v1/warehouse/special-order/create/',
        headers: headers,
        body: json.encode({"client": clientId, "user_type": userTypeId}),
      );

      developer.log('createSale() - Status Code: ${response.statusCode}');
      developer.log('createSale() - Response Body: ${response.body}');
      return response;
    });
  }

  Future<http.Response> orderItemCreate(int clientId, int userTypeId) async {
    return _tokenService.makeAuthenticatedRequest((token) async {
      final headers = {
        'accept': 'application/json',
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      };

      final response = await _client.post(
        '$baseUrl/api/v1/warehouse/special-order/create/',
        headers: headers,
        body: json.encode({"client": clientId, "user_type": userTypeId}),
      );

      developer.log('orderItemCreate() - Status Code: ${response.statusCode}');
      developer.log('orderItemCreate() - Response Body: ${response.body}');
      return response;
    });
  }

  Future<http.Response> createOrderItem({
    required int productId,
    required int storageItemId,
    required int quantity,
    required int orderId,
  }) async {
    return _tokenService.makeAuthenticatedRequest((token) async {
      final headers = {
        'accept': 'application/json',
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      };

      final response = await _client.post(
        '$baseUrl/api/v1/warehouse/special-order-item/create/',
        headers: headers,
        body: json.encode({
          "product": storageItemId,
          "storage_item": productId,
          "quantity": quantity,
          "order": orderId,
        }),
      );

      developer.log('createOrderItem() - Status Code: ${response.statusCode}');
      developer.log('createOrderItem() - Response Body: ${response.body}');
      return response;
    });
  }

  Future<http.Response> updateSale(
    int id,
    Map<String, dynamic> saleData,
  ) async {
    return _tokenService.makeAuthenticatedRequest((token) async {
      final headers = {
        'accept': 'application/json',
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      };

      final response = await _client.put(
        '$baseUrl/api/v1/warehouse/special-order/list/$id/',
        headers: headers,
        body: json.encode(saleData),
      );

      developer.log('updateSale() - Status Code: ${response.statusCode}');
      developer.log('updateSale() - Response Body: ${response.body}');
      return response;
    });
  }

  Future<http.Response> deleteSale(int id) async {
    return _tokenService.makeAuthenticatedRequest((token) async {
      final headers = {
        'accept': 'application/json',
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      };

      final response = await _client.delete(
        '$baseUrl/api/v1/warehouse/special-order/list/$id/',
        headers: headers,
      );

      developer.log('deleteSale() - Status Code: ${response.statusCode}');
      developer.log('deleteSale() - Response Body: ${response.body}');
      return response;
    });
  }

  Future<http.Response> getSaleById(int id) async {
    return _tokenService.makeAuthenticatedRequest((token) async {
      final headers = {
        'accept': 'application/json',
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      };

      final response = await _client.get(
        '$baseUrl/api/v1/warehouse/special-order/$id/',
        headers: headers,
      );

      developer.log('getSaleById() - Status Code: ${response.statusCode}');
      developer.log('getSaleById() - Response Body: ${response.body}');
      return response;
    });
  }

  Future<http.Response> getStatisticsList({String? status}) async {
    return _tokenService.makeAuthenticatedRequest((token) async {
      final headers = {
        'accept': 'application/json',
        'Authorization': 'Bearer $token',
      };

      // Build query parameters
      String urlParams = '';

      // Add status filter if provided
      if (status != null) {
        urlParams += 'group_by=$status';
      } else {
        urlParams += 'group_by=daily';
      }

      developer.log("Params : $urlParams");

      final response = await _client.get(
        '$baseUrl/api/v1/order/stats/group/?$urlParams',
        headers: headers,
      );

      developer.log("Movements List : ${response.body}");

      return response;
    });
  }
}
