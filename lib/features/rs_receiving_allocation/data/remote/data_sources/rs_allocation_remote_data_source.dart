import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:makalatura/core/constants/apis.dart';
import 'package:makalatura/core/constants/time.dart';
import 'package:makalatura/core/error/exceptions.dart';

class RsAllocationRemoteDataSource {
  RsAllocationRemoteDataSource();

  Future<http.Response> getRsAllocations() async {
    try {
      var headers = {'accept': 'application/json'};
      var request = http.Request(
        'GET',
        Uri.parse(
          '$baseUrl/api/v1/warehouse/receiving/small/info/?status=full&dc=True',
        ),
      );
      request.headers.addAll(headers);

      var response = await request.send().timeout(
        timeOut,
        onTimeout: () {
          throw TimeoutException();
        },
      );
      final httpResponse = await http.Response.fromStream(response);
      return httpResponse;
    } catch (e) {
      if (e is TimeoutException) rethrow;

      throw ServerException(
        message: e.toString(),
        statusCode: 500,
        errorText: e.toString(),
      );
    }
  }

  Future<http.Response> getRsReceivingItems(String rsId) async {
    try {
      var headers = {'accept': 'application/json'};
      var request = http.Request(
        'GET',
        Uri.parse('$baseUrl/api/v1/warehouse/receiving/product/list/$rsId/'),
      );
      request.headers.addAll(headers);

      var response = await request.send().timeout(
        timeOut,
        onTimeout: () {
          throw TimeoutException();
        },
      );

      final httpResponse = await http.Response.fromStream(response);

      return httpResponse;
    } catch (e) {
      if (e is TimeoutException) rethrow;
      throw ServerException(
        message: e.toString(),
        statusCode: 500,
        errorText: e.toString(),
      );
    }
  }

  Future<http.Response> getBarcodeName(
    String uniqueCode,
    int lotNumber,
    int productId,
  ) async {
    try {
      var headers = {'accept': 'application/json'};
      var request = http.Request(
        'GET',
        Uri.parse(
          '$baseUrl/api/v1/storage/list/?unique_code=$uniqueCode&lot_number=$lotNumber&product=$productId',
        ),
      );
      request.headers.addAll(headers);

      var response = await request.send().timeout(
        timeOut,
        onTimeout: () {
          throw TimeoutException();
        },
      );

      final httpResponse = await http.Response.fromStream(response);

      return httpResponse;
    } catch (e) {
      if (e is TimeoutException) rethrow;
      throw ServerException(
        message: "e.toString()",
        statusCode: 500,
        errorText: e.toString(),
      );
    }
  }

  Future<http.Response> postRsItem(
    int storageId,
    int productId,
    int lotNumber,
    int quantity,
  ) async {
    try {
      var headers = {
        'accept': 'application/json',
        'Content-Type': 'application/json',
      };
      var request = http.Request(
        'POST',
        Uri.parse('$baseUrl/api/v1/storage/storage-item/'),
      );

      request.body = json.encode({
        "storage": storageId,
        "product": productId,
        "lot_number": lotNumber,
        "current_quantity": quantity,
      });
      request.headers.addAll(headers);

      var response = await request.send().timeout(
        timeOut,
        onTimeout: () {
          throw TimeoutException();
        },
      );

      final httpResponse = await http.Response.fromStream(response);

      return httpResponse;
    } catch (e) {
      if (e is TimeoutException) rethrow;
      throw ServerException(
        message: e.toString(),
        statusCode: 500,
        errorText: e.toString(),
      );
    }
  }

  Future<http.Response> completeRsItem(String id) async {
    try {
      var headers = {
        'accept': 'application/json',
        'Content-Type': 'application/json',
      };
      var request = http.Request(
        'PATCH',
        Uri.parse('$baseUrl/api/v1/warehouse/receiving/retrive/$id/'),
      );
      request.body = json.encode({"in_stock": true});
      request.headers.addAll(headers);

      var response = await request.send().timeout(
        timeOut,
        onTimeout: () {
          throw TimeoutException();
        },
      );

      final httpResponse = await http.Response.fromStream(response);

      return httpResponse;
    } catch (e) {
      if (e is TimeoutException) rethrow;
      throw ServerException(
        message: e.toString(),
        statusCode: 500,
        errorText: e.toString(),
      );
    }
  }
}
