import 'dart:async';
import 'package:http/http.dart' as http;
import 'package:makalatura/core/constants/apis.dart';
import 'package:makalatura/core/constants/time.dart';
import 'package:makalatura/core/error/exceptions.dart';

class RsPickerRemoteDataSource {
  RsPickerRemoteDataSource();

  Future<http.Response> getRsPickers() async {
    try {
      var headers = {'accept': 'application/json'};

      var request = http.Request(
        'GET',
        Uri.parse(
          '$baseUrl/api/v1/warehouse/rc/process/collection/list/?status=wait',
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

      if (httpResponse.statusCode != 200) {
        throw ServerException(
          message: 'Server xatosi yuz berdi',
          statusCode: httpResponse.statusCode,
          errorText: httpResponse.reasonPhrase ?? 'Unknown error',
        );
      }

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
