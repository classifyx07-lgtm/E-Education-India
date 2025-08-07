import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../common/prefmanager.dart';
import '../common/routes.dart';
import '../styles/design.dart';
import 'UrlFactory.dart';
import 'model/updateprofileimage/UpdateProfileImage.dart';

class Apis {
  static Future<dynamic> postWithoutToken(
      String url, Map reqBody, BuildContext context) async {
    var responseJson;
    print("content ==>" + UrlFactory.getBaseUrl() + url);
    print("contentbodyRequest ==>" + reqBody.toString());
    final response = await http.post(Uri.parse(UrlFactory.getBaseUrl() + url),
        body: jsonEncode(reqBody), headers: UrlFactory.getDefaultHeaders());
    // print(
    //   "contentbody ==>" + response.body,
    // );
    responseJson = _returnResponse(response, context);
    return responseJson;
  }

  static Future<dynamic> postWithoutTokenFormData(
    String url,
    Map<String, String> fields,
    BuildContext context,
  ) async {
    var responseJson;
    try {
      final uri = Uri.parse(UrlFactory.getBaseUrl() + url);

      print("URL: $uri");
      print("Fields: $fields");

      // Create a multipart request
      var request = http.MultipartRequest('POST', uri);

      // Add headers
      request.headers.addAll(UrlFactory.getDefaultHeaders());

      // Add form-data fields
      fields.forEach((key, value) {
        request.fields[key] = value;
      });

      // Send the request
      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      print("Response: ${response.body}");

      responseJson = _returnResponse(response, context);
    } catch (e) {
      print("Error: $e");
      throw Exception("Failed to send request");
    }

    return responseJson;
  }

  static Future<dynamic> postWithToken(
      String url, Map<String, String> reqBody, BuildContext context) async {
    var responseJson;

    var headers = await UrlFactory.getDefaultHeadersToken();
    headers.remove(
        "Content-Type"); // Remove Content-Type header to let multipart set it automatically

    var request =
        http.MultipartRequest("POST", Uri.parse(UrlFactory.getBaseUrl() + url));
    request.headers.addAll(headers);

    // Add fields to the request
    reqBody.forEach((key, value) {
      request.fields[key] = value;
    });

    debugPrint("Request URL ==> ${UrlFactory.getBaseUrl() + url}",
        wrapWidth: 2000);
    debugPrint("Request Body ==> ${reqBody.toString()}");

    var response = await request.send();
    var responseString = await response.stream.bytesToString();

    debugPrint("Response Body ==> $responseString");

    return _returnResponse(
        http.Response(responseString, response.statusCode), context);
  }

  static Future<dynamic> post(
      String url, Map reqBody, BuildContext context) async {
    var responseJson;

    var headers = Map<String, String>();
    await UrlFactory.getDefaultHeadersToken()
        .then((value) => {headers = value});

    debugPrint("content ==>" + UrlFactory.getBaseUrl() + url, wrapWidth: 2000);
    final response = await http.post(Uri.parse(UrlFactory.getBaseUrl() + url),
        body: jsonEncode(reqBody), headers: headers);
    print("contentbodyRequest ==>" + reqBody.toString());
    print(
      "contentbody ==>" + response.body,
    );
    responseJson = _returnResponse(response, context);
    return responseJson;
  }

  static Future<dynamic> put(
      String url, Map reqBody, BuildContext context) async {
    var responseJson;

    var headers = Map<String, String>();
    await UrlFactory.getDefaultHeadersToken()
        .then((value) => {headers = value});
    // print("contentbodyRequest ==>" + reqBody.toString());
    //debugPrint("content ==>" + UrlFactory.getBaseUrl() + url);
    final response = await http.put(Uri.parse(UrlFactory.getBaseUrl() + url),
        body: jsonEncode(reqBody), headers: headers);
    // print(
    //   "contentbody ==>" + response.body,
    // );
    responseJson = _returnResponse(response, context);
    return responseJson;
  }

  static Future<dynamic> get(
      String url, Map reqBody, BuildContext context) async {
    try {
      // Get headers with await, ensuring they are populated correctly
      var headers = await UrlFactory.getDefaultHeadersToken();
      print(headers); // Check headers here

      // Log the full URL for debugging
      final fullUrl = UrlFactory.getBaseUrl() + url;
      debugPrint("Request URL: $fullUrl");

      // Make the GET request
      final response = await http.get(Uri.parse(fullUrl), headers: headers);
      print("Response body: ${response.body}");

      // Handle the response based on status code
      return _returnResponse(response, context);
    } catch (error) {
      // Handle errors (e.g., network errors or missing token)
      print("Error during GET request: $error");
      return _handleError(error, context);
    }
  }

