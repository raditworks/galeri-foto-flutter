import '../models/photo.dart';

abstract class PhotoService {
  Stream<List<Photo>> streamPhotos();

  Future<List<Photo>> getPhotos({String? keyword});

  Future<Photo> createPhoto({
    required String title,
    String? description,
    required Object image, // nanti bisa diganti File / XFile sesuai package picker
  });

  Future<Photo> updatePhoto({
    required Photo photo,
    String? title,
    String? description,
    Object? newImage,
  });

  Future<void> deletePhoto(Photo photo);
}