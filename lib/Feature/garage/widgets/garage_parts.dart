enum GarageView { car, blueprint }

enum GarageComponent {
  frontWing(
    'Front Wing',
    'Shapes airflow around the front tyres and generates downforce over the front axle.',
    'Front axle grip',
  ),
  rearWing(
    'Rear Wing',
    'Generates rear downforce for cornering stability. Wing angle influences straight-line drag.',
    'Rear axle grip',
  );

  const GarageComponent(this.title, this.description, this.focus);

  final String title;
  final String description;
  final String focus;
}
