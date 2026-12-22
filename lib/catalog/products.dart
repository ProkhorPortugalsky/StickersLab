import '../ui_kit/app_assets.dart';

enum Group { all, toy, fauna, plant, berry, fruit, other }

const sections = ['Все', 'Игрушки', 'Животные', 'Растения',
  'Ягоды', 'Фрукты', 'Прочее'];

class Product {
  final String title;
  final String picture;
  final int cost;
  final Group group;
  final double rating;

  const Product(this.title, this.picture, this.cost, this.group, this.rating);
}

const products = [
  Product('Apple', AppAsset.apple, 10, Group.fruit, 5.0),
  Product('Ball', AppAsset.ball, 15, Group.toy, 3.5),
  Product('Balloon', AppAsset.balloon, 20, Group.toy, 4.0),
  Product('Bear', AppAsset.bear, 40, Group.toy, 2.5),
  Product('Strawberry', AppAsset.berry, 10, Group.berry, 4.5),
  Product('Dandelion', AppAsset.dandelion, 20, Group.plant, 1.5),
  Product('Dinosaur', AppAsset.dinosaur, 12, Group.fauna, 3.5),
  Product('Dolphin', AppAsset.dolphin, 30, Group.fauna, 4.0),
  Product('Elephant', AppAsset.elephant, 10, Group.fauna, 5.0),
  Product('Fir-tree', AppAsset.firtree, 15, Group.plant, 3.5),
  Product('Fish', AppAsset.fish, 25, Group.fauna, 3.0),
  Product('Flower', AppAsset.flower, 20, Group.plant, 5.0),
  Product('Home', AppAsset.home, 15, Group.other, 2.5),
  Product('Mushroom', AppAsset.mushroom, 12, Group.other, 4.5),
  Product('Pear', AppAsset.pear, 10, Group.fruit, 3.5),
  Product('Penguin', AppAsset.penguin, 5, Group.fauna, 4.0),
  Product('Raccoon', AppAsset.raccoon, 15, Group.fauna, 4.5),
  Product('Snail', AppAsset.snail, 13, Group.fauna, 3.0),
  Product('Star', AppAsset.star, 20, Group.toy, 1.0),
  Product('Train', AppAsset.train, 10, Group.toy, 1.5),
  Product('Umbrella', AppAsset.umbrella, 20, Group.other, 2.5),
  Product('Watermelon', AppAsset.watermelon, 18, Group.berry, 3.5),
];