  static Future<dynamic> get2(
      String url, Map reqBody, BuildContext context) async {
    var headers = Map<String, String>();
    await UrlFactory.getDefaultHeadersToken()
        .then((value) => {headers = value});
    print(headers);
    var responseJson;
    debugPrint("content ==>" + UrlFactory.getBaseUrl() + url);
    final response = await http.get(Uri.parse(UrlFactory.getBaseUrl() + url),
        headers: headers);
    print(
      "contentbody ==>" + response.body,
    );
    responseJson = _returnResponse(response, context);
    return responseJson;
  }

  static Future<dynamic> getBody(
      String url, Map reqBody, BuildContext context) async {
    var headers = Map<String, String>();
    await UrlFactory.getDefaultHeadersToken()
        .then((value) => {headers = value});
    print(headers);
    var responseJson;
    debugPrint("content ==>" + UrlFactory.getBaseUrl() + url);
    final response = await http.post(
      Uri.parse(UrlFactory.getBaseUrl() + url),
      body: jsonEncode(reqBody),
      headers: headers,
    );
    print(
      "contentbody ==>" + response.body,
    );
    responseJson = _returnResponse(response, context);
    return responseJson;
  }

  static dynamic _returnResponse(http.Response response, context) {
    switch (response.statusCode) {
      case 200:
        var responseJson = json.decode(response.body);
        if (responseJson is Map<String, dynamic> &&
            responseJson['message'] == 'Token Expired.') {
          _logoutUser(context);
        }
        return responseJson;
/*      case 401:
        var responseJson = json.decode(response.body);
        return responseJson;
      case 400:
        var responseJson = json.decode(response.body);
        return responseJson;*/
      default:
        var responseJson = json.decode(response.body);
        if (responseJson is Map<String, dynamic> &&
            responseJson['message'] == 'Token Expired.') {
          _logoutUser(context);
        }
        return responseJson;
    }
  }

  static dynamic _handleError(dynamic error, BuildContext context) {
    // Handle errors appropriately
    if (error is Exception) {
      // Show an error message when Rainbowtoken is missing
      return {"error": error.toString()};
    } else {
      // Handle other types of errors
      return {"error": error.toString()};
    }
  }

  static Future<void> _logoutUser(BuildContext context) async {
    // Implement your logout logic here
    PrefManager.clearPrefs();
    Navigator.pushReplacementNamed(context, Routes.login);
    DesignConfig.toast("Section Expired");
  }

  static multipartApi(var formData, String url, Function result) async {
    Dio dio = new Dio();

    var headers = Map<String, String>();
    await UrlFactory.getDefaultHeadersToken()
        .then((value) => {headers = value});

    dio.options.headers = headers;
    print(UrlFactory.getBaseUrl() + url);

    try {
      var response = await dio.post(UrlFactory.getBaseUrl() + url,
          options: Options(
              contentType: 'multipart/form-data', validateStatus: (_) => true),
          data: formData);

      print(response.data);

      // Check if the response is a string (JSON string)
      var responseData = response.data;
      if (responseData is String) {
        // If it's a string, decode it to a Map
        responseData = jsonDecode(responseData);  // Decode the JSON string to a Map
      }

      // Now parse the decoded map into the model
      UpdateProfileImage profileUpdateModel = UpdateProfileImage.fromJson(responseData);

      // Print the model or handle it as needed
      print(profileUpdateModel);

      result(profileUpdateModel);
    } catch (e) {
      print("Error: $e");
      // Handle the error here
    }
  }

  static Future<dynamic> getNoHeader(
      String url, Map reqBody, BuildContext context) async {
    try {
      // Get headers with await, ensuring they are populated correctly
      final fullUrl = UrlFactory.getBaseUrl() + url;
      debugPrint("Request URL: $fullUrl");

      // Make the GET request
      final response = await http.get(Uri.parse(fullUrl));
      print("Response body: ${response.body}");

      // Handle the response based on status code
      return _returnResponse(response, context);
    } catch (error) {
      // Handle errors (e.g., network errors or missing token)
      print("Error during GET request: $error");
      return _handleError(error, context);
    }
  }


/*  static multipartApi(var formData, String url, Function result) async {
    Dio dio = new Dio();

    var headers = Map<String, String>();
    await UrlFactory.getDefaultHeadersToken()
        .then((value) => {headers = value});

    dio.options.headers = headers;
    print(UrlFactory.getBaseUrl() + url);
    var response = await dio.post(UrlFactory.getBaseUrl() + url,
        options: Options(
            contentType: 'multipart/form-data', validateStatus: (_) => true),
        data: formData);
    print(response.data);
    UpdateProfileImage profileUpdateModel =
        UpdateProfileImage.fromJson(response.data);
    //print(response.data);
    result(profileUpdateModel);
  }*/
}
