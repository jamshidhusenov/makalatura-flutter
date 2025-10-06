import 'dart:async';
import 'dart:convert';
import 'dart:developer' as developer;
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:makalatura/core/constants/apis.dart';
import 'package:makalatura/core/error/exceptions.dart';
import 'package:makalatura/features/receiving/receiving_purchase/data/remote/models/receiving_item_model.dart';

class ReceivingPurchaseRemoteDataSource {
  ReceivingPurchaseRemoteDataSource();

  Future<http.Response> sendProductImagesComment(
    List<XFile> productImages,
    String comment,
    String receivingId,
  ) async {
    try {
      var request = http.MultipartRequest(
        'PATCH',
        Uri.parse(
          '$baseUrl/api/v1/warehouse/receiving/item/$receivingId/update/',
        ),
      );
      request.fields.addAll({'comment': comment});

      for (int i = 0; i < productImages.length; i++) {
        request.files.add(
          await http.MultipartFile.fromPath(
            'uploaded_images',
            productImages[i].path,
          ),
        );
      }

      var streamedResponse = await request.send().timeout(
        const Duration(seconds: 30),
        onTimeout: () => throw TimeoutException(),
      );

      final response = await http.Response.fromStream(streamedResponse);

      developer.log(
        'sendProductImagesComment() - Status Code: ${response.statusCode}',
      );
      developer.log(
        'sendProductImagesComment() - Response Body: ${response.body}',
      );

      return response;
    } catch (e) {
      if (e is TimeoutException) {
        throw ServerException(
          message: 'Sorov vaqti tugadi',
          statusCode: 408,
          errorText: 'Request timeout',
        );
      }
      rethrow;
    }
  }

  Future<http.Response> getReceivingPurchases(String purchaseId) async {
    try {
      var request = http.Request(
        'GET',
        Uri.parse(
          '$baseUrl/api/v1/warehouse/receiving/product/list/$purchaseId',
        ),
      );

      var streamedResponse = await request.send().timeout(
        const Duration(seconds: 15),
        onTimeout: () => throw TimeoutException(),
      );

      final response = await http.Response.fromStream(streamedResponse);
      developer.log(
        'getReceivingPurchases() - Status Code: ${response.statusCode}',
      );
      developer.log(
        'getReceivingPurchases() - Response Body: ${response.body}',
      );

      return response;
    } catch (e) {
      if (e is TimeoutException) {
        throw ServerException(
          message: 'Sorov vaqti tugadi',
          statusCode: 408,
          errorText: 'Request timeout',
        );
      }
      rethrow;
    }
  }

  Future<http.Response> completeReceivingPurchase(
    String comment,
    String orderId,
    List<ReceivingItem> receivingItems,
    bool isReturn,
  ) async {
    try {
      var headers = {'Content-Type': 'application/json'};
      var request = http.Request(
        'PATCH',
        Uri.parse('$baseUrl/api/v1/warehouse/receiving/retrive/$orderId/'),
      );
      request.body = json.encode({
        "id": int.parse(orderId),
        "status_type": isReturn ? "partial" : "full",
        "comment": comment,
        "end_time": DateTime.now().toIso8601String(),
        "receiving_items": receivingItems
            .map(
              (item) => {
                "id": item.id,
                "count": item.count,
                "verified_count": item.verifiedCount,
                "expire_date": item.expireDate.toString(),
                "product": item.product?.id,
                "unit": item.unit,
                "receiving": int.parse(orderId),
                "lot_number": item.lotNumber,
              },
            )
            .toList(),
      });
      request.headers.addAll(headers);

      var streamedResponse = await request.send().timeout(
        const Duration(seconds: 30),
        onTimeout: () => throw TimeoutException(),
      );

      final response = await http.Response.fromStream(streamedResponse);

      print('completeReceivingPurchase() - Request Body: ${request.body}');

      return response;
    } catch (e) {
      if (e is TimeoutException) {
        throw ServerException(
          message: 'Sorov vaqti tugadi',
          statusCode: 408,
          errorText: 'Request timeout',
        );
      }
      rethrow;
    }
  }

  Future<http.Response> sendInoiceCarImages(
    String purchaseid,
    String invoiceNumber,
    DateTime invoiceDate,
    List<File> invoiceImages,
    String carNumber,
    File carImage,
    String driverName,
    File driverImage,
  ) async {
    try {
      var request = http.MultipartRequest(
        'PATCH',
        Uri.parse('$baseUrl/api/v1/warehouse/receiving/retrive/$purchaseid/'),
      );
      request.fields.addAll({
        'invoice': invoiceNumber,
        'driver_car_number': carNumber,
        'driver_full_name': driverName,
        'invoice_date': invoiceDate.toIso8601String(),
        'start_time': DateTime.now().toIso8601String(),
      });

      for (int i = 0; i < invoiceImages.length; i++) {
        request.files.add(
          await http.MultipartFile.fromPath(
            'uploaded_images',
            invoiceImages[i].path,
          ),
        );
      }

      request.files.add(
        await http.MultipartFile.fromPath('driver_car_image', carImage.path),
      );
      request.files.add(
        await http.MultipartFile.fromPath('driver_id_image', driverImage.path),
      );

      var streamedResponse = await request.send().timeout(
        const Duration(seconds: 30),
        onTimeout: () => throw TimeoutException(),
      );

      final response = await http.Response.fromStream(streamedResponse);

      developer.log(
        'sendInoiceCarImages() - Status Code: ${response.statusCode}',
      );
      developer.log('sendInoiceCarImages() - Response Body: ${response.body}');

      return response;
    } catch (e) {
      if (e is TimeoutException) {
        throw ServerException(
          message: 'Sorov vaqti tugadi',
          statusCode: 408,
          errorText: 'Request timeout',
        );
      }
      rethrow;
    }
  }

