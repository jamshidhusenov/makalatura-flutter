import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:makalatura/core/constants/apis.dart';
import 'package:makalatura/core/constants/time.dart';
import 'package:makalatura/core/error/exceptions.dart';
import 'package:makalatura/features/storage_allocation/store_allocation_home/data/remote/models/store_item_model.dart';

class StoreAllocationRemoteDataSource {
  StoreAllocationRemoteDataSource();

  Future<http.Response> getStoreAllocations() async {
    try {
      var headers = {'accept': 'application/json'};
      var request = http.Request(
        'GET',
        Uri.parse(
          '$baseUrl/api/v1/warehouse/receiving/input/small/info/?status=full',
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

  Future<http.Response> getStoreItem(String id) async {
    try {
      var headers = {'accept': 'application/json'};
      var request = http.Request(
        'GET',
        Uri.parse('$baseUrl/api/v1/storage/storage/allocation/receiving/$id/'),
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

  Future<http.Response> checkStoreItem(StockStorageInputAllocation item) async {
    try {
      var headers = {
        'accept': 'application/json',
        'Content-Type': 'application/json',
      };
      var request = http.Request(
        'PUT',
        Uri.parse('$baseUrl/api/v1/storage/storage-item/${item.storageItem}/'),
      );
      request.body = json.encode({
        "id": item.storageItem,
        "reserved_quantity": item.allocatedQuantity,
        "current_quantity": item.allocatedQuantity,
        "storage": item.storageId,
        "product": item.product?.id,
        "lot_number": item.lotNumber,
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

  Future<http.Response> completeStoreItem(String id) async {
    try {
      var headers = {
        'accept': 'application/json',
        'Content-Type': 'application/json',
      };
      var request = http.Request(
        'PATCH',
        Uri.parse('$baseUrl/api/v1/warehouse/receiving/input/update/$id/'),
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
