class PhotoService {
  Stream<List<Photo>> streamPhotos();
  Future<List<Photo>> getPhotos({keyword});
  Future<Photo> createPhoto({title, description, image});
  Future<Photo> updatePhoto({photo, title,
    description, newImage});
  Future<void> deletePhoto(Photo photo);
}