  Future<http.Response> verifyReceivingItem(
    String orderId,
    ReceivingItem receivingItem,
    int verifyCount,
    DateTime expireDate,
  ) async {
    try {
      var headers = {'Content-Type': 'application/json'};
      var request = http.Request(
        'PATCH',
        Uri.parse('$baseUrl/api/v1/warehouse/receiving/retrive/$orderId/'),
      );
      request.body = json.encode({
        "id": int.parse(orderId),
        "status_type": "wait",
        "receiving_items": [
          {
            "id": receivingItem.id,
            "count": receivingItem.count,
            "verified_count": verifyCount,
            "expire_date": expireDate.toString(),
            "product": receivingItem.product?.id,
            "unit": receivingItem.unit,
            "receiving": int.parse(orderId),
            "status": "success",
          },
        ],
      });

      print(request.body);

      request.headers.addAll(headers);

      var streamedResponse = await request.send().timeout(
        const Duration(seconds: 30),
        onTimeout: () => throw TimeoutException(),
      );

      final response = await http.Response.fromStream(streamedResponse);

      developer.log(
        'verifyReceivingItem() - Status Code: ${response.statusCode}',
      );
      developer.log('verifyReceivingItem() - Response Body: ${response.body}');

      return response;
    } catch (e) {
      if (e is TimeoutException) {
        throw ServerException(
          message: 'Sorov vaqti tugadi',
          statusCode: 408,
          errorText: 'Request timeout',
        );
      }
      rethrow;
    }
  }

  Future<http.Response> verifyMoreDateReceiving(
    String orderId,
    ReceivingItem receivingItem,
    List<int> verifyCounts,
    List<DateTime> expireDates,
    String comment,
  ) async {
    try {
      var headers = {'Content-Type': 'application/json'};
      var request = http.Request(
        'PATCH',
        Uri.parse('$baseUrl/api/v1/warehouse/receiving/retrive/$orderId/'),
      );

      List<Map<String, dynamic>> receivingItems = [];

      for (int i = 0; i < expireDates.length; i++) {
        receivingItems.add({
          "count": verifyCounts[i],
          "verified_count": verifyCounts[i],
          "expire_date": expireDates[i].toString(),
          "receiving": int.parse(orderId),
          "product": receivingItem.product?.id,
          "unit": receivingItem.unit,
          "receiving_item": receivingItem.id,
          "status": "success",
          "comment": "",
        });
      }

      request.body = json.encode({
        "id": int.parse(orderId),
        "status_type": "wait",
        "upload_product": receivingItems,
      });

      request.headers.addAll(headers);

      var streamedResponse = await request.send().timeout(
        const Duration(seconds: 30),
        onTimeout: () => throw TimeoutException(),
      );

      final response = await http.Response.fromStream(streamedResponse);

      developer.log(
        'verifyMoreDateReceiving() - Status Code: ${response.statusCode}',
      );
      developer.log(
        'verifyMoreDateReceiving() - Response Body: ${response.body}',
      );

      return response;
    } catch (e) {
      if (e is TimeoutException) {
        throw ServerException(
          message: 'Sorov vaqti tugadi',
          statusCode: 408,
          errorText: 'Request timeout',
        );
      }
      rethrow;
    }
  }

  Future<http.Response> cancelReceivingPurchase(
    String orderId,
    List<ReceivingItem> receivingItems,
  ) async {
    try {
      var headers = {'Content-Type': 'application/json'};
      var request = http.Request(
        'PATCH',
        Uri.parse('$baseUrl/api/v1/warehouse/receiving/retrive/$orderId/'),
      );
      request.body = json.encode({
        "id": int.parse(orderId),
        "status_type": "wait",
        "receiving_items": receivingItems
            .map(
              (item) => {
                "id": item.id,
                "count": item.count,
                "verified_count": 0,
                "expire_date": null,
                "product": item.product?.id,
                "unit": item.unit,
                "receiving": int.parse(orderId),
                "status": "wait",
              },
            )
            .toList(),
      });
      request.headers.addAll(headers);

      var streamedResponse = await request.send().timeout(
        const Duration(seconds: 30),
        onTimeout: () => throw TimeoutException(),
      );

      final response = await http.Response.fromStream(streamedResponse);

      developer.log(
        'cancelReceivingPurchase() - Status Code: ${response.statusCode}',
      );
      developer.log(
        'cancelReceivingPurchase() - Response Body: ${response.body}',
      );

      return response;
    } catch (e) {
      if (e is TimeoutException) {
        throw ServerException(
          message: 'Sorov vaqti tugadi',
          statusCode: 408,
          errorText: 'Request timeout',
        );
      }
      rethrow;
    }
  }
}
