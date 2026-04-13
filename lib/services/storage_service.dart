import 'dart:io';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:path/path.dart' as p;

class StorageService {
  final _supabase = Supabase.instance.client;
  final String _bucketName = 'bill_receipts';

  Future<String?> uploadBillImage(File imageFile, String userId) async {
    try {
      final fileExtension = p.extension(imageFile.path);
      final fileName = '${DateTime.now().millisecondsSinceEpoch}$fileExtension';
      final filePath = '$userId/$fileName';

      await _supabase.storage.from(_bucketName).upload(
            filePath,
            imageFile,
            fileOptions: const FileOptions(cacheControl: '3600', upsert: false),
          );

      final String publicUrl = _supabase.storage.from(_bucketName).getPublicUrl(filePath);
      return publicUrl;
    } catch (e) {
      print('Error uploading image: $e');
      throw Exception('Failed to upload image');
    }
  }
  
  Future<void> deleteBillImage(String imageUrl) async {
    try {
       // Extract the file path from the full public URL
       final uri = Uri.parse(imageUrl);
       final pathSegments = uri.pathSegments;
       // the URL looks like /storage/v1/object/public/bill_receipts/userId/fileName
       final bucketIndex = pathSegments.indexOf(_bucketName);
       if(bucketIndex != -1 && bucketIndex + 1 < pathSegments.length) {
          final filePath = pathSegments.sublist(bucketIndex + 1).join('/');
          await _supabase.storage.from(_bucketName).remove([filePath]);
       }
    } catch (e) {
       print('Failed to delete image: $e');
    }
  }
}
