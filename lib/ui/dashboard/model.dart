class Model {
  final int id;
  final String imagePath;
  final String name;

  Model({
    required this.id,
    required this.imagePath,
    required this.name,
  });
}

List<Model> navBtn = [
  Model(id: 0, imagePath: 'assets/images/courses_image.png', name: 'Courses'),
  Model(id: 1, imagePath: 'assets/images/library.png', name: 'My Courses'),
  Model(id: 2, imagePath: 'assets/images/profile_image.png', name: 'Profile'),
  Model(
      id: 3,
      imagePath: 'assets/images/refer_earn_image.png',
      name: 'Share & Earn'),
  Model(id: 4, imagePath: 'assets/images/customer_service.png', name: 'Help'),
];
