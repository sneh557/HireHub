import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../../core/constants/api_constants.dart';
import '../models/job_model.dart';

class JobService {
  Future<List<JobModel>> fetchJobs() async {
    try {
      final response = await http
          .get(Uri.parse(ApiConstants.baseUrl))
          .timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        final Map<String, dynamic> decoded = json.decode(response.body);
        if (decoded.containsKey('data')) {
          final List<dynamic> dataList = decoded['data'] as List<dynamic>;
          return dataList.map((json) => JobModel.fromJson(json)).toList();
        } else {
          throw const FormatException('Invalid data structure from server.');
        }
      } else {
        throw HttpException('Server error: code ${response.statusCode}');
      }
    } on SocketException {
      throw const SocketException('No Internet connection. Please check your network.');
    } on HttpException catch (e) {
      throw HttpException('Server error: ${e.message}');
    } on FormatException {
      throw const FormatException('Unable to parse the data from server.');
    } catch (e) {
      throw Exception('Unexpected error: ${e.toString()}');
    }
  }
}
