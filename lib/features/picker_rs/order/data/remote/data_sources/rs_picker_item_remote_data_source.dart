import 'dart:convert';
import 'dart:async';
import 'dart:developer' as developer;

import 'package:http/http.dart' as http;
import 'package:makalatura/core/constants/apis.dart';
import 'package:makalatura/core/constants/time.dart';
import 'package:makalatura/core/error/exceptions.dart';
import 'package:makalatura/features/picker_rs/order/data/remote/models/rs_picker_item_model.dart';

class RsPickerItemRemoteDataSource {
  RsPickerItemRemoteDataSource();

  Future<http.Response> getProducts(String orderId) async {
    try {
      var request = http.Request(
        'GET',
        Uri.parse(
          '$baseUrl/api/v1/warehouse/rc/process/retrive/collection/$orderId/',
        ),
      );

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
        message: 'Server xatosi yuz berdi',
        statusCode: 500,
        errorText: e.toString(),
      );
    }
  }

  Future<http.Response> checkProduct(
    String orderId,
    String productId,
    String allocationId,
    int verifiedCount,
    String lotNumber,
  ) async {
    try {
      var headers = {'Content-Type': 'application/json'};

      var request = http.Request(
        'PATCH',
        Uri.parse(
          '$baseUrl/api/v1/warehouse/rc/process/update/collection/$orderId/',
        ),
      );
      request.body = json.encode({
        "id": orderId,
        "status_delivery": "wait",
        "rc_collection_items": [
          {
            "id": allocationId,
            "verified_count": verifiedCount,
            "status": "success",
            "product": productId,
            "lot_number": lotNumber,
          },
        ],
      });
      request.headers.addAll(headers);

      var response = await request.send().timeout(
        timeOut,
        onTimeout: () {
          throw TimeoutException();
        },
      );

      final httpResponse = await http.Response.fromStream(response);

      print("request.body CheckProduct${request.body}");

      return httpResponse;
    } catch (e) {
      if (e is TimeoutException) rethrow;
      throw ServerException(
        message: 'Server xatosi yuz berdi',
        statusCode: 500,
        errorText: e.toString(),
      );
    }
  }

  Future<http.Response> completeCollection(
    String orderId,
    List<RcCollectionItem> rcCollectionItems,
  ) async {
    try {
      var headers = {'Content-Type': 'application/json'};

      var request = http.Request(
        'PATCH',
        Uri.parse(
          '$baseUrl/api/v1/warehouse/rc/process/update/collection/$orderId/',
        ),
      );
      request.body = json.encode({
        "id": orderId,
        "status_delivery": "success",
        "rc_collection_items": rcCollectionItems
            .map(
              (item) => {
                "id": item.id,
                "product": item.product!.id,
                "status": "success",
                "verified_count": item.count,
                "storage_item": item.storageItem,
                "lot_number": item.lotNumber,
              },
            )
            .toList(),
      });

      request.headers.addAll(headers);

      var response = await request.send().timeout(
        timeOut,
        onTimeout: () {
          throw TimeoutException();
        },
      );

      final httpResponse = await http.Response.fromStream(response);
      developer.log("request.body CompleteCollection ${request.body}");
      print("request.body CompleteCollection${request.body}");

      return httpResponse;
    } catch (e) {
      if (e is TimeoutException) rethrow;
      throw ServerException(
        message: 'Server xatosi yuz berdi',
        statusCode: 500,
        errorText: e.toString(),
      );
    }
  }
}
